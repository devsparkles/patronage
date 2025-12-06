class Tier < ApplicationRecord
  include SecureExternalId

  # Associations
  belongs_to :product
  has_many :prices, dependent: :destroy
  has_many :subscriptions, dependent: :destroy
  has_many :posts
  has_many :product_files

  # Validations
  validates :name, presence: true
  validates :external_id, presence: true, uniqueness: true

  # Scopes
  scope :alive, -> { where(deleted_at: nil) }
  scope :ordered, -> { order(position: :asc) }

  # Instance methods
  def soft_delete!
    update!(deleted_at: Time.current)
  end
end
