defmodule OriginalCareerAssistance.ProfilePublisher do
  @moduledoc """
  Publishes the final skill profile after mentor review.
  """

  def publish(%OriginalCareerAssistance.MentorReview{approved: true, modified_profile: profile}) do
    # In a real system, this would save to a database or send to another service
    IO.puts("Profile published!")
    IO.inspect(profile, label: "Published Profile")
    :ok
  end

  def publish(%OriginalCareerAssistance.MentorReview{approved: false}) do
    IO.puts("Profile not approved. Cannot publish.")
    :error
  end
end
