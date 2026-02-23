import Config

if config_env() == :prod do
  # Load .env file if it exists (for local testing)
  Dotenvy.source([".env", System.get_env()])

  config :logger, level: :info
end
