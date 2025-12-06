class WebhookEvent < ApplicationRecord
  STATUSES = %w[pending processed failed].freeze

  validates :source, presence: true
  validates :event_type, presence: true
  validates :status, inclusion: { in: STATUSES }

  scope :pending, -> { where(status: "pending") }
  scope :processed, -> { where(status: "processed") }
  scope :failed, -> { where(status: "failed") }

  def mark_processed!
    update!(status: "processed", processed_at: Time.current)
  end

  def mark_failed!(error)
    update!(status: "failed", error_message: error.to_s)
  end
end
