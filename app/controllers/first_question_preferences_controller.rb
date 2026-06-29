# frozen_string_literal: true

class FirstQuestionPreferencesController < ApplicationController
  before_action :set_child_profile

  def new
    authorize @child_profile, :show?
    return redirect_to @child_profile if same_day_selection_exists?

    @first_question_preference = @child_profile.first_question_preference ||
      @child_profile.build_first_question_preference(
        first_question_style: "playful",
        first_question_depth: "light"
      )
  end

  def create
    authorize @child_profile, :show?
    return redirect_to @child_profile if same_day_selection_exists?

    @first_question_preference = @child_profile.first_question_preference ||
      @child_profile.build_first_question_preference
    @first_question_preference.assign_attributes(first_question_preference_params)

    if @first_question_preference.save
      DailyQuestionSelector.new(
        child_profile: @child_profile,
        first_question_preference: @first_question_preference
      ).selection

      redirect_to @child_profile
    else
      render :new, status: :unprocessable_entity
    end
  end

  private

  def set_child_profile
    @child_profile = policy_scope(ChildProfile).find(params.expect(:child_profile_id))
  end

  def same_day_selection_exists?
    @child_profile.daily_question_selections.exists?(selected_on: Date.current)
  end

  def first_question_preference_params
    params.expect(first_question_preference: [ :first_question_style, :first_question_depth ])
  end
end
