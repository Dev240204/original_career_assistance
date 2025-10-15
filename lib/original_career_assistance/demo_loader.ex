defmodule OriginalCareerAssistance.DemoLoader do
  @moduledoc """
  Demo loader for CV and timesheet data. Loads JSON files and generates a skill profile.
  """

  alias OriginalCareerAssistance.{CVDataSource, TimesheetDataSource, SkillProfileGenerator}

  def run_demo do
    cv_json = File.read!("karan_cv.json")
    cv_struct = CVDataSource.from_json(cv_json)

    timesheet_json = File.read!("karan timesheet data.json")
    # The timesheet file is a list, so wrap in a map for compatibility
    timesheet_struct = TimesheetDataSource.from_json(~s({"person_id": "1419", "entries": #{timesheet_json}}))

    skill_profile = SkillProfileGenerator.generate(cv_struct, timesheet_struct)
    IO.inspect(skill_profile, label: "Generated Skill Profile")
  end
end
