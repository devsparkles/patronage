class Product < ApplicationRecord
  extend FriendlyId
  include SecureExternalId

  friendly_id :name, use: :slugged

  include FlagShihTzu
  has_flags 1 => :auto_renew_enabled,
            2 => :allow_comments,
            3 => :block_access_after_cancellation,
            column: "flags",
            flag_query_mode: :bit_operator,
            check_for_column: false

  # Associations
  belongs_to :user
  has_many :tiers, -> { order(position: :asc) }, dependent: :destroy
  has_many :prices, through: :tiers
  has_many :subscriptions, dependent: :destroy
  has_many :posts, dependent: :destroy
  has_many :product_files, dependent: :destroy

  # Active Storage
  has_one_attached :cover_image

  # Validations
  validates :name, presence: true, length: { maximum: 100 }
  validates :permalink, presence: true, uniqueness: true
  validates :external_id, presence: true, uniqueness: true

  # Scopes
  scope :published, -> { where(published: true, deleted_at: nil) }
  scope :alive, -> { where(deleted_at: nil) }

  # Callbacks
  before_validation :generate_permalink, on: :create

  # Instance methods
  def active_subscribers_count
    subscriptions.where(status: "active", deleted_at: nil).count
  end

  def monthly_recurring_revenue
    subscriptions.joins(:price)
      .where(status: "active", deleted_at: nil)
      .where(prices: { recurrence: "monthly" })
      .sum("prices.amount_cents") / 100.0
  end

  def total_revenue
    charges.where(status: "succeeded").sum(:amount_cents) / 100.0
  end

  def soft_delete!
    update!(deleted_at: Time.current)
    subscriptions.where(status: "active").each { |s| s.cancel!(at_period_end: false) }
  end

  def cover_image_url
    cover_image.attached? ? Rails.application.routes.url_helpers.rails_blob_url(cover_image, only_path: true) : super
  end

  private

  def generate_permalink
    self.permalink ||= name.parameterize if name.present?
  end

  def should_generate_new_friendly_id?
    name_changed? || super
  end
end
