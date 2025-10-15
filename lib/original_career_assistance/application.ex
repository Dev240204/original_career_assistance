defmodule OriginalCareerAssistance.Application do
  use Application

  def start(_type, _args) do
    children = [
      # Start the endpoint when the application starts
      OriginalCareerAssistanceWeb.Endpoint
      # Add other workers here
    ]

    opts = [strategy: :one_for_one, name: OriginalCareerAssistance.Supervisor]
    Supervisor.start_link(children, opts)
  end
end
