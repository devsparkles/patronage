class Charge < ApplicationRecord
  include SecureExternalId

  STATUSES = %w[succeeded failed pending refunded].freeze

  # Associations
  belongs_to :subscription, optional: true
  belongs_to :user

  # Validations
  validates :amount_cents, presence: true, numericality: { greater_than: 0 }
  validates :status, inclusion: { in: STATUSES }
  validates :external_id, presence: true, uniqueness: true

  # MoneyRails
  monetize :amount_cents
  monetize :refunded_amount_cents

  # Scopes
  scope :successful, -> { where(status: "succeeded") }
  scope :failed, -> { where(status: "failed") }
  scope :refunded, -> { where(is_refunded: true) }

  # Instance methods
  def refund!(amount_cents: nil)
    refund_amount = amount_cents || self.amount_cents

    if stripe_charge_id.present?
      Stripe::Refund.create(
        charge: stripe_charge_id,
        amount: refund_amount
      )
    end

    update!(
      is_refunded: true,
      refunded_amount_cents: refund_amount,
      status: "refunded"
    )
  rescue Stripe::StripeError => e
    Rails.logger.error("Refund failed: #{e.message}")
    false
  end
end
