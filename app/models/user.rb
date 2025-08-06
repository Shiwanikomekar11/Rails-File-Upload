class User < ApplicationRecord
  has_many :file_uploads

  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable
end
