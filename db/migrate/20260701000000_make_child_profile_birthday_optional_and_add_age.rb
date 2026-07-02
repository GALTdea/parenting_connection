# frozen_string_literal: true

class MakeChildProfileBirthdayOptionalAndAddAge < ActiveRecord::Migration[8.1]
  def change
    add_column :child_profiles, :age_years, :integer
    change_column_null :child_profiles, :birthday, true
  end
end
