defmodule OriginalCareerAssistance.MentorReview do
  @moduledoc """
  Handles mentor review and modification of skill profiles.
  """

  defstruct [
    :mentor_name,
    :comments,
    :approved,
    :modified_profile
  ]

  @type t :: %__MODULE__{
          mentor_name: String.t(),
          comments: String.t(),
          approved: boolean(),
          modified_profile: map()
        }

  @doc """
  Reviews a skill profile. Returns a MentorReview struct.
  """
  def review(skill_profile, mentor_name, comments \\ "", approved \\ false, modified_profile \\ nil) do
    %__MODULE__{
      mentor_name: mentor_name,
      comments: comments,
      approved: approved,
      modified_profile: modified_profile || skill_profile
    }
  end
end
