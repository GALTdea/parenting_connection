require 'rails_helper'

RSpec.describe "/children/:child_profile_id/daily-question-alternative", type: :request do
  let(:user) { create(:user) }
  let(:child_profile) { create(:child_profile, user: user, name: "Gianna", age_years: 7) }

  before { sign_in user }

  describe "GET /show" do
    it "shows up to three alternatives for the signed-in parent's child" do
      current_question = create(:daily_question, prompt: "What made you smile today?", position: 1)
      create(:daily_question_selection,
        child_profile: child_profile,
        daily_question: current_question,
        selected_on: Date.current)
      create(:daily_question,
        prompt: "If today had a silly sound, what would it be?",
        question_family: "silly_to_deep",
        conversation_goal: "laughter",
        position: 2)
      create(:daily_question,
        prompt: "What would you build with a giant box?",
        question_family: "imagination_doorway",
        conversation_goal: "imagination",
        position: 3)
      create(:daily_question,
        prompt: "What tiny thing should we remember?",
        question_family: "memory_preserving",
        conversation_goal: "memory",
        position: 4)
      create(:daily_question,
        prompt: "A draft option should stay off this page.",
        review_status: "draft",
        position: 5)

      get child_profile_daily_question_alternative_url(child_profile)

      expect(response).to be_successful
      expect(response.body).to include("Choose another question")
      expect(response.body).to include("If today had a silly sound, what would it be?")
      expect(response.body).to include("What would you build with a giant box?")
      expect(response.body).to include("What tiny thing should we remember?")
      expect(response.body).not_to include("What made you smile today?")
      expect(response.body).not_to include("A draft option should stay off this page.")
      expect(response.body).not_to include("question_family")
      expect(response.body).not_to include("question_depth")
    end

    it "does not show another user's child alternatives" do
      other_child_profile = create(:child_profile)

      get child_profile_daily_question_alternative_url(other_child_profile)

      expect(response).to have_http_status(:not_found)
    end
  end

  describe "PATCH /update" do
    it "updates today's selected question and prompt snapshot" do
      current_question = create(:daily_question, prompt: "What made you smile today?", position: 1)
      selection = create(:daily_question_selection,
        child_profile: child_profile,
        daily_question: current_question,
        selected_on: Date.current)
      alternative_question = create(:daily_question,
        prompt: "If today had a silly sound, what would it be?",
        question_family: "silly_to_deep",
        conversation_goal: "laughter",
        position: 2)

      patch child_profile_daily_question_alternative_url(child_profile), params: {
        daily_question_id: alternative_question.id
      }

      expect(response).to redirect_to(child_profile_url(child_profile))
      expect(selection.reload.daily_question).to eq(alternative_question)
      expect(selection.presented_prompt).to eq(alternative_question.prompt)
      expect(selection.source_type).to eq("curated")
    end

    it "rejects unavailable questions" do
      current_question = create(:daily_question, prompt: "What made you smile today?", position: 1)
      selection = create(:daily_question_selection,
        child_profile: child_profile,
        daily_question: current_question,
        selected_on: Date.current)
      unavailable_question = create(:daily_question,
        prompt: "What should not be selected?",
        review_status: "draft",
        position: 2)

      patch child_profile_daily_question_alternative_url(child_profile), params: {
        daily_question_id: unavailable_question.id
      }

      expect(response).to redirect_to(child_profile_daily_question_alternative_url(child_profile))
      expect(selection.reload.daily_question).to eq(current_question)
    end
  end
end
