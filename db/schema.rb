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

ActiveRecord::Schema[8.1].define(version: 2026_12_24_112558) do
  # These are extensions that must be enabled in order to support this database
  enable_extension "pg_catalog.plpgsql"

  create_table "admin_users", force: :cascade do |t|
    t.string "email", null: false
    t.string "password_digest", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index "lower((email)::text)", name: "index_admin_users_on_lower_email", unique: true
  end

  create_table "announcements", force: :cascade do |t|
    t.string "kind", null: false
    t.string "title", null: false
    t.text "body", null: false
    t.date "event_date"
    t.boolean "published", default: false, null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["kind", "published", "event_date"], name: "index_announcements_on_kind_and_published_and_event_date"
    t.check_constraint "kind::text = ANY (ARRAY['news'::character varying, 'event'::character varying]::text[])", name: "announcements_kind_check"
  end

  create_table "inquiries", force: :cascade do |t|
    t.string "kind", null: false
    t.string "adult_name", null: false
    t.string "email", null: false
    t.string "phone"
    t.string "grade"
    t.date "preferred_date"
    t.text "message"
    t.string "status", default: "new", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["kind", "status", "created_at"], name: "index_inquiries_on_kind_and_status_and_created_at"
    t.check_constraint "kind::text = ANY (ARRAY['admission'::character varying, 'information'::character varying, 'tour'::character varying, 'contact'::character varying, 'career'::character varying, 'donation'::character varying]::text[])", name: "inquiries_kind_check"
    t.check_constraint "status::text = ANY (ARRAY['new'::character varying, 'reviewing'::character varying, 'closed'::character varying]::text[])", name: "inquiries_status_check"
  end

  create_table "users", force: :cascade do |t|
    t.string "email", default: "", null: false
    t.string "encrypted_password", default: "", null: false
    t.string "reset_password_token"
    t.datetime "reset_password_sent_at"
    t.datetime "remember_created_at"
    t.integer "sign_in_count", default: 0, null: false
    t.datetime "current_sign_in_at"
    t.datetime "last_sign_in_at"
    t.string "current_sign_in_ip"
    t.string "last_sign_in_ip"
    t.string "confirmation_token"
    t.datetime "confirmed_at"
    t.datetime "confirmation_sent_at"
    t.string "unconfirmed_email"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.boolean "account_active", default: true, null: false
    t.bigint "account_session_version", default: 0, null: false
    t.string "account_role", default: "general_user", null: false
    t.index ["account_role"], name: "index_users_on_account_role"
    t.index ["confirmation_token"], name: "index_users_on_confirmation_token", unique: true
    t.index ["email"], name: "index_users_on_email", unique: true
    t.index ["reset_password_token"], name: "index_users_on_reset_password_token", unique: true
    t.check_constraint "account_role::text = ANY (ARRAY['general_user'::character varying, 'teacher'::character varying, 'student'::character varying, 'parent'::character varying]::text[])", name: "users_account_role_check"
  end
end
