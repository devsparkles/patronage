class Price < ApplicationRecord
  include SecureExternalId

  RECURRENCES = %w[monthly quarterly yearly].freeze

  # Associations
  belongs_to :tier
  has_many :subscriptions, dependent: :destroy

  # Validations
  validates :amount_cents, presence: true, numericality: { greater_than: 0 }
  validates :recurrence, presence: true, inclusion: { in: RECURRENCES }
  validates :external_id, presence: true, uniqueness: true
  validates :recurrence, uniqueness: { scope: :tier_id }

  # Scopes
  scope :active, -> { where(active: true, deleted_at: nil) }
  scope :alive, -> { where(deleted_at: nil) }

  # MoneyRails
  monetize :amount_cents

  # Instance methods
  def display_price
    "#{amount.format} / #{recurrence}"
  end

  def monthly_equivalent_cents
    case recurrence
    when "monthly"
      amount_cents
    when "quarterly"
      (amount_cents / 3.0).round
    when "yearly"
      (amount_cents / 12.0).round
    end
  end

  def soft_delete!
    update!(deleted_at: Time.current, active: false)
  end
end
