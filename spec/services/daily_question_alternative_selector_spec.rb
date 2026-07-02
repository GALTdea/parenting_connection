require 'rails_helper'

RSpec.describe DailyQuestionAlternativeSelector do
  describe "#options" do
    it "returns up to three approved age-eligible alternatives excluding the current selection" do
      child_profile = create(:child_profile, age_years: 7)
      current_question = create(:daily_question, prompt: "What made you smile today?", position: 1)
      selection = create(:daily_question_selection,
        child_profile: child_profile,
        daily_question: current_question,
        selected_on: Date.new(2026, 7, 2))
      playful_question = create(:daily_question,
        prompt: "If today had a silly sound, what would it be?",
        question_family: "silly_to_deep",
        conversation_goal: "laughter",
        position: 2)
      imagination_question = create(:daily_question,
        prompt: "What would you build if you had a giant box?",
        question_family: "imagination_doorway",
        conversation_goal: "imagination",
        position: 3)
      memory_question = create(:daily_question,
        prompt: "What tiny thing should we remember about today?",
        question_family: "memory_preserving",
        conversation_goal: "memory",
        position: 4)
      create(:daily_question,
        prompt: "What should not show because it is inactive?",
        active: false,
        position: 5)
      create(:daily_question,
        prompt: "What should not show because it is a draft?",
        review_status: "draft",
        position: 6)
      create(:daily_question,
        prompt: "What should not show because it is too old?",
        min_age_years: 10,
        max_age_years: 12,
        position: 7)

      options = described_class.new(
        child_profile: child_profile,
        current_selection: selection,
        date: Date.new(2026, 7, 2)
      ).options

      expect(options).to contain_exactly(playful_question, imagination_question, memory_question)
      expect(options).not_to include(current_question)
    end

    it "falls back to fewer options when the approved library is small" do
      child_profile = create(:child_profile)
      current_question = create(:daily_question, prompt: "What made you smile today?")
      selection = create(:daily_question_selection,
        child_profile: child_profile,
        daily_question: current_question,
        selected_on: Date.current)
      alternative_question = create(:daily_question, prompt: "What felt cozy today?")

      options = described_class.new(child_profile: child_profile, current_selection: selection).options

      expect(options).to eq([ alternative_question ])
    end
  end
end
