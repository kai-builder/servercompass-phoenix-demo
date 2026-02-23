defmodule AppWeb.Endpoint do
  use Plug.Router

  plug Plug.Logger
  plug :match
  plug Plug.Parsers,
    parsers: [:json],
    pass: ["application/json"],
    json_decoder: Jason
  plug :dispatch

  get "/" do
    AppWeb.PageController.index(conn)
  end

  get "/api/env" do
    AppWeb.PageController.api_env(conn)
  end

  get "/health" do
    AppWeb.PageController.health(conn)
  end

  match _ do
    send_resp(conn, 404, Jason.encode!(%{error: "not found"}))
  end
end
