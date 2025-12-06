class Comment < ApplicationRecord
  belongs_to :post
  belongs_to :user
  belongs_to :parent, class_name: "Comment", optional: true
  has_many :replies, class_name: "Comment", foreign_key: :parent_id, dependent: :destroy

  validates :content, presence: true

  scope :alive, -> { where(deleted_at: nil) }
  scope :top_level, -> { where(parent_id: nil) }

  def soft_delete!
    update!(deleted_at: Time.current)
  end
end
