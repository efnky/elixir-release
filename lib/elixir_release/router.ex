defmodule ElixirRelease.Router do
  use Plug.Router

  plug(:match)
  plug(:dispatch)

  get "/" do
    send_resp(conn, 200, "elixir-release (mix release, MIX_ENV=prod, multi-stage, port 8080)")
  end

  match _ do
    send_resp(conn, 404, "not found")
  end
end
