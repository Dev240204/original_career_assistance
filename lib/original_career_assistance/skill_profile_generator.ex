defmodule OriginalCareerAssistance.SkillProfileGenerator do
  @moduledoc """
  Generates a skill profile by analyzing CV and timesheet data.
  """

  defstruct [
    :name,
    :email,
    :skills,
    :technical_skills,
    :non_technical_skills,
    :experience,
    :timesheet_summary
  ]

  @type t :: %__MODULE__{
          name: String.t(),
          email: String.t(),
          skills: list(String.t()),
          technical_skills: list(String.t()),
          non_technical_skills: list(String.t()),
          experience: list(map()),
          timesheet_summary: map()
        }

  @doc """
  Generates a skill profile from CV and timesheet data structs.
  """
  def generate(%OriginalCareerAssistance.CVDataSource{} = cv, %OriginalCareerAssistance.TimesheetDataSource{} = timesheet) do
    %__MODULE__{
      name: cv.name,
      email: cv.email,
      skills: cv.skills,
      technical_skills: cv.technical_skills,
      non_technical_skills: cv.non_technical_skills,
      experience: cv.experience,
      timesheet_summary: summarize_timesheet(timesheet.entries)
    }
  end

  defp summarize_timesheet(entries) do
    # Example summary: total hours worked
    total_hours = Enum.reduce(entries, 0, fn entry, acc ->
      acc + Map.get(entry, "hours", 0)
    end)
    %{total_hours: total_hours, entry_count: length(entries)}
  end
end
