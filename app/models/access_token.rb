class AccessToken < ApplicationRecord
  belongs_to :user, optional: true
  belongs_to :subscription, optional: true
  belongs_to :post, optional: true
  belongs_to :product_file, optional: true

  before_create :generate_token

  scope :valid, -> { where("expires_at > ?", Time.current) }
  scope :expired, -> { where("expires_at <= ?", Time.current) }

  def valid?
    expires_at > Time.current
  end

  def expired?
    !valid?
  end

  private

  def generate_token
    self.token ||= SecureRandom.urlsafe_base64(32)
  end
end
