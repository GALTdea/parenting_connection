# frozen_string_literal: true

class DailyQuestionSelector
  RECENT_REPEAT_WINDOW_DAYS = 14
  RECENT_FAMILY_WINDOW_DAYS = 1
  RECENT_GOAL_WINDOW_DAYS = 2
  DEEP_QUESTION_COOLDOWN_DAYS = 7
  RELATIONSHIP_MIRROR_COOLDOWN_DAYS = 14

  def initialize(child_profile:, date: Date.current, first_question_preference: nil)
    @child_profile = child_profile
    @date = date
    @first_question_preference = first_question_preference
  end

  def question
    selection&.daily_question
  end

  def selection
    existing_selection || create_selection
  end

  private

  attr_reader :child_profile, :date, :first_question_preference

  def existing_selection
    @existing_selection ||= child_profile.daily_question_selections
      .includes(:daily_question)
      .find_by(selected_on: date)
  end

  def create_selection
    create_first_question_setup_selection || create_follow_up_selection || create_curated_selection
  end

  def create_first_question_setup_selection
    return if first_question_preference.blank? || first_question_preference.surprise_me?

    selected_question = first_question_setup_question
    return if selected_question.blank?

    DailyQuestionSelection.create!(
      child_profile: child_profile,
      daily_question: selected_question,
      selected_on: date,
      source_type: "first_question_setup"
    )
  rescue ActiveRecord::RecordNotUnique, ActiveRecord::RecordInvalid
    child_profile.daily_question_selections.find_by(selected_on: date)
  end

  def create_follow_up_selection
    follow_up = CuratedFollowUpTemplateSelector.new(child_profile: child_profile, date: date).result
    return if follow_up.blank?

    DailyQuestionSelection.create!(
      child_profile: child_profile,
      daily_question: follow_up.daily_question,
      selected_on: date,
      source_type: "personalized_follow_up",
      presented_prompt: follow_up.presented_prompt,
      source_memory_response: follow_up.source_memory_response
    )
  rescue ActiveRecord::RecordNotUnique
    child_profile.daily_question_selections.find_by(selected_on: date)
  rescue ActiveRecord::RecordInvalid
    nil
  end

  def create_curated_selection
    selected_question = question_for_new_selection
    return if selected_question.blank?

    DailyQuestionSelection.create!(
      child_profile: child_profile,
      daily_question: selected_question,
      selected_on: date
    )
  rescue ActiveRecord::RecordNotUnique, ActiveRecord::RecordInvalid
    child_profile.daily_question_selections.find_by(selected_on: date)
  end

  def question_for_new_selection
    rhythm_aware_question_from(age_eligible_questions_without_recent_repeats) ||
      rhythm_aware_question_from(age_eligible_questions) ||
      rhythm_aware_question_from(all_age_questions_without_recent_repeats) ||
      question_from(active_questions)
  end

  def first_question_setup_question
    rhythm_aware_question_from(first_question_preferred_scope(age_eligible_questions_without_recent_repeats)) ||
      rhythm_aware_question_from(first_question_preferred_scope(age_eligible_questions)) ||
      rhythm_aware_question_from(first_question_preferred_scope(all_age_questions_without_recent_repeats)) ||
      question_for_new_selection
  end

  def first_question_preferred_scope(scope)
    [
      first_question_style_and_depth_scope(scope),
      first_question_style_scope(scope),
      first_question_depth_scope(scope)
    ].find(&:exists?) || DailyQuestion.none
  end

  def first_question_style_and_depth_scope(scope)
    first_question_depth_scope(first_question_style_scope(scope))
  end

  def first_question_style_scope(scope)
    families = first_question_preference.preferred_question_families
    goals = first_question_preference.preferred_conversation_goals

    return scope if families.empty? && goals.empty?

    style_scope = scope.none
    style_scope = style_scope.or(scope.where(question_family: families)) if families.any?
    style_scope = style_scope.or(scope.where(conversation_goal: goals)) if goals.any?
    first_question_age_safety_scope(style_scope)
  end

  def first_question_depth_scope(scope)
    depths = first_question_preference.preferred_question_depths
    return scope if depths.empty?

    first_question_age_safety_scope(scope.where(question_depth: depths))
  end

  def first_question_age_safety_scope(scope)
    return scope unless child_profile.age_on(date).to_i < 10

    scope.where.not(question_family: "relationship_mirror", question_depth: "deep")
  end

  def rhythm_aware_question_from(scope)
    rhythm_scopes_for(scope).each do |rhythm_scope|
      question = question_from(rhythm_scope)
      return question if question.present?
    end

    nil
  end

  def rhythm_scopes_for(scope)
    [
      without_recent_relationship_mirror(
        without_recent_deep_questions(
          without_recent_question_families(
            without_recent_conversation_goals(scope)
          )
        )
      ),
      without_recent_relationship_mirror(
        without_recent_deep_questions(
          without_recent_question_families(scope)
        )
      ),
      without_recent_relationship_mirror(
        without_recent_deep_questions(scope)
      ),
      without_recent_relationship_mirror(scope),
      scope
    ]
  end

  def question_from(scope)
    questions = scope.ordered.to_a
    return if questions.empty?

    questions[selection_offset_for(questions.length)]
  end

  def age_eligible_questions_without_recent_repeats
    without_recent_repeats(age_eligible_questions)
  end

  def all_age_questions_without_recent_repeats
    without_recent_repeats(all_age_questions)
  end

  def age_eligible_questions
    active_questions.age_eligible(child_profile.age_on(date))
  end

  def all_age_questions
    active_questions.where(min_age_years: nil, max_age_years: nil)
  end

  def active_questions
    DailyQuestion.approved_for_selection
  end

  def without_recent_repeats(scope)
    recent_ids = recent_daily_question_ids
    return scope if recent_ids.empty?

    scope.where.not(id: recent_ids)
  end

  def without_recent_question_families(scope)
    recent_families = recent_question_families
    return scope if recent_families.empty?

    scope.where.not(question_family: recent_families)
  end

  def without_recent_conversation_goals(scope)
    recent_goals = recent_conversation_goals
    return scope if recent_goals.empty?

    scope.where.not(conversation_goal: recent_goals)
  end

  def without_recent_deep_questions(scope)
    return scope unless recent_deep_question?

    scope.where.not(question_depth: "deep")
  end

  def without_recent_relationship_mirror(scope)
    return scope unless recent_relationship_mirror_question?

    scope.where.not(question_family: "relationship_mirror")
  end

  def recent_daily_question_ids
    @recent_daily_question_ids ||= child_profile.daily_question_selections
      .where(selected_on: (date - RECENT_REPEAT_WINDOW_DAYS)...date)
      .order(selected_on: :desc, created_at: :desc)
      .limit(RECENT_REPEAT_WINDOW_DAYS)
      .pluck(:daily_question_id)
  end

  def recent_question_families
    @recent_question_families ||= recent_question_values(
      :question_family,
      window_days: RECENT_FAMILY_WINDOW_DAYS
    )
  end

  def recent_conversation_goals
    @recent_conversation_goals ||= recent_question_values(
      :conversation_goal,
      window_days: RECENT_GOAL_WINDOW_DAYS
    )
  end

  def recent_deep_question?
    return @recent_deep_question if defined?(@recent_deep_question)

    @recent_deep_question = recent_questions(window_days: DEEP_QUESTION_COOLDOWN_DAYS)
      .where(question_depth: "deep")
      .exists?
  end

  def recent_relationship_mirror_question?
    return @recent_relationship_mirror_question if defined?(@recent_relationship_mirror_question)

    @recent_relationship_mirror_question = recent_questions(window_days: RELATIONSHIP_MIRROR_COOLDOWN_DAYS)
      .where(question_family: "relationship_mirror")
      .exists?
  end

  def recent_question_values(attribute, window_days:)
    recent_questions(window_days: window_days)
      .distinct
      .pluck(attribute)
      .compact
  end

  def recent_questions(window_days:)
    DailyQuestion
      .joins(:daily_question_selections)
      .where(daily_question_selections: {
        child_profile_id: child_profile.id,
        selected_on: (date - window_days)...date
      })
  end

  def selection_offset_for(question_count)
    seed = child_profile.id.to_i + date.yday + date.year
    seed % question_count
  end
end
