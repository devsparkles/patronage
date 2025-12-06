class Post < ApplicationRecord
  extend FriendlyId
  include SecureExternalId

  friendly_id :title, use: :slugged

  STATUSES = %w[draft scheduled published].freeze

  # Associations
  belongs_to :user  # creator
  belongs_to :product, optional: true
  belongs_to :tier, optional: true
  has_many :product_files, dependent: :destroy
  has_many :comments, dependent: :destroy
  has_many :access_tokens, dependent: :destroy

  # Validations
  validates :title, presence: true, length: { maximum: 200 }
  validates :status, inclusion: { in: STATUSES }
  validates :external_id, presence: true, uniqueness: true

  # Scopes
  scope :published, -> { where(status: "published", deleted_at: nil) }
  scope :scheduled, -> { where(status: "scheduled").where("scheduled_for > ?", Time.current) }
  scope :for_tier, ->(tier_id) { where(tier_id: [nil, tier_id]) }
  scope :alive, -> { where(deleted_at: nil) }

  # Callbacks
  before_save :set_published_at, if: :publishing?

  # Instance methods
  def publish!(at: nil)
    if at.present? && at.future?
      update!(status: "scheduled", scheduled_for: at)
      # PublishPostWorker.perform_at(at, id)
    else
      update!(status: "published", published_at: Time.current)
      notify_subscribers
    end
  end

  def accessible_by?(user)
    return true if user == self.user  # Creator can always access
    return true if status == "published" && tier_id.nil?  # Public posts

    # Check if user has active subscription to required tier
    return false unless tier_id.present? && user.present?

    Subscription.active
      .where(user: user, product: product)
      .where("tier_id >= ?", tier_id)  # Higher tiers have access to lower tier content
      .exists?
  end

  def soft_delete!
    update!(deleted_at: Time.current)
  end

  private

  def publishing?
    status_changed? && status == "published" && published_at.nil?
  end

  def set_published_at
    self.published_at = Time.current
  end

  def notify_subscribers
    # PostNotificationWorker.perform_async(id)
  end

  def should_generate_new_friendly_id?
    title_changed? || super
  end
end
