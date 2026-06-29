require 'rails_helper'

RSpec.describe FirstQuestionPreference, type: :model do
  describe 'associations' do
    it 'belongs to a child profile' do
      expect(FirstQuestionPreference.reflect_on_association(:child_profile).macro).to eq(:belongs_to)
    end
  end

  describe 'validations' do
    it 'requires an allowed first question style' do
      preference = build(:first_question_preference, first_question_style: "personality")

      expect(preference).not_to be_valid
      expect(preference.errors[:first_question_style]).to include("is not included in the list")
    end

    it 'requires an allowed first question depth' do
      preference = build(:first_question_preference, first_question_depth: "deep")

      expect(preference).not_to be_valid
      expect(preference.errors[:first_question_depth]).to include("is not included in the list")
    end

    it 'allows one preference per child profile' do
      child_profile = create(:child_profile)
      create(:first_question_preference, child_profile: child_profile)

      preference = build(:first_question_preference, child_profile: child_profile)

      expect(preference).not_to be_valid
      expect(preference.errors[:child_profile_id]).to include("has already been taken")
    end

    it 'sets completed_at by default' do
      preference = build(:first_question_preference, completed_at: nil)

      expect(preference).to be_valid
      expect(preference.completed_at).to be_present
    end
  end

  describe 'preference mapping' do
    it 'maps meaningful depth to medium prompts' do
      preference = build(:first_question_preference, first_question_depth: "meaningful")

      expect(preference.preferred_question_depths).to eq([ "medium" ])
    end

    it 'maps surprise me to normal selector behavior' do
      preference = build(:first_question_preference, first_question_style: "surprise_me")

      expect(preference).to be_surprise_me
      expect(preference.preferred_question_families).to be_empty
      expect(preference.preferred_conversation_goals).to be_empty
    end
  end
end
