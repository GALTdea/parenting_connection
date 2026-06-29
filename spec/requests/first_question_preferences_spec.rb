require 'rails_helper'

RSpec.describe "/child_profiles/:child_profile_id/first_question_preference", type: :request do
  let(:user) { create(:user) }
  let(:child_profile) { create(:child_profile, user: user, name: "Gianna") }

  before { sign_in user }

  describe "GET /new" do
    it "renders the optional setup screen for the signed-in parent's child" do
      get new_child_profile_first_question_preference_url(child_profile)

      expect(response).to be_successful
      expect(response.body).to include("Let's choose a first question for Gianna.")
      expect(response.body).to include("Something playful")
      expect(response.body).to include("Light and fun")
      expect(response.body).to include("Skip for now")
      expect(response.body).to include("Surprise me")
      expect(response.body).to include("Choose a first question")
    end

    it "does not render setup for another user's child" do
      other_child_profile = create(:child_profile)

      get new_child_profile_first_question_preference_url(other_child_profile)

      expect(response).to have_http_status(:not_found)
    end

    it "keeps an existing same-day selection unchanged" do
      daily_question = create(:daily_question, prompt: "What felt cozy today?")
      selection = create(:daily_question_selection,
        child_profile: child_profile,
        daily_question: daily_question,
        selected_on: Date.current)

      get new_child_profile_first_question_preference_url(child_profile)

      expect(response).to redirect_to(child_profile_url(child_profile))
      expect(child_profile.daily_question_selections.where(selected_on: Date.current)).to contain_exactly(selection)
    end
  end

  describe "POST /" do
    it "stores setup preferences and creates a first-question setup selection" do
      playful_question = create(:daily_question,
        prompt: "If today had a funny sound effect, what would it be?",
        question_family: "silly_to_deep",
        question_depth: "light",
        conversation_goal: "laughter")
      create(:daily_question,
        prompt: "What ordinary thing should we remember today?",
        question_family: "memory_preserving",
        question_depth: "medium",
        conversation_goal: "memory")

      expect do
        post child_profile_first_question_preference_url(child_profile), params: {
          first_question_preference: {
            first_question_style: "playful",
            first_question_depth: "light"
          }
        }
      end.to change(FirstQuestionPreference, :count).by(1)
        .and change(DailyQuestionSelection, :count).by(1)

      expect(response).to redirect_to(child_profile_url(child_profile))
      preference = child_profile.reload.first_question_preference
      expect(preference.first_question_style).to eq("playful")
      expect(preference.first_question_depth).to eq("light")

      selection = child_profile.daily_question_selections.find_by!(selected_on: Date.current)
      expect(selection.daily_question).to eq(playful_question)
      expect(selection.source_type).to eq("first_question_setup")
      expect(selection.presented_prompt).to eq(playful_question.prompt)
    end

    it "uses normal selector behavior when the parent chooses surprise me" do
      normal_question = create(:daily_question, prompt: "What made you smile today?", position: 1)

      post child_profile_first_question_preference_url(child_profile), params: {
        first_question_preference: {
          first_question_style: "surprise_me",
          first_question_depth: "light"
        }
      }

      expect(response).to redirect_to(child_profile_url(child_profile))
      selection = child_profile.daily_question_selections.find_by!(selected_on: Date.current)
      expect(selection.daily_question).to eq(normal_question)
      expect(selection.source_type).to eq("curated")
    end

    it "falls back quietly when preferences cannot be matched" do
      fallback_question = create(:daily_question,
        prompt: "What made you smile today?",
        question_family: "inner_world",
        question_depth: "light",
        conversation_goal: "storytelling")

      post child_profile_first_question_preference_url(child_profile), params: {
        first_question_preference: {
          first_question_style: "about_family",
          first_question_depth: "medium"
        }
      }

      expect(response).to redirect_to(child_profile_url(child_profile))
      selection = child_profile.daily_question_selections.find_by!(selected_on: Date.current)
      expect(selection.daily_question).to eq(fallback_question)
      expect(selection.source_type).to eq("first_question_setup")
    end

    it "does not replace an existing same-day selection" do
      selected_question = create(:daily_question, prompt: "What felt cozy today?")
      existing_selection = create(:daily_question_selection,
        child_profile: child_profile,
        daily_question: selected_question,
        selected_on: Date.current)
      create(:daily_question,
        prompt: "If today had a funny sound effect, what would it be?",
        question_family: "silly_to_deep",
        conversation_goal: "laughter")

      post child_profile_first_question_preference_url(child_profile), params: {
        first_question_preference: {
          first_question_style: "playful",
          first_question_depth: "light"
        }
      }

      expect(response).to redirect_to(child_profile_url(child_profile))
      expect(child_profile.daily_question_selections.where(selected_on: Date.current)).to contain_exactly(existing_selection)
      expect(existing_selection.reload.source_type).to eq("curated")
    end
  end
end
