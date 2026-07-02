require 'rails_helper'

RSpec.describe ChildProfile, type: :model do
  describe 'associations' do
    it 'belongs to a user' do
      expect(ChildProfile.reflect_on_association(:user).macro).to eq(:belongs_to)
    end

    it 'has many memory responses' do
      expect(ChildProfile.reflect_on_association(:memory_responses).macro).to eq(:has_many)
    end

    it 'has one first question preference' do
      expect(ChildProfile.reflect_on_association(:first_question_preference).macro).to eq(:has_one)
    end
  end

  describe 'validations' do
    it 'requires a name' do
      child_profile = build(:child_profile, name: nil)

      expect(child_profile).not_to be_valid
      expect(child_profile.errors[:name]).to include("can't be blank")
    end

    it 'allows birthday to be omitted' do
      child_profile = build(:child_profile, birthday: nil)

      expect(child_profile).to be_valid
    end

    it 'does not allow a future birthday' do
      child_profile = build(:child_profile, birthday: 1.day.from_now.to_date)

      expect(child_profile).not_to be_valid
      expect(child_profile.errors[:birthday]).to include("can't be in the future")
    end

    it 'allows age to be omitted' do
      child_profile = build(:child_profile, age_years: nil)

      expect(child_profile).to be_valid
    end

    it 'requires age to be a reasonable whole number when present' do
      child_profile = build(:child_profile, age_years: 19)

      expect(child_profile).not_to be_valid
      expect(child_profile.errors[:age_years]).to include("must be less than or equal to 18")
    end
  end

  describe '#age_on' do
    it 'uses age when birthday is omitted' do
      child_profile = build(:child_profile, birthday: nil, age_years: 7)

      expect(child_profile.age_on(Date.current)).to eq(7)
    end

    it 'uses birthday for an exact age when birthday is present' do
      child_profile = build(:child_profile, birthday: Date.new(2018, 5, 12), age_years: 7)

      expect(child_profile.age_on(Date.new(2026, 5, 11))).to eq(7)
      expect(child_profile.age_on(Date.new(2026, 5, 12))).to eq(8)
    end
  end
end
