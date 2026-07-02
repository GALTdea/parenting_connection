# frozen_string_literal: true

class DailyQuestionAlternativeSelector
  DEFAULT_LIMIT = 3

  def initialize(child_profile:, current_selection:, date: Date.current, limit: DEFAULT_LIMIT)
    @child_profile = child_profile
    @current_selection = current_selection
    @date = date
    @limit = limit
  end

  def options
    @options ||= begin
      selected_questions = varied_questions_from(preferred_scopes)
      selected_questions.first(limit)
    end
  end

  private

  attr_reader :child_profile, :current_selection, :date, :limit

  def varied_questions_from(scopes)
    selected_questions = []

    scopes.each do |scope|
      add_varied_questions(selected_questions, rotated_questions(scope), strict_variety: true)
      return selected_questions if selected_questions.length >= limit
    end

    scopes.each do |scope|
      add_varied_questions(selected_questions, rotated_questions(scope), strict_variety: false)
      return selected_questions if selected_questions.length >= limit
    end

    selected_questions
  end

  def add_varied_questions(selected_questions, questions, strict_variety:)
    questions.each do |question|
      next if selected_questions.include?(question)
      next if strict_variety && selected_questions.any? { |selected| overlaps_selection_metadata?(selected, question) }

      selected_questions << question
      return if selected_questions.length >= limit
    end
  end

  def overlaps_selection_metadata?(selected_question, candidate_question)
    selected_question.question_family == candidate_question.question_family ||
      selected_question.conversation_goal == candidate_question.conversation_goal
  end

  def rotated_questions(scope)
    questions = scope.ordered.to_a
    return questions if questions.length < 2

    offset = selection_offset_for(questions.length)
    questions.rotate(offset)
  end

  def preferred_scopes
    [
      first_session_safe_scope(age_eligible_questions),
      low_pressure_scope(age_eligible_questions),
      age_eligible_questions,
      first_session_safe_scope(all_age_questions),
      low_pressure_scope(all_age_questions),
      all_age_questions,
      active_questions
    ]
  end

  def first_session_safe_scope(scope)
    low_pressure_scope(scope)
      .where(question_family: %w[silly_to_deep imagination_doorway inner_world memory_preserving])
      .where(conversation_goal: %w[laughter imagination storytelling memory curiosity gratitude])
  end

  def low_pressure_scope(scope)
    scope.where(question_depth: %w[light medium]).where.not(question_family: "relationship_mirror")
  end

  def age_eligible_questions
    active_questions.age_eligible(child_profile.age_on(date))
  end

  def all_age_questions
    active_questions.where(min_age_years: nil, max_age_years: nil)
  end

  def active_questions
    scope = DailyQuestion.approved_for_selection
    return scope if current_selection.blank?

    scope.where.not(id: current_selection.daily_question_id)
  end

  def selection_offset_for(question_count)
    seed = child_profile.id.to_i + date.yday + date.year
    seed % question_count
  end
end
