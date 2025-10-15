defmodule OriginalCareerAssistanceWeb.Endpoint do
  use Phoenix.Endpoint, otp_app: :original_career_assistance

  plug Plug.Static,
    at: "/", from: :original_career_assistance, gzip: false,
    only: ~w(css fonts images js favicon.ico robots.txt)

  plug Plug.RequestId
  plug Plug.Logger

  plug Plug.Parsers,
    parsers: [:urlencoded, :multipart, :json],
    pass: ["*/*"],
    json_decoder: Jason

  plug Plug.MethodOverride
  plug Plug.Head
  plug Plug.Session, store: :cookie, key: "_original_career_assistance_key", signing_salt: "secret"

  plug OriginalCareerAssistanceWeb.Router
end
