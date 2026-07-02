# frozen_string_literal: true

class DailyQuestionAlternativesController < ApplicationController
  before_action :set_child_profile
  before_action :set_todays_question_selection

  def show
    authorize @child_profile, :show?
    @alternative_questions = alternative_selector.options
  end

  def update
    authorize @child_profile, :show?

    alternative_question = alternative_selector.options.find { |question| question.id == alternative_question_id }

    if alternative_question.present?
      @todays_question_selection.update!(
        daily_question: alternative_question,
        presented_prompt: alternative_question.prompt,
        source_type: "curated"
      )
      redirect_to @child_profile, notice: "Today's question was updated."
    else
      redirect_to child_profile_daily_question_alternative_path(@child_profile),
        alert: "That question is not available today."
    end
  end

  private

  def set_child_profile
    @child_profile = policy_scope(ChildProfile).find(params.expect(:child_profile_id))
  end

  def set_todays_question_selection
    @todays_question_selection = @child_profile.daily_question_selections.find_by(selected_on: Date.current) ||
      DailyQuestionSelector.new(child_profile: @child_profile).selection
  end

  def alternative_selector
    @alternative_selector ||= DailyQuestionAlternativeSelector.new(
      child_profile: @child_profile,
      current_selection: @todays_question_selection
    )
  end

  def alternative_question_id
    params.expect(:daily_question_id).to_i
  end
end
