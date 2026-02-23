# syntax=docker/dockerfile:1
#
# Multi-stage Elixir build.
# Stage 1 (builder): compile deps + Mix release on elixir:1.17-alpine.
# Stage 2 (runtime): minimal alpine:3.21 image with only the release artifact.

# ── Stage 1: build ────────────────────────────────────────────────────────────
FROM elixir:1.17-alpine AS builder

RUN apk add --no-cache build-base git

WORKDIR /app

ENV MIX_ENV=prod

# Install hex and rebar once - cached unless Elixir version changes
RUN mix local.hex --force && mix local.rebar --force

# Copy manifests first for dependency caching
COPY mix.exs mix.lock ./

# Fetch and compile dependencies - cached unless mix.exs/mix.lock change
RUN mix deps.get --only prod
RUN mix deps.compile

# Copy config files - cached unless config changes
COPY config ./config

# Copy application source
COPY lib ./lib

# Build release
RUN mix release

# ── Stage 2: runtime ──────────────────────────────────────────────────────────
FROM alpine:3.21 AS runtime

RUN apk add --no-cache libstdc++ openssl ncurses-libs

WORKDIR /app

ENV MIX_ENV=prod
ENV PORT=4000

# Copy only the compiled release artifact
COPY --from=builder /app/_build/prod/rel/app ./

EXPOSE 4000

HEALTHCHECK --interval=30s --timeout=5s --start-period=15s --retries=3 \
    CMD wget -qO- http://localhost:4000/health || exit 1

CMD ["./bin/app", "start"]
