defmodule OriginalCareerAssistance.CVDataSource do
  @moduledoc """
  Handles loading and parsing CV data from JSON.
  """

  defstruct [
    :name,
    :email,
    :skills,
    :technical_skills,
    :non_technical_skills,
    :experience,
    :education
  ]

  @type t :: %__MODULE__{
          name: String.t(),
          email: String.t(),
          skills: list(String.t()),
          technical_skills: list(String.t()),
          non_technical_skills: list(String.t()),
          experience: list(map()),
          education: list(map())
        }

  @doc """
  Parses CV data from a JSON string.
  """
  def from_json(json) do
    case Jason.decode(json) do
      {:ok, data} ->
        technical_skills = Map.get(data, "Technical Skills", [])
        non_technical_skills = Map.get(data, "Non-Technical Skills", [])
        all_skills = technical_skills ++ non_technical_skills
        %__MODULE__{
          name: Map.get(data, "name"),
          email: Map.get(data, "email"),
          skills: all_skills,
          technical_skills: technical_skills,
          non_technical_skills: non_technical_skills,
          experience: Map.get(data, "experience", []),
          education: Map.get(data, "education", [])
        }
      {:error, _} ->
        :error
    end
  end
end
