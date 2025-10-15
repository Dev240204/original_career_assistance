defmodule OriginalCareerAssistanceWeb.PageController do
  use Phoenix.Controller,
    formats: [:html],
    layouts: [html: OriginalCareerAssistanceWeb.Layouts]

  alias OriginalCareerAssistance.{CVDataSource, TimesheetDataSource, SkillProfileGenerator, MentorReview, ProfilePublisher}

  def index(conn, _params) do
    conn
    |> assign(:page_title, "Upload CV and Timesheet")
    |> render(:index)
  end

  def upload(conn, %{"cv" => cv, "timesheet" => timesheet}) do
    cv_json = cv.path |> File.read!()
    timesheet_json = timesheet.path |> File.read!()
    cv_struct = CVDataSource.from_json(cv_json)
    timesheet_struct = TimesheetDataSource.from_json(~s({"person_id": "1419", "entries": #{timesheet_json}}))
    skill_profile = SkillProfileGenerator.generate(cv_struct, timesheet_struct)
    conn
    |> put_session(:skill_profile, skill_profile)
    |> render(:profile, skill_profile: skill_profile)
  end

  def review(conn, %{"mentor_name" => mentor_name, "comments" => comments, "approved" => approved, "technical_skills" => technical_skills, "non_technical_skills" => non_technical_skills}) do
    skill_profile = get_session(conn, :skill_profile)
    approved_bool = approved == "yes"
    # Parse skills from comma-separated string
    tech_skills = technical_skills |> String.split([",", "\n"], trim: true) |> Enum.map(&String.trim/1)
    nontech_skills = non_technical_skills |> String.split([",", "\n"], trim: true) |> Enum.map(&String.trim/1)
    # Build modified profile
    modified_profile = Map.merge(skill_profile, %{
      technical_skills: tech_skills,
      non_technical_skills: nontech_skills,
      skills: tech_skills ++ nontech_skills
    })
    review = MentorReview.review(skill_profile, mentor_name, comments, approved_bool, modified_profile)
    conn
    |> put_session(:review, review)
    |> render(:review, review: review)
  end

  def publish(conn, _params) do
    review = get_session(conn, :review)
    result = ProfilePublisher.publish(review)
    render(conn, :publish, result: result, review: review)
  end
end
