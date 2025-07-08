class Category < ApplicationRecord
  has_many :tasks, dependent: :destroy
  belongs_to :user

  validates :category, presence: true, length: { minimum: 5, maximum: 20 }
end
