class FileUpload < ApplicationRecord
  belongs_to :user
  has_one_attached :file

  before_create :generate_token

  def short_url
    "/f/#{token}"
  end

  private

  def generate_token
    self.token = SecureRandom.hex(4)
  end
end
