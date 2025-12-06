class CreateCoreSchema < ActiveRecord::Migration[8.1]
  def change
    # Users table (dual-purpose: creators + buyers)
    create_table :users do |t|
      t.string :external_id, null: false
      t.string :email, null: false
      t.string :username
      t.string :name
      t.text :bio

      # Devise fields
      t.string :encrypted_password, null: false
      t.string :reset_password_token
      t.datetime :reset_password_sent_at
      t.datetime :remember_created_at
      t.string :confirmation_token
      t.datetime :confirmed_at
      t.datetime :confirmation_sent_at
      t.string :unconfirmed_email

      # Stripe IDs
      t.string :stripe_account_id
      t.string :stripe_customer_id

      # Feature flags (bitfield integer)
      t.integer :flags, default: 0, null: false

      t.timestamps
      t.datetime :deleted_at
    end

    add_index :users, :external_id, unique: true
    add_index :users, :email, unique: true
    add_index :users, :username, unique: true
    add_index :users, :reset_password_token, unique: true
    add_index :users, :confirmation_token, unique: true
    add_index :users, :stripe_account_id
    add_index :users, :stripe_customer_id
    add_index :users, :deleted_at

    # Creator Profiles (styling/branding)
    create_table :creator_profiles do |t|
      t.references :user, null: false, foreign_key: true
      t.string :display_name
      t.string :cover_image_url
      t.string :avatar_url
      t.string :font, default: "Inter"
      t.string :background_color, default: "#ffffff"
      t.string :accent_color, default: "#000000"
      t.jsonb :custom_links, default: []
      t.jsonb :social_links, default: {}

      t.timestamps
    end

    # Products (membership offerings)
    create_table :products do |t|
      t.references :user, null: false, foreign_key: true
      t.string :external_id, null: false
      t.string :name, null: false
      t.text :description
      t.string :permalink, null: false
      t.string :cover_image_url
      t.integer :flags, default: 0, null: false
      t.boolean :published, default: false
      t.datetime :published_at

      t.timestamps
      t.datetime :deleted_at
    end

    add_index :products, :external_id, unique: true
    add_index :products, :permalink, unique: true
    add_index :products, [:user_id, :deleted_at]
    add_index :products, :deleted_at

    # Membership Tiers (variants)
    create_table :tiers do |t|
      t.references :product, null: false, foreign_key: true
      t.string :external_id, null: false
      t.string :name, null: false
      t.text :description
      t.text :benefits, array: true, default: []
      t.integer :position, default: 0
      t.integer :flags, default: 0, null: false

      t.timestamps
      t.datetime :deleted_at
    end

    add_index :tiers, :external_id, unique: true
    add_index :tiers, [:product_id, :position]
    add_index :tiers, :deleted_at

    # Prices (pricing options for tiers)
    create_table :prices do |t|
      t.references :tier, null: false, foreign_key: true
      t.string :external_id, null: false
      t.string :stripe_price_id
      t.integer :amount_cents, null: false
      t.string :currency, default: "usd"
      t.string :recurrence, null: false  # monthly, quarterly, yearly
      t.boolean :active, default: true
      t.integer :flags, default: 0, null: false

      t.timestamps
      t.datetime :deleted_at
    end

    add_index :prices, :external_id, unique: true
    add_index :prices, :stripe_price_id
    add_index :prices, [:tier_id, :recurrence], unique: true
    add_index :prices, :deleted_at

    # Subscriptions (inspired by Gumroad's robust model)
    create_table :subscriptions do |t|
      t.references :user, foreign_key: true
      t.bigint :creator_id, null: false
      t.references :product, foreign_key: true
      t.references :tier, foreign_key: true
      t.references :price, foreign_key: true
      t.string :external_id, null: false
      t.string :stripe_subscription_id
      t.string :stripe_customer_id

      # State tracking
      t.string :status, default: "active"
      t.datetime :current_period_start
      t.datetime :current_period_end
      t.datetime :cancel_at_period_end
      t.datetime :cancelled_at
      t.datetime :ended_at
      t.datetime :failed_at
      t.datetime :free_trial_ends_at

      # Metadata
      t.string :email  # for gift subscriptions
      t.integer :flags, default: 0, null: false
      t.integer :charge_occurrence_count, default: 0

      t.timestamps
      t.datetime :deleted_at
    end

    add_index :subscriptions, :external_id, unique: true
    add_index :subscriptions, :stripe_subscription_id, unique: true
    add_index :subscriptions, [:user_id, :status]
    add_index :subscriptions, :creator_id
    add_index :subscriptions, [:status, :deleted_at]
    add_index :subscriptions, :deleted_at
    add_foreign_key :subscriptions, :users, column: :creator_id

    # Subscription Plan Changes (for upgrades/downgrades)
    create_table :subscription_plan_changes do |t|
      t.references :subscription, null: false, foreign_key: true
      t.bigint :from_tier_id
      t.bigint :to_tier_id
      t.bigint :from_price_id
      t.bigint :to_price_id
      t.datetime :effective_at
      t.boolean :applied, default: false
      t.string :change_type  # upgrade, downgrade

      t.timestamps
      t.datetime :deleted_at
    end

    add_index :subscription_plan_changes, [:subscription_id, :applied]
    add_index :subscription_plan_changes, :deleted_at
    add_foreign_key :subscription_plan_changes, :tiers, column: :from_tier_id
    add_foreign_key :subscription_plan_changes, :tiers, column: :to_tier_id
    add_foreign_key :subscription_plan_changes, :prices, column: :from_price_id
    add_foreign_key :subscription_plan_changes, :prices, column: :to_price_id

    # Charges (individual payment records)
    create_table :charges do |t|
      t.references :subscription, foreign_key: true
      t.references :user, foreign_key: true
      t.string :external_id, null: false
      t.string :stripe_charge_id
      t.string :stripe_invoice_id
      t.integer :amount_cents, null: false
      t.string :currency, default: "usd"
      t.string :status  # succeeded, failed, pending, refunded
      t.text :failure_message
      t.string :receipt_url
      t.datetime :charged_at
      t.boolean :is_refunded, default: false
      t.integer :refunded_amount_cents, default: 0

      t.timestamps
    end

    add_index :charges, :external_id, unique: true
    add_index :charges, :stripe_charge_id
    add_index :charges, [:subscription_id, :charged_at]
    add_index :charges, :status

    # Posts (content updates for members)
    create_table :posts do |t|
      t.references :user, null: false, foreign_key: true
      t.references :product, foreign_key: true
      t.references :tier, foreign_key: true
      t.string :external_id, null: false
      t.string :slug
      t.string :title
      t.text :content  # Rich HTML content
      t.string :status, default: "draft"  # draft, scheduled, published
      t.datetime :published_at
      t.datetime :scheduled_for
      t.integer :flags, default: 0, null: false
      t.integer :view_count, default: 0

      t.timestamps
      t.datetime :deleted_at
    end

    add_index :posts, :external_id, unique: true
    add_index :posts, :slug, unique: true
    add_index :posts, [:status, :published_at]
    add_index :posts, [:user_id, :status]
    add_index :posts, :deleted_at

    # Product Files (digital downloads)
    create_table :product_files do |t|
      t.references :product, foreign_key: true
      t.references :tier, foreign_key: true
      t.references :post, foreign_key: true
      t.string :external_id, null: false
      t.string :name
      t.string :display_name
      t.string :file_type  # video, audio, pdf, ebook, image, archive
      t.string :file_group
      t.string :s3_key, null: false
      t.string :s3_bucket
      t.bigint :file_size
      t.string :mime_type
      t.integer :duration  # for video/audio in seconds
      t.integer :page_length  # for PDFs
      t.integer :position, default: 0
      t.integer :flags, default: 0, null: false

      t.timestamps
      t.datetime :deleted_at
    end

    add_index :product_files, :external_id, unique: true
    add_index :product_files, [:product_id, :position]
    add_index :product_files, :deleted_at

    # Transcoded Videos (HLS streaming)
    create_table :transcoded_videos do |t|
      t.references :product_file, null: false, foreign_key: true
      t.string :original_s3_key, null: false
      t.string :transcoded_s3_key
      t.string :job_id  # AWS MediaConvert job ID
      t.string :status, default: "pending"  # pending, processing, completed, failed
      t.jsonb :resolutions, default: []  # ["480p", "720p", "1080p"]
      t.text :error_message

      t.timestamps
    end

    add_index :transcoded_videos, :status
    add_index :transcoded_videos, :job_id

    # Access Tokens (secure file delivery)
    create_table :access_tokens do |t|
      t.references :user, foreign_key: true
      t.references :subscription, foreign_key: true
      t.references :post, foreign_key: true
      t.references :product_file, foreign_key: true
      t.string :token, null: false
      t.datetime :expires_at, null: false
      t.string :access_type  # download, stream
      t.integer :access_count, default: 0

      t.timestamps
    end

    add_index :access_tokens, :token, unique: true
    add_index :access_tokens, :expires_at

    # Webhooks (for Stripe events)
    create_table :webhook_events do |t|
      t.string :external_id
      t.string :source  # stripe, paypal, etc.
      t.string :event_type
      t.jsonb :payload
      t.string :status, default: "pending"  # pending, processed, failed
      t.text :error_message
      t.datetime :processed_at

      t.timestamps
    end

    add_index :webhook_events, :external_id, unique: true
    add_index :webhook_events, [:source, :event_type]
    add_index :webhook_events, :status

    # Comments (on posts)
    create_table :comments do |t|
      t.references :post, null: false, foreign_key: true
      t.references :user, null: false, foreign_key: true
      t.bigint :parent_id
      t.text :content, null: false
      t.integer :flags, default: 0, null: false

      t.timestamps
      t.datetime :deleted_at
    end

    add_index :comments, :parent_id
    add_index :comments, [:post_id, :created_at]
    add_index :comments, :deleted_at
    add_foreign_key :comments, :comments, column: :parent_id
  end
end
