# frozen_string_literal: true

class CreateFirstQuestionPreferences < ActiveRecord::Migration[8.1]
  def change
    create_table :first_question_preferences do |t|
      t.references :child_profile, null: false, foreign_key: true, index: { unique: true }
      t.string :first_question_style, null: false
      t.string :first_question_depth, null: false
      t.datetime :completed_at, null: false

      t.timestamps
    end
  end
end
