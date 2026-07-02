# This file is auto-generated from the current state of the database. Instead
# of editing this file, please use the migrations feature of Active Record to
# incrementally modify your database, and then regenerate this schema definition.
#
# This file is the source Rails uses to define your schema when running `bin/rails
# db:schema:load`. When creating a new database, `bin/rails db:schema:load` tends to
# be faster and is potentially less error prone than running all of your
# migrations from scratch. Old migrations may fail to apply correctly if those
# migrations use external dependencies or application code.
#
# It's strongly recommended that you check this file into your version control system.

ActiveRecord::Schema[8.1].define(version: 2026_07_01_000000) do
  # These are extensions that must be enabled in order to support this database
  enable_extension "pg_catalog.plpgsql"

  create_table "active_storage_attachments", force: :cascade do |t|
    t.bigint "blob_id", null: false
    t.datetime "created_at", null: false
    t.string "name", null: false
    t.bigint "record_id", null: false
    t.string "record_type", null: false
    t.index ["blob_id"], name: "index_active_storage_attachments_on_blob_id"
    t.index ["record_type", "record_id", "name", "blob_id"], name: "index_active_storage_attachments_uniqueness", unique: true
  end

  create_table "active_storage_blobs", force: :cascade do |t|
    t.bigint "byte_size", null: false
    t.string "checksum"
    t.string "content_type"
    t.datetime "created_at", null: false
    t.string "filename", null: false
    t.string "key", null: false
    t.text "metadata"
    t.string "service_name", null: false
    t.index ["key"], name: "index_active_storage_blobs_on_key", unique: true
  end

  create_table "active_storage_variant_records", force: :cascade do |t|
    t.bigint "blob_id", null: false
    t.string "variation_digest", null: false
    t.index ["blob_id", "variation_digest"], name: "index_active_storage_variant_records_uniqueness", unique: true
  end

  create_table "app_settings", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.jsonb "settings", default: {}, null: false
    t.datetime "updated_at", null: false
    t.index ["settings"], name: "index_app_settings_on_settings", using: :gin
  end

  create_table "child_profiles", force: :cascade do |t|
    t.integer "age_years"
    t.date "birthday"
    t.datetime "created_at", null: false
    t.string "name", null: false
    t.datetime "updated_at", null: false
    t.integer "user_id", null: false
    t.index ["user_id", "birthday"], name: "index_child_profiles_on_user_id_and_birthday"
    t.index ["user_id"], name: "index_child_profiles_on_user_id"
  end

  create_table "daily_question_selections", force: :cascade do |t|
    t.bigint "child_profile_id", null: false
    t.datetime "created_at", null: false
    t.bigint "daily_question_id", null: false
    t.text "presented_prompt", null: false
    t.date "selected_on", null: false
    t.bigint "source_memory_response_id"
    t.string "source_type", default: "curated", null: false
    t.datetime "updated_at", null: false
    t.index ["child_profile_id", "daily_question_id", "selected_on"], name: "index_daily_question_selections_on_child_question_and_date"
    t.index ["child_profile_id", "selected_on"], name: "index_daily_question_selections_on_child_and_selected_on", unique: true
    t.index ["child_profile_id", "source_type", "selected_on"], name: "index_daily_question_selections_on_child_source_and_date"
    t.index ["child_profile_id"], name: "index_daily_question_selections_on_child_profile_id"
    t.index ["daily_question_id"], name: "index_daily_question_selections_on_daily_question_id"
    t.index ["source_memory_response_id"], name: "index_daily_question_selections_on_source_memory_response_id"
  end

  create_table "daily_questions", force: :cascade do |t|
    t.boolean "active", default: true, null: false
    t.text "age_guidance"
    t.string "category", null: false
    t.string "conversation_goal", default: "storytelling", null: false
    t.datetime "created_at", null: false
    t.text "internal_notes"
    t.integer "max_age_years"
    t.integer "min_age_years"
    t.integer "position"
    t.text "prompt", null: false
    t.text "quality_notes"
    t.string "question_depth", default: "light", null: false
    t.string "question_family", default: "inner_world", null: false
    t.string "review_status", default: "approved", null: false
    t.string "slug", null: false
    t.string "tags", default: [], null: false, array: true
    t.datetime "updated_at", null: false
    t.index ["active", "position"], name: "index_daily_questions_on_active_and_position"
    t.index ["prompt"], name: "index_daily_questions_on_prompt", unique: true
    t.index ["slug"], name: "index_daily_questions_on_slug", unique: true
  end

  create_table "first_question_preferences", force: :cascade do |t|
    t.bigint "child_profile_id", null: false
    t.datetime "completed_at", null: false
    t.datetime "created_at", null: false
    t.string "first_question_depth", null: false
    t.string "first_question_style", null: false
    t.datetime "updated_at", null: false
    t.index ["child_profile_id"], name: "index_first_question_preferences_on_child_profile_id", unique: true
  end

  create_table "friendly_id_slugs", force: :cascade do |t|
    t.datetime "created_at"
    t.string "scope"
    t.string "slug", null: false
    t.integer "sluggable_id", null: false
    t.string "sluggable_type", limit: 50
    t.index ["slug", "sluggable_type", "scope"], name: "index_friendly_id_slugs_on_slug_and_sluggable_type_and_scope", unique: true
    t.index ["slug", "sluggable_type"], name: "index_friendly_id_slugs_on_slug_and_sluggable_type"
    t.index ["sluggable_type", "sluggable_id"], name: "index_friendly_id_slugs_on_sluggable_type_and_sluggable_id"
  end

  create_table "memory_responses", force: :cascade do |t|
    t.date "answered_on", null: false
    t.bigint "child_profile_id", null: false
    t.datetime "created_at", null: false
    t.bigint "daily_question_id", null: false
    t.text "prompt_snapshot", null: false
    t.text "response_text"
    t.datetime "updated_at", null: false
    t.index ["child_profile_id", "answered_on"], name: "index_memory_responses_on_child_profile_id_and_answered_on"
    t.index ["child_profile_id"], name: "index_memory_responses_on_child_profile_id"
    t.index ["daily_question_id"], name: "index_memory_responses_on_daily_question_id"
  end

  create_table "plans", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "crm_id"
    t.string "currency", null: false
    t.string "description"
    t.string "duration", null: false
    t.string "name", null: false
    t.float "price", null: false
    t.datetime "updated_at", null: false
  end

  create_table "roles", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "name"
    t.json "permissions", default: "{}", null: false
    t.integer "space_id"
    t.string "type"
    t.datetime "updated_at", null: false
    t.string "value"
    t.index ["space_id"], name: "index_roles_on_space_id"
  end

  create_table "spaces", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "name"
    t.integer "status", default: 0
    t.datetime "updated_at", null: false
  end

  create_table "subscriptions", force: :cascade do |t|
    t.datetime "end_date"
    t.integer "plan_id", null: false
    t.integer "seats"
    t.integer "space_id", null: false
    t.datetime "start_date", null: false
    t.index ["end_date"], name: "index_subscriptions_on_end_date"
    t.index ["plan_id"], name: "index_subscriptions_on_plan_id"
    t.index ["space_id"], name: "index_subscriptions_on_space_id"
  end

  create_table "user_roles", force: :cascade do |t|
    t.integer "role_id", null: false
    t.integer "space_id", null: false
    t.integer "user_id", null: false
    t.index ["role_id"], name: "index_user_roles_on_role_id"
    t.index ["user_id", "space_id"], name: "index_user_roles_on_user_id_and_space_id", unique: true
  end

  create_table "users", force: :cascade do |t|
    t.boolean "admin", default: false
    t.datetime "created_at", null: false
    t.string "email", default: "", null: false
    t.string "encrypted_password", default: "", null: false
    t.string "first_name"
    t.datetime "invitation_accepted_at"
    t.datetime "invitation_created_at"
    t.integer "invitation_limit"
    t.datetime "invitation_sent_at"
    t.string "invitation_token"
    t.integer "invited_by_id"
    t.string "invited_by_type"
    t.string "last_name"
    t.string "phone"
    t.datetime "remember_created_at"
    t.datetime "reset_password_sent_at"
    t.string "reset_password_token"
    t.string "session_token"
    t.string "slug"
    t.integer "status", default: 0
    t.datetime "updated_at", null: false
    t.index ["email"], name: "index_users_on_email", unique: true
    t.index ["invitation_token"], name: "index_users_on_invitation_token", unique: true
    t.index ["reset_password_token"], name: "index_users_on_reset_password_token", unique: true
    t.index ["slug"], name: "index_users_on_slug", unique: true
  end

  add_foreign_key "active_storage_attachments", "active_storage_blobs", column: "blob_id"
  add_foreign_key "active_storage_variant_records", "active_storage_blobs", column: "blob_id"
  add_foreign_key "child_profiles", "users"
  add_foreign_key "daily_question_selections", "child_profiles"
  add_foreign_key "daily_question_selections", "daily_questions"
  add_foreign_key "daily_question_selections", "memory_responses", column: "source_memory_response_id"
  add_foreign_key "first_question_preferences", "child_profiles"
  add_foreign_key "memory_responses", "child_profiles"
  add_foreign_key "memory_responses", "daily_questions"
  add_foreign_key "roles", "spaces"
end
