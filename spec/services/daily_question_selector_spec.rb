require 'rails_helper'

RSpec.describe DailyQuestionSelector do
  describe '#question' do
    it 'returns the existing selection for the child and date' do
      child_profile = create(:child_profile)
      selected_question = create(:daily_question, prompt: "What felt cozy today?")
      create(:daily_question_selection,
        child_profile: child_profile,
        daily_question: selected_question,
        selected_on: Date.new(2026, 6, 26))
      create(:daily_question, prompt: "What made you smile today?")

      question = described_class.new(child_profile: child_profile, date: Date.new(2026, 6, 26)).question

      expect(question).to eq(selected_question)
    end

    it 'creates one stable selection for the child and date' do
      child_profile = create(:child_profile)
      create(:daily_question, prompt: "What made you smile today?")

      first_question = described_class.new(child_profile: child_profile, date: Date.new(2026, 6, 26)).question
      second_question = described_class.new(child_profile: child_profile, date: Date.new(2026, 6, 26)).question

      expect(second_question).to eq(first_question)
      expect(child_profile.daily_question_selections.where(selected_on: Date.new(2026, 6, 26)).count).to eq(1)
    end

    it 'stores curated source metadata and the presented prompt for a new selection' do
      child_profile = create(:child_profile)
      create(:daily_question, prompt: "What made you smile today?")

      question = described_class.new(child_profile: child_profile, date: Date.new(2026, 6, 26)).question
      selection = child_profile.daily_question_selections.find_by!(selected_on: Date.new(2026, 6, 26))

      expect(selection.daily_question).to eq(question)
      expect(selection.source_type).to eq("curated")
      expect(selection.presented_prompt).to eq("What made you smile today?")
      expect(question.question_family).to eq("inner_world")
      expect(question.question_depth).to eq("light")
      expect(question.conversation_goal).to eq("storytelling")
    end

    it 'creates a template follow-up selection for an eligible child' do
      child_profile = create(:child_profile)
      source_memory = create_memory_response(
        child_profile: child_profile,
        daily_question: create(:daily_question, category: "imagination"),
        answered_on: Date.new(2026, 6, 25)
      )
      create_memory_response(child_profile: child_profile, answered_on: Date.new(2026, 6, 24))
      create_memory_response(child_profile: child_profile, answered_on: Date.new(2026, 6, 23))
      create(:daily_question, prompt: "What made you smile today?", position: 99)

      question = described_class.new(child_profile: child_profile, date: Date.new(2026, 6, 26)).question
      selection = child_profile.daily_question_selections.find_by!(selected_on: Date.new(2026, 6, 26))

      expect(question).to eq(source_memory.daily_question)
      expect(selection.source_type).to eq("personalized_follow_up")
      expect(selection.source_memory_response).to eq(source_memory)
      expect(selection.presented_prompt).to eq(
        "Last time we talked about something you imagined. What would you add to that idea today?"
      )
    end

    it 'falls back to a curated prompt when a child is not eligible for a template follow-up' do
      child_profile = create(:child_profile)
      create(:daily_question, prompt: "What made you smile today?")
      create_memory_response(child_profile: child_profile, answered_on: Date.new(2026, 6, 25))
      create_memory_response(child_profile: child_profile, answered_on: Date.new(2026, 6, 24))

      question = described_class.new(child_profile: child_profile, date: Date.new(2026, 6, 26)).question
      selection = child_profile.daily_question_selections.find_by!(selected_on: Date.new(2026, 6, 26))

      expect(selection.source_type).to eq("curated")
      expect(selection.source_memory_response).to be_nil
      expect(selection.daily_question).to eq(question)
      expect(selection.presented_prompt).to eq(question.prompt)
    end

    it 'does not replace an existing same-day selection with a template follow-up' do
      child_profile = create(:child_profile)
      selected_question = create(:daily_question, prompt: "What felt cozy today?")
      existing_selection = create(:daily_question_selection,
        child_profile: child_profile,
        daily_question: selected_question,
        selected_on: Date.new(2026, 6, 26))
      create_memory_response(child_profile: child_profile, answered_on: Date.new(2026, 6, 25))
      create_memory_response(child_profile: child_profile, answered_on: Date.new(2026, 6, 24))
      create_memory_response(child_profile: child_profile, answered_on: Date.new(2026, 6, 23))

      question = described_class.new(child_profile: child_profile, date: Date.new(2026, 6, 26)).question

      expect(question).to eq(selected_question)
      expect(child_profile.daily_question_selections.where(selected_on: Date.new(2026, 6, 26))).to contain_exactly(existing_selection)
      expect(existing_selection.reload.source_type).to eq("curated")
    end

    it 'falls back to curated prompts when no safe unused source remains' do
      child_profile = create(:child_profile)
      used_sources = [
        create_memory_response(child_profile: child_profile, answered_on: Date.new(2026, 6, 25)),
        create_memory_response(child_profile: child_profile, answered_on: Date.new(2026, 6, 24)),
        create_memory_response(child_profile: child_profile, answered_on: Date.new(2026, 6, 23))
      ]
      used_sources.each_with_index do |source_memory, index|
        create(:daily_question_selection,
          child_profile: child_profile,
          selected_on: Date.new(2026, 6, 10 + index),
          source_memory_response: source_memory)
      end
      create(:daily_question, prompt: "What made you smile today?", position: 1)

      question = described_class.new(child_profile: child_profile, date: Date.new(2026, 6, 26)).question
      selection = child_profile.daily_question_selections.find_by!(selected_on: Date.new(2026, 6, 26))

      expect(selection.source_type).to eq("curated")
      expect(selection.source_memory_response).to be_nil
      expect(selection.daily_question).to eq(question)
      expect(selection.presented_prompt).to eq(question.prompt)
    end

    it 'does not newly select inactive questions' do
      child_profile = create(:child_profile)
      create(:daily_question, active: false, prompt: "What felt quiet today?")

      question = described_class.new(child_profile: child_profile, date: Date.new(2026, 6, 26)).question

      expect(question).to be_nil
    end

    it 'does not newly select active questions that are not approved' do
      child_profile = create(:child_profile)
      create(:daily_question, prompt: "What is still a draft today?", review_status: "draft")

      question = described_class.new(child_profile: child_profile, date: Date.new(2026, 6, 26)).question

      expect(question).to be_nil
    end

    it 'keeps a same-day selection stable when the question is later inactive' do
      child_profile = create(:child_profile)
      selected_question = create(:daily_question, prompt: "What made you smile today?")

      first_question = described_class.new(child_profile: child_profile, date: Date.new(2026, 6, 26)).question
      selected_question.update!(active: false)
      second_question = described_class.new(child_profile: child_profile, date: Date.new(2026, 6, 26)).question

      expect(first_question).to eq(selected_question)
      expect(second_question).to eq(selected_question)
    end

    it 'keeps a same-day selection stable when the question is later unapproved' do
      child_profile = create(:child_profile)
      selected_question = create(:daily_question, prompt: "What made you smile today?")

      first_question = described_class.new(child_profile: child_profile, date: Date.new(2026, 6, 26)).question
      selected_question.update!(review_status: "retired")
      second_question = described_class.new(child_profile: child_profile, date: Date.new(2026, 6, 26)).question

      expect(first_question).to eq(selected_question)
      expect(second_question).to eq(selected_question)
    end

    it 'avoids recently selected questions when alternatives exist' do
      child_profile = create(:child_profile)
      recent_question = create(:daily_question, prompt: "What made you smile today?", position: 1)
      alternative_question = create(:daily_question, prompt: "What felt cozy today?", position: 2)
      create(:daily_question_selection,
        child_profile: child_profile,
        daily_question: recent_question,
        selected_on: Date.new(2026, 6, 25))

      question = described_class.new(child_profile: child_profile, date: Date.new(2026, 6, 26)).question

      expect(question).to eq(alternative_question)
    end

    it 'avoids repeating the same question family on consecutive days when alternatives exist' do
      child_profile = create(:child_profile)
      recent_question = create(:daily_question,
        prompt: "What made you smile today?",
        question_family: "inner_world",
        position: 1)
      same_family_question = create(:daily_question,
        prompt: "What felt cozy today?",
        question_family: "inner_world",
        position: 2)
      different_family_question = create(:daily_question,
        prompt: "If your room had a secret door, where would it lead?",
        question_family: "imagination_doorway",
        conversation_goal: "imagination",
        position: 3)
      create(:daily_question_selection,
        child_profile: child_profile,
        daily_question: recent_question,
        selected_on: Date.new(2026, 6, 25))

      question = described_class.new(child_profile: child_profile, date: Date.new(2026, 6, 26)).question

      expect(question).to eq(different_family_question)
      expect(question).not_to eq(same_family_question)
    end

    it 'avoids repeating the same conversation goal when alternatives exist' do
      child_profile = create(:child_profile)
      recent_question = create(:daily_question,
        prompt: "What made you smile today?",
        question_family: "inner_world",
        conversation_goal: "storytelling",
        position: 1)
      same_goal_question = create(:daily_question,
        prompt: "If today became a story, what would the title be?",
        question_family: "imagination_doorway",
        conversation_goal: "storytelling",
        position: 2)
      different_goal_question = create(:daily_question,
        prompt: "What tiny thing are you glad happened today?",
        question_family: "memory_preserving",
        conversation_goal: "gratitude",
        position: 3)
      create(:daily_question_selection,
        child_profile: child_profile,
        daily_question: recent_question,
        selected_on: Date.new(2026, 6, 25))

      question = described_class.new(child_profile: child_profile, date: Date.new(2026, 6, 26)).question

      expect(question).to eq(different_goal_question)
      expect(question).not_to eq(same_goal_question)
    end

    it 'avoids deep questions inside the cooldown window when alternatives exist' do
      child_profile = create(:child_profile)
      recent_question = create(:daily_question,
        prompt: "What kind of person do you hope you are becoming?",
        question_family: "becoming",
        question_depth: "deep",
        conversation_goal: "reflection",
        min_age_years: 10,
        position: 1)
      deep_question = create(:daily_question,
        prompt: "What is something you think about but do not usually say?",
        question_family: "inner_world",
        question_depth: "deep",
        conversation_goal: "curiosity",
        min_age_years: 10,
        position: 2)
      light_question = create(:daily_question,
        prompt: "What made you laugh today?",
        question_family: "silly_to_deep",
        question_depth: "light",
        conversation_goal: "laughter",
        position: 3)
      create(:daily_question_selection,
        child_profile: child_profile,
        daily_question: recent_question,
        selected_on: Date.new(2026, 6, 20))

      question = described_class.new(child_profile: child_profile, date: Date.new(2026, 6, 26)).question

      expect(question).to eq(light_question)
      expect(question).not_to eq(deep_question)
    end

    it 'avoids relationship mirror questions inside the cooldown window when alternatives exist' do
      child_profile = create(:child_profile)
      recent_question = create(:daily_question,
        prompt: "When do you feel like I really understand you?",
        question_family: "relationship_mirror",
        question_depth: "deep",
        conversation_goal: "connection",
        min_age_years: 8,
        position: 1)
      relationship_question = create(:daily_question,
        prompt: "What memory with me should we never forget?",
        question_family: "relationship_mirror",
        question_depth: "medium",
        conversation_goal: "connection",
        min_age_years: 7,
        position: 2)
      memory_question = create(:daily_question,
        prompt: "What ordinary thing from today should we save before we forget it?",
        question_family: "memory_preserving",
        question_depth: "light",
        conversation_goal: "memory",
        position: 3)
      create(:daily_question_selection,
        child_profile: child_profile,
        daily_question: recent_question,
        selected_on: Date.new(2026, 6, 13))

      question = described_class.new(child_profile: child_profile, date: Date.new(2026, 6, 26)).question

      expect(question).to eq(memory_question)
      expect(question).not_to eq(relationship_question)
    end

    it 'counts personalized follow-up selections toward rhythm history' do
      child_profile = create(:child_profile)
      recent_follow_up_question = create(:daily_question,
        prompt: "When do you feel like I really understand you?",
        question_family: "relationship_mirror",
        question_depth: "deep",
        conversation_goal: "connection",
        min_age_years: 8,
        position: 1)
      relationship_question = create(:daily_question,
        prompt: "What memory with me should we never forget?",
        question_family: "relationship_mirror",
        question_depth: "medium",
        conversation_goal: "connection",
        min_age_years: 7,
        position: 2)
      lighter_question = create(:daily_question,
        prompt: "If today had a funny sound effect, what would it be?",
        question_family: "silly_to_deep",
        question_depth: "light",
        conversation_goal: "laughter",
        position: 3)
      create(:daily_question_selection,
        child_profile: child_profile,
        daily_question: recent_follow_up_question,
        source_type: "personalized_follow_up",
        selected_on: Date.new(2026, 6, 20))

      question = described_class.new(child_profile: child_profile, date: Date.new(2026, 6, 26)).question

      expect(question).to eq(lighter_question)
      expect(question).not_to eq(relationship_question)
    end

    it 'relaxes recent-repeat avoidance when the eligible library is too small' do
      child_profile = create(:child_profile)
      recent_question = create(:daily_question, prompt: "What made you smile today?", position: 1)
      create(:daily_question_selection,
        child_profile: child_profile,
        daily_question: recent_question,
        selected_on: Date.new(2026, 6, 25))

      question = described_class.new(child_profile: child_profile, date: Date.new(2026, 6, 26)).question

      expect(question).to eq(recent_question)
    end

    it 'relaxes rhythm filters when the eligible library is too small' do
      child_profile = create(:child_profile)
      recent_question = create(:daily_question,
        prompt: "What made you smile today?",
        question_family: "inner_world",
        conversation_goal: "storytelling",
        position: 1)
      same_family_question = create(:daily_question,
        prompt: "What felt cozy today?",
        question_family: "inner_world",
        conversation_goal: "storytelling",
        position: 2)
      create(:daily_question_selection,
        child_profile: child_profile,
        daily_question: recent_question,
        selected_on: Date.new(2026, 6, 25))

      question = described_class.new(child_profile: child_profile, date: Date.new(2026, 6, 26)).question

      expect(question).to eq(same_family_question)
    end

    it 'uses all-age fallback when age-specific prompts do not match' do
      child_profile = create(:child_profile, birthday: Date.new(2018, 5, 12))
      all_age_question = create(:daily_question, prompt: "What made you smile today?", position: 1)
      create(:daily_question, prompt: "What did you do as a teenager today?", min_age_years: 13, position: 2)

      question = described_class.new(child_profile: child_profile, date: Date.new(2026, 6, 26)).question

      expect(question).to eq(all_age_question)
    end

    it 'uses first question setup preferences to select a matching approved prompt' do
      child_profile = create(:child_profile)
      preference = build(:first_question_preference,
        child_profile: child_profile,
        first_question_style: "playful",
        first_question_depth: "light")
      matching_question = create(:daily_question,
        prompt: "If today had a funny sound effect, what would it be?",
        question_family: "silly_to_deep",
        question_depth: "light",
        conversation_goal: "laughter",
        position: 1)
      create(:daily_question,
        prompt: "What ordinary thing should we remember today?",
        question_family: "memory_preserving",
        question_depth: "medium",
        conversation_goal: "memory",
        position: 2)

      question = described_class.new(
        child_profile: child_profile,
        date: Date.new(2026, 6, 26),
        first_question_preference: preference
      ).question
      selection = child_profile.daily_question_selections.find_by!(selected_on: Date.new(2026, 6, 26))

      expect(question).to eq(matching_question)
      expect(selection.source_type).to eq("first_question_setup")
      expect(selection.presented_prompt).to eq(matching_question.prompt)
    end

    it 'maps meaningful first question setup depth to medium prompts' do
      child_profile = create(:child_profile)
      preference = build(:first_question_preference,
        child_profile: child_profile,
        first_question_style: "thoughtful",
        first_question_depth: "meaningful")
      medium_question = create(:daily_question,
        prompt: "What is something you are starting to care about?",
        question_family: "becoming",
        question_depth: "medium",
        conversation_goal: "reflection",
        position: 1)
      create(:daily_question,
        prompt: "What is something you think about but do not usually say?",
        question_family: "inner_world",
        question_depth: "deep",
        conversation_goal: "reflection",
        min_age_years: 10,
        position: 2)

      question = described_class.new(
        child_profile: child_profile,
        date: Date.new(2026, 6, 26),
        first_question_preference: preference
      ).question

      expect(question).to eq(medium_question)
    end

    it 'uses normal selector behavior when first question setup chooses surprise me' do
      child_profile = create(:child_profile)
      preference = build(:first_question_preference,
        child_profile: child_profile,
        first_question_style: "surprise_me",
        first_question_depth: "light")
      normal_question = create(:daily_question, prompt: "What made you smile today?", position: 1)

      question = described_class.new(
        child_profile: child_profile,
        date: Date.new(2026, 6, 26),
        first_question_preference: preference
      ).question
      selection = child_profile.daily_question_selections.find_by!(selected_on: Date.new(2026, 6, 26))

      expect(question).to eq(normal_question)
      expect(selection.source_type).to eq("curated")
    end

    it 'falls back to normal rhythm-aware selection when setup preferences cannot be matched' do
      child_profile = create(:child_profile)
      preference = build(:first_question_preference,
        child_profile: child_profile,
        first_question_style: "about_family",
        first_question_depth: "medium")
      fallback_question = create(:daily_question,
        prompt: "What made you smile today?",
        question_family: "inner_world",
        question_depth: "light",
        conversation_goal: "storytelling")

      question = described_class.new(
        child_profile: child_profile,
        date: Date.new(2026, 6, 26),
        first_question_preference: preference
      ).question

      expect(question).to eq(fallback_question)
    end

    it 'does not replace an existing same-day selection with setup preferences' do
      child_profile = create(:child_profile)
      preference = build(:first_question_preference,
        child_profile: child_profile,
        first_question_style: "playful",
        first_question_depth: "light")
      selected_question = create(:daily_question, prompt: "What felt cozy today?")
      existing_selection = create(:daily_question_selection,
        child_profile: child_profile,
        daily_question: selected_question,
        selected_on: Date.new(2026, 6, 26))
      create(:daily_question,
        prompt: "If today had a funny sound effect, what would it be?",
        question_family: "silly_to_deep",
        conversation_goal: "laughter")

      question = described_class.new(
        child_profile: child_profile,
        date: Date.new(2026, 6, 26),
        first_question_preference: preference
      ).question

      expect(question).to eq(selected_question)
      expect(child_profile.daily_question_selections.where(selected_on: Date.new(2026, 6, 26))).to contain_exactly(existing_selection)
    end

    def create_memory_response(child_profile:, daily_question: create(:daily_question), answered_on:)
      create(:memory_response,
        child_profile: child_profile,
        daily_question: daily_question,
        response_text: "A saved text memory",
        answered_on: answered_on)
    end
  end
end
