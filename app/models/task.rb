class Task < ApplicationRecord
  belongs_to :category

  validates :task, presence: true, length: { minimum: 5, maximum: 20 }
  validates :deadline, presence: true
  validates :status, inclusion: { in: [true, false] }
end
