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

ActiveRecord::Schema[8.1].define(version: 2025_12_03_064529) do
  # These are extensions that must be enabled in order to support this database
  enable_extension "pg_catalog.plpgsql"

  create_table "access_tokens", force: :cascade do |t|
    t.integer "access_count", default: 0
    t.string "access_type"
    t.datetime "created_at", null: false
    t.datetime "expires_at", null: false
    t.bigint "post_id"
    t.bigint "product_file_id"
    t.bigint "subscription_id"
    t.string "token", null: false
    t.datetime "updated_at", null: false
    t.bigint "user_id"
    t.index ["expires_at"], name: "index_access_tokens_on_expires_at"
    t.index ["post_id"], name: "index_access_tokens_on_post_id"
    t.index ["product_file_id"], name: "index_access_tokens_on_product_file_id"
    t.index ["subscription_id"], name: "index_access_tokens_on_subscription_id"
    t.index ["token"], name: "index_access_tokens_on_token", unique: true
    t.index ["user_id"], name: "index_access_tokens_on_user_id"
  end

  create_table "charges", force: :cascade do |t|
    t.integer "amount_cents", null: false
    t.datetime "charged_at"
    t.datetime "created_at", null: false
    t.string "currency", default: "usd"
    t.string "external_id", null: false
    t.text "failure_message"
    t.boolean "is_refunded", default: false
    t.string "receipt_url"
    t.integer "refunded_amount_cents", default: 0
    t.string "status"
    t.string "stripe_charge_id"
    t.string "stripe_invoice_id"
    t.bigint "subscription_id"
    t.datetime "updated_at", null: false
    t.bigint "user_id"
    t.index ["external_id"], name: "index_charges_on_external_id", unique: true
    t.index ["status"], name: "index_charges_on_status"
    t.index ["stripe_charge_id"], name: "index_charges_on_stripe_charge_id"
    t.index ["subscription_id", "charged_at"], name: "index_charges_on_subscription_id_and_charged_at"
    t.index ["subscription_id"], name: "index_charges_on_subscription_id"
    t.index ["user_id"], name: "index_charges_on_user_id"
  end

  create_table "comments", force: :cascade do |t|
    t.text "content", null: false
    t.datetime "created_at", null: false
    t.datetime "deleted_at"
    t.integer "flags", default: 0, null: false
    t.bigint "parent_id"
    t.bigint "post_id", null: false
    t.datetime "updated_at", null: false
    t.bigint "user_id", null: false
    t.index ["deleted_at"], name: "index_comments_on_deleted_at"
    t.index ["parent_id"], name: "index_comments_on_parent_id"
    t.index ["post_id", "created_at"], name: "index_comments_on_post_id_and_created_at"
    t.index ["post_id"], name: "index_comments_on_post_id"
    t.index ["user_id"], name: "index_comments_on_user_id"
  end

  create_table "creator_profiles", force: :cascade do |t|
    t.string "accent_color", default: "#000000"
    t.string "avatar_url"
    t.string "background_color", default: "#ffffff"
    t.string "cover_image_url"
    t.datetime "created_at", null: false
    t.jsonb "custom_links", default: []
    t.string "display_name"
    t.string "font", default: "Inter"
    t.jsonb "social_links", default: {}
    t.datetime "updated_at", null: false
    t.bigint "user_id", null: false
    t.index ["user_id"], name: "index_creator_profiles_on_user_id"
  end

  create_table "posts", force: :cascade do |t|
    t.text "content"
    t.datetime "created_at", null: false
    t.datetime "deleted_at"
    t.string "external_id", null: false
    t.integer "flags", default: 0, null: false
    t.bigint "product_id"
    t.datetime "published_at"
    t.datetime "scheduled_for"
    t.string "slug"
    t.string "status", default: "draft"
    t.bigint "tier_id"
    t.string "title"
    t.datetime "updated_at", null: false
    t.bigint "user_id", null: false
    t.integer "view_count", default: 0
    t.index ["deleted_at"], name: "index_posts_on_deleted_at"
    t.index ["external_id"], name: "index_posts_on_external_id", unique: true
    t.index ["product_id"], name: "index_posts_on_product_id"
    t.index ["slug"], name: "index_posts_on_slug", unique: true
    t.index ["status", "published_at"], name: "index_posts_on_status_and_published_at"
    t.index ["tier_id"], name: "index_posts_on_tier_id"
    t.index ["user_id", "status"], name: "index_posts_on_user_id_and_status"
    t.index ["user_id"], name: "index_posts_on_user_id"
  end

  create_table "prices", force: :cascade do |t|
    t.boolean "active", default: true
    t.integer "amount_cents", null: false
    t.datetime "created_at", null: false
    t.string "currency", default: "usd"
    t.datetime "deleted_at"
    t.string "external_id", null: false
    t.integer "flags", default: 0, null: false
    t.string "recurrence", null: false
    t.string "stripe_price_id"
    t.bigint "tier_id", null: false
    t.datetime "updated_at", null: false
    t.index ["deleted_at"], name: "index_prices_on_deleted_at"
    t.index ["external_id"], name: "index_prices_on_external_id", unique: true
    t.index ["stripe_price_id"], name: "index_prices_on_stripe_price_id"
    t.index ["tier_id", "recurrence"], name: "index_prices_on_tier_id_and_recurrence", unique: true
    t.index ["tier_id"], name: "index_prices_on_tier_id"
  end

  create_table "product_files", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.datetime "deleted_at"
    t.string "display_name"
    t.integer "duration"
    t.string "external_id", null: false
    t.string "file_group"
    t.bigint "file_size"
    t.string "file_type"
    t.integer "flags", default: 0, null: false
    t.string "mime_type"
    t.string "name"
    t.integer "page_length"
    t.integer "position", default: 0
    t.bigint "post_id"
    t.bigint "product_id"
    t.string "s3_bucket"
    t.string "s3_key", null: false
    t.bigint "tier_id"
    t.datetime "updated_at", null: false
    t.index ["deleted_at"], name: "index_product_files_on_deleted_at"
    t.index ["external_id"], name: "index_product_files_on_external_id", unique: true
    t.index ["post_id"], name: "index_product_files_on_post_id"
    t.index ["product_id", "position"], name: "index_product_files_on_product_id_and_position"
    t.index ["product_id"], name: "index_product_files_on_product_id"
    t.index ["tier_id"], name: "index_product_files_on_tier_id"
  end

  create_table "products", force: :cascade do |t|
    t.string "cover_image_url"
    t.datetime "created_at", null: false
    t.datetime "deleted_at"
    t.text "description"
    t.string "external_id", null: false
    t.integer "flags", default: 0, null: false
    t.string "name", null: false
    t.string "permalink", null: false
    t.boolean "published", default: false
    t.datetime "published_at"
    t.datetime "updated_at", null: false
    t.bigint "user_id", null: false
    t.index ["deleted_at"], name: "index_products_on_deleted_at"
    t.index ["external_id"], name: "index_products_on_external_id", unique: true
    t.index ["permalink"], name: "index_products_on_permalink", unique: true
    t.index ["user_id", "deleted_at"], name: "index_products_on_user_id_and_deleted_at"
    t.index ["user_id"], name: "index_products_on_user_id"
  end

  create_table "subscription_plan_changes", force: :cascade do |t|
    t.boolean "applied", default: false
    t.string "change_type"
    t.datetime "created_at", null: false
    t.datetime "deleted_at"
    t.datetime "effective_at"
    t.bigint "from_price_id"
    t.bigint "from_tier_id"
    t.bigint "subscription_id", null: false
    t.bigint "to_price_id"
    t.bigint "to_tier_id"
    t.datetime "updated_at", null: false
    t.index ["deleted_at"], name: "index_subscription_plan_changes_on_deleted_at"
    t.index ["subscription_id", "applied"], name: "index_subscription_plan_changes_on_subscription_id_and_applied"
    t.index ["subscription_id"], name: "index_subscription_plan_changes_on_subscription_id"
  end

  create_table "subscriptions", force: :cascade do |t|
    t.datetime "cancel_at_period_end"
    t.datetime "cancelled_at"
    t.integer "charge_occurrence_count", default: 0
    t.datetime "created_at", null: false
    t.bigint "creator_id", null: false
    t.datetime "current_period_end"
    t.datetime "current_period_start"
    t.datetime "deleted_at"
    t.string "email"
    t.datetime "ended_at"
    t.string "external_id", null: false
    t.datetime "failed_at"
    t.integer "flags", default: 0, null: false
    t.datetime "free_trial_ends_at"
    t.bigint "price_id"
    t.bigint "product_id"
    t.string "status", default: "active"
    t.string "stripe_customer_id"
    t.string "stripe_subscription_id"
    t.bigint "tier_id"
    t.datetime "updated_at", null: false
    t.bigint "user_id"
    t.index ["creator_id"], name: "index_subscriptions_on_creator_id"
    t.index ["deleted_at"], name: "index_subscriptions_on_deleted_at"
    t.index ["external_id"], name: "index_subscriptions_on_external_id", unique: true
    t.index ["price_id"], name: "index_subscriptions_on_price_id"
    t.index ["product_id"], name: "index_subscriptions_on_product_id"
    t.index ["status", "deleted_at"], name: "index_subscriptions_on_status_and_deleted_at"
    t.index ["stripe_subscription_id"], name: "index_subscriptions_on_stripe_subscription_id", unique: true
    t.index ["tier_id"], name: "index_subscriptions_on_tier_id"
    t.index ["user_id", "status"], name: "index_subscriptions_on_user_id_and_status"
    t.index ["user_id"], name: "index_subscriptions_on_user_id"
  end

  create_table "tiers", force: :cascade do |t|
    t.text "benefits", default: [], array: true
    t.datetime "created_at", null: false
    t.datetime "deleted_at"
    t.text "description"
    t.string "external_id", null: false
    t.integer "flags", default: 0, null: false
    t.string "name", null: false
    t.integer "position", default: 0
    t.bigint "product_id", null: false
    t.datetime "updated_at", null: false
    t.index ["deleted_at"], name: "index_tiers_on_deleted_at"
    t.index ["external_id"], name: "index_tiers_on_external_id", unique: true
    t.index ["product_id", "position"], name: "index_tiers_on_product_id_and_position"
    t.index ["product_id"], name: "index_tiers_on_product_id"
  end

  create_table "transcoded_videos", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.text "error_message"
    t.string "job_id"
    t.string "original_s3_key", null: false
    t.bigint "product_file_id", null: false
    t.jsonb "resolutions", default: []
    t.string "status", default: "pending"
    t.string "transcoded_s3_key"
    t.datetime "updated_at", null: false
    t.index ["job_id"], name: "index_transcoded_videos_on_job_id"
    t.index ["product_file_id"], name: "index_transcoded_videos_on_product_file_id"
    t.index ["status"], name: "index_transcoded_videos_on_status"
  end

  create_table "users", force: :cascade do |t|
    t.text "bio"
    t.datetime "confirmation_sent_at"
    t.string "confirmation_token"
    t.datetime "confirmed_at"
    t.datetime "created_at", null: false
    t.datetime "deleted_at"
    t.string "email", null: false
    t.string "encrypted_password", null: false
    t.string "external_id", null: false
    t.integer "flags", default: 0, null: false
    t.string "name"
    t.datetime "remember_created_at"
    t.datetime "reset_password_sent_at"
    t.string "reset_password_token"
    t.string "stripe_account_id"
    t.string "stripe_customer_id"
    t.string "unconfirmed_email"
    t.datetime "updated_at", null: false
    t.string "username"
    t.index ["confirmation_token"], name: "index_users_on_confirmation_token", unique: true
    t.index ["deleted_at"], name: "index_users_on_deleted_at"
    t.index ["email"], name: "index_users_on_email", unique: true
    t.index ["external_id"], name: "index_users_on_external_id", unique: true
    t.index ["reset_password_token"], name: "index_users_on_reset_password_token", unique: true
    t.index ["stripe_account_id"], name: "index_users_on_stripe_account_id"
    t.index ["stripe_customer_id"], name: "index_users_on_stripe_customer_id"
    t.index ["username"], name: "index_users_on_username", unique: true
  end

  create_table "webhook_events", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.text "error_message"
    t.string "event_type"
    t.string "external_id"
    t.jsonb "payload"
    t.datetime "processed_at"
    t.string "source"
    t.string "status", default: "pending"
    t.datetime "updated_at", null: false
    t.index ["external_id"], name: "index_webhook_events_on_external_id", unique: true
    t.index ["source", "event_type"], name: "index_webhook_events_on_source_and_event_type"
    t.index ["status"], name: "index_webhook_events_on_status"
  end

  add_foreign_key "access_tokens", "posts"
  add_foreign_key "access_tokens", "product_files"
  add_foreign_key "access_tokens", "subscriptions"
  add_foreign_key "access_tokens", "users"
  add_foreign_key "charges", "subscriptions"
  add_foreign_key "charges", "users"
  add_foreign_key "comments", "comments", column: "parent_id"
  add_foreign_key "comments", "posts"
  add_foreign_key "comments", "users"
  add_foreign_key "creator_profiles", "users"
  add_foreign_key "posts", "products"
  add_foreign_key "posts", "tiers"
  add_foreign_key "posts", "users"
  add_foreign_key "prices", "tiers"
  add_foreign_key "product_files", "posts"
  add_foreign_key "product_files", "products"
  add_foreign_key "product_files", "tiers"
  add_foreign_key "products", "users"
  add_foreign_key "subscription_plan_changes", "prices", column: "from_price_id"
  add_foreign_key "subscription_plan_changes", "prices", column: "to_price_id"
  add_foreign_key "subscription_plan_changes", "subscriptions"
  add_foreign_key "subscription_plan_changes", "tiers", column: "from_tier_id"
  add_foreign_key "subscription_plan_changes", "tiers", column: "to_tier_id"
  add_foreign_key "subscriptions", "prices"
  add_foreign_key "subscriptions", "products"
  add_foreign_key "subscriptions", "tiers"
  add_foreign_key "subscriptions", "users"
  add_foreign_key "subscriptions", "users", column: "creator_id"
  add_foreign_key "tiers", "products"
  add_foreign_key "transcoded_videos", "product_files"
end
