module SecureExternalId
  extend ActiveSupport::Concern

  included do
    before_create :generate_external_id
  end

  private

  def generate_external_id
    return if external_id.present?

    loop do
      candidate = SecureRandom.base58(12)
      break self.external_id = candidate unless self.class.exists?(external_id: candidate)
    end
  end
end
