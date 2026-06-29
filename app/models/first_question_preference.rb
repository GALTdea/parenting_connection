# frozen_string_literal: true

class FirstQuestionPreference < ApplicationRecord
  STYLES = %w[
    playful
    imaginative
    about_their_day
    about_family
    thoughtful
    surprise_me
  ].freeze

  DEPTHS = %w[
    light
    medium
    meaningful
  ].freeze

  belongs_to :child_profile

  before_validation :mark_completed

  validates :first_question_style, presence: true, inclusion: { in: STYLES }
  validates :first_question_depth, presence: true, inclusion: { in: DEPTHS }
  validates :child_profile_id, uniqueness: true

  def surprise_me?
    first_question_style == "surprise_me"
  end

  def preferred_question_families
    case first_question_style
    when "playful"
      [ "silly_to_deep" ]
    when "imaginative"
      [ "imagination_doorway" ]
    when "about_their_day"
      %w[inner_world memory_preserving]
    when "about_family"
      [ "relationship_mirror" ]
    when "thoughtful"
      %w[inner_world becoming]
    else
      []
    end
  end

  def preferred_conversation_goals
    case first_question_style
    when "playful"
      [ "laughter" ]
    when "imaginative"
      [ "imagination" ]
    when "about_their_day"
      %w[storytelling memory]
    when "about_family"
      [ "connection" ]
    when "thoughtful"
      [ "reflection" ]
    else
      []
    end
  end

  def preferred_question_depths
    return [] if surprise_me?
    return [ "medium" ] if first_question_depth == "meaningful"

    [ first_question_depth ]
  end

  private

  def mark_completed
    self.completed_at ||= Time.current
  end
end
