class User < ApplicationRecord
  include SecureExternalId

  # Devise modules
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable,
         :trackable

  # Feature flags (inspired by Gumroad's FlagShihTzu pattern)
  include FlagShihTzu
  has_flags 1 => :creator_mode,
            2 => :email_notifications_enabled,
            3 => :two_factor_enabled,
            4 => :newsletter_enabled,
            column: "flags",
            flag_query_mode: :bit_operator,
            check_for_column: false

  # Associations
  has_one :creator_profile, dependent: :destroy
  has_many :products, dependent: :destroy
  has_many :posts, dependent: :destroy
  has_many :subscriptions_as_creator, class_name: "Subscription", foreign_key: :creator_id, dependent: :destroy
  has_many :subscriptions_as_subscriber, class_name: "Subscription", dependent: :destroy
  has_many :charges, dependent: :destroy
  has_many :comments, dependent: :destroy

  # Active Storage
  has_one_attached :avatar
  has_one_attached :cover_image

  # Virtual attribute for authenticating with either username or email
  attr_accessor :login

  # Validations
  validates :username,
            uniqueness: { case_sensitive: false },
            format: { with: /\A[a-z0-9_-]+\z/i },
            length: { minimum: 3, maximum: 30 },
            allow_nil: true
  validates :email, presence: true, uniqueness: true
  validates :external_id, presence: true, uniqueness: true

  # Scopes
  scope :creators, -> { where("flags & ? > 0", flag_mapping[:flags][:creator_mode]) }
  scope :alive, -> { where(deleted_at: nil) }

  # Callbacks
  after_create :create_default_creator_profile, if: :creator_mode?

  # Instance methods
  def display_name
    name.presence || username.presence || "User ##{external_id}"
  end

  def username_or_id
    username.presence || external_id
  end

  def subdomain
    return unless username.present?
    "#{username}#{ENV['SUBDOMAIN_SUFFIX']}"
  end

  def profile_url
    return unless username.present?
    "https://#{subdomain}"
  end

  def is_creator?
    creator_mode? && products.published.exists?
  end

  def is_subscriber?
    subscriptions_as_subscriber.active.exists?
  end

  def active_subscriptions
    subscriptions_as_subscriber.where(status: "active").where(deleted_at: nil)
  end

  def soft_delete!
    update!(
      deleted_at: Time.current,
      username: nil,
      email: "deleted_#{external_id}@deleted.com"
    )
    subscriptions_as_subscriber.where(status: "active").each(&:cancel!)
  end

  def avatar_url
    avatar.attached? ? Rails.application.routes.url_helpers.rails_blob_url(avatar, only_path: true) : nil
  end

  def cover_image_url
    cover_image.attached? ? Rails.application.routes.url_helpers.rails_blob_url(cover_image, only_path: true) : nil
  end

  # Class methods
  def self.find_for_database_authentication(warden_conditions)
    conditions = warden_conditions.dup
    if (login = conditions.delete(:login))
      where(conditions.to_h).where(["lower(username) = :value OR lower(email) = :value", { value: login.downcase }]).first
    elsif conditions.has_key?(:username) || conditions.has_key?(:email)
      where(conditions.to_h).first
    end
  end

  private

  def create_default_creator_profile
    CreatorProfile.create!(user: self) unless creator_profile.present?
  end
end
