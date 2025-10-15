defmodule OriginalCareerAssistance.TimesheetDataSource do
  @moduledoc """
  Handles loading and parsing timesheet data from JSON.
  """

  defstruct [
    :person_id,
    :entries # List of timesheet entries
  ]

  @type t :: %__MODULE__{
          person_id: String.t(),
          entries: list(map())
        }

  @doc """
  Parses timesheet data from a JSON string.
  """
  def from_json(json) do
    case Jason.decode(json) do
      {:ok, data} ->
        %__MODULE__{
          person_id: Map.get(data, "person_id"),
          entries: Map.get(data, "entries", [])
        }
      {:error, _} ->
        :error
    end
  end
end
