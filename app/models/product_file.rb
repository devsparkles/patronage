class ProductFile < ApplicationRecord
  include SecureExternalId

  FILE_TYPES = %w[video audio pdf ebook image archive].freeze

  # Associations
  belongs_to :product, optional: true
  belongs_to :tier, optional: true
  belongs_to :post, optional: true
  has_many :transcoded_videos, dependent: :destroy
  has_many :access_tokens, dependent: :destroy

  # Active Storage
  has_one_attached :file

  # Validations
  validates :external_id, presence: true, uniqueness: true
  validates :file_type, inclusion: { in: FILE_TYPES }, allow_nil: true

  # Scopes
  scope :alive, -> { where(deleted_at: nil) }
  scope :ordered, -> { order(position: :asc) }
  scope :videos, -> { where(file_type: "video") }
  scope :audios, -> { where(file_type: "audio") }
  scope :pdfs, -> { where(file_type: "pdf") }

  # Callbacks
  after_create_commit :enqueue_video_analysis, if: :video?
  after_commit :update_s3_metadata, on: :create

  # Instance methods
  def video?
    file_type == "video"
  end

  def audio?
    file_type == "audio"
  end

  def streamable?
    video? && transcoded_videos.where(status: "completed").exists?
  end

  def soft_delete!
    update!(deleted_at: Time.current)
    file.purge_later if file.attached?
  end

  def display_file_name
    display_name.presence || name.presence || file.filename.to_s
  end

  def file_url
    file.attached? ? Rails.application.routes.url_helpers.rails_blob_url(file, only_path: true) : nil
  end

  private

  def enqueue_video_analysis
    # AnalyzeVideoWorker.perform_async(id)
  end

  def update_s3_metadata
    return unless file.attached?

    update_columns(
      s3_key: file.blob.key,
      s3_bucket: ENV["AWS_S3_BUCKET"],
      file_size: file.blob.byte_size,
      mime_type: file.blob.content_type,
      name: file.blob.filename.to_s
    )
  end
end
