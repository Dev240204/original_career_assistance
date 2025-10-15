defmodule OriginalCareerAssistanceWeb.Router do
  use Phoenix.Router

  pipeline :browser do
    plug :accepts, ["html"]
    plug :fetch_session
    plug :fetch_flash
    plug :protect_from_forgery
    plug :put_secure_browser_headers
  end

  scope "/", OriginalCareerAssistanceWeb do
    pipe_through :browser
    get "/", PageController, :index
    post "/upload", PageController, :upload
    post "/review", PageController, :review
    post "/publish", PageController, :publish
  end
end
