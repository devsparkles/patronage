class SubscriptionPlanChange < ApplicationRecord
  belongs_to :subscription
  belongs_to :from_tier, class_name: "Tier", optional: true
  belongs_to :to_tier, class_name: "Tier"
  belongs_to :from_price, class_name: "Price", optional: true
  belongs_to :to_price, class_name: "Price"

  scope :pending, -> { where(applied: false, deleted_at: nil) }
  scope :applied, -> { where(applied: true) }
  scope :alive, -> { where(deleted_at: nil) }

  def apply!
    subscription.update!(
      tier: to_tier,
      price: to_price
    )
    update!(applied: true)
  end
end
