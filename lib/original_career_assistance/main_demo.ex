defmodule OriginalCareerAssistance.MainDemo do
  @moduledoc """
  Main demo tying together all modules with a simple CLI interface.
  """

  alias OriginalCareerAssistance.{CVDataSource, TimesheetDataSource, SkillProfileGenerator, MentorReview, ProfilePublisher}

  def run do
    cv_json = File.read!("karan_cv.json")
    cv_struct = CVDataSource.from_json(cv_json)

    timesheet_json = File.read!("karan timesheet data.json")
    timesheet_struct = TimesheetDataSource.from_json(~s({"person_id": "1419", "entries": #{timesheet_json}}))

    skill_profile = SkillProfileGenerator.generate(cv_struct, timesheet_struct)
    IO.puts("\nGenerated Skill Profile:")
    IO.inspect(skill_profile)

    IO.puts("\nMentor Review:")
    mentor_name = IO.gets("Enter mentor name: ") |> String.trim()
    comments = IO.gets("Enter comments: ") |> String.trim()
    approved = IO.gets("Approve profile? (yes/no): ") |> String.trim() |> String.downcase() == "yes"

    review = MentorReview.review(skill_profile, mentor_name, comments, approved)
    IO.inspect(review, label: "Mentor Review Result")

    IO.puts("\nPublishing Profile...")
    ProfilePublisher.publish(review)
  end
end
