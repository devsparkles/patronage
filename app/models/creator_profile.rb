class CreatorProfile < ApplicationRecord
  belongs_to :user

  # Validations
  validates :font, inclusion: { in: %w[Inter Domine Merriweather Roboto\ Slab Roboto\ Mono] }, allow_nil: true
  validates :background_color, format: { with: /\A#[0-9A-F]{6}\z/i }, allow_nil: true
  validates :accent_color, format: { with: /\A#[0-9A-F]{6}\z/i }, allow_nil: true

  # Active Storage
  has_one_attached :cover_image
  has_one_attached :profile_avatar

  def cover_image_url
    cover_image.attached? ? Rails.application.routes.url_helpers.rails_blob_url(cover_image, only_path: true) : super
  end

  def avatar_url
    profile_avatar.attached? ? Rails.application.routes.url_helpers.rails_blob_url(profile_avatar, only_path: true) : super
  end
end
