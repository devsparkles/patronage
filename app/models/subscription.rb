class Subscription < ApplicationRecord
  include SecureExternalId
  include AASM

  # Associations
  belongs_to :user, optional: true  # Can be nil for guest checkouts
  belongs_to :creator, class_name: "User"
  belongs_to :product
  belongs_to :tier
  belongs_to :price
  has_many :charges, dependent: :destroy
  has_many :subscription_plan_changes, dependent: :destroy
  has_many :access_tokens, dependent: :destroy

  # Validations
  validates :stripe_subscription_id, uniqueness: true, allow_nil: true
  validates :external_id, presence: true, uniqueness: true
  validates :status, presence: true

  # Scopes
  scope :active, -> { where(status: "active", deleted_at: nil) }
  scope :alive, -> { where(deleted_at: nil) }
  scope :for_user, ->(user) { where(user: user).or(where(email: user.email)) }

  # Callbacks
  before_create :set_current_period
  after_commit :schedule_renewal, on: :create

  # State machine (inspired by Gumroad's robust state handling)
  aasm column: :status do
    state :active, initial: true
    state :pending_cancellation
    state :cancelled
    state :ended
    state :failed

    event :cancel do
      transitions from: :active, to: :pending_cancellation
      after do
        update_column(:cancelled_at, cancel_at_period_end || current_period_end)
      end
    end

    event :end_now do
      transitions from: [:active, :pending_cancellation], to: :cancelled
      after do
        update_column(:cancelled_at, Time.current) unless cancelled_at.present?
      end
    end

    event :mark_ended do
      transitions from: [:active, :pending_cancellation], to: :ended
      after do
        update_column(:ended_at, Time.current)
      end
    end

    event :mark_failed do
      transitions from: [:active, :pending_cancellation], to: :failed
      after do
        update_column(:failed_at, Time.current)
      end
    end

    event :reactivate do
      transitions from: [:pending_cancellation, :failed], to: :active
      after do
        update_columns(cancelled_at: nil, failed_at: nil)
      end
    end
  end

  # Instance methods
  def alive?(include_pending: true)
    return false if deleted_at.present? || ended_at.present? || failed_at.present?
    return true if cancelled_at.nil?
    include_pending && cancelled_at.future?
  end

  def subscriber_email
    user&.email || email
  end

  def current_period_days_remaining
    return 0 unless current_period_end
    ((current_period_end - Time.current) / 1.day).ceil
  end

  def schedule_renewal
    return unless active? && current_period_end.present?
    # RecurringChargeWorker.perform_at(current_period_end, id)
  end

  def cancel!(at_period_end: true)
    if at_period_end
      update!(
        cancel_at_period_end: current_period_end,
        cancelled_at: current_period_end
      )
      cancel  # State transition
    else
      update!(cancelled_at: Time.current)
      end_now  # State transition
    end

    # Cancel on Stripe if subscription exists
    if stripe_subscription_id.present?
      Stripe::Subscription.update(
        stripe_subscription_id,
        cancel_at_period_end: at_period_end
      )
    end
  rescue Stripe::StripeError => e
    Rails.logger.error("Stripe cancellation failed: #{e.message}")
  end

  def change_plan!(new_tier:, new_price:, effective_at: nil)
    effective_at ||= current_period_end

    subscription_plan_changes.create!(
      from_tier: tier,
      to_tier: new_tier,
      from_price: price,
      to_price: new_price,
      effective_at: effective_at,
      change_type: new_price.amount_cents > price.amount_cents ? "upgrade" : "downgrade"
    )

    # Update on Stripe if applicable
    if stripe_subscription_id.present?
      Stripe::Subscription.update(
        stripe_subscription_id,
        items: [{ price: new_price.stripe_price_id }],
        proration_behavior: "create_prorations"
      )
    end
  rescue Stripe::StripeError => e
    Rails.logger.error("Stripe plan change failed: #{e.message}")
  end

  private

  def set_current_period
    self.current_period_start ||= Time.current
    self.current_period_end ||= calculate_period_end
  end

  def calculate_period_end
    case price.recurrence
    when "monthly"
      current_period_start + 1.month
    when "quarterly"
      current_period_start + 3.months
    when "yearly"
      current_period_start + 1.year
    end
  end
end
