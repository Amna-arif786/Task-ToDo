class Todo < ApplicationRecord
  belongs_to :user

  enum :status, { uncompleted: 0, completed: 1, cancelled: 2 }, default: :uncompleted

  validates :heading, presence: true
end
