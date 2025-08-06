class FileUpload < ApplicationRecord
  belongs_to :user
  has_one_attached :file

  before_create :generate_token
  validate :file_size_within_limit

  def file_size_within_limit
    return unless file.attached?

    if file.blob.byte_size > 1.gigabyte
      errors.add(:file, "must be less than 1GB")
    end
  end

  def short_url
    "/f/#{token}"
  end

  private

  def generate_token
    self.token = SecureRandom.hex(4)
  end
end
