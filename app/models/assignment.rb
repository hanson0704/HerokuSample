class Assignment < ApplicationRecord
  belongs_to :complaint
  belongs_to :admin, class_name: "User"

  validates :note, presence: true
end
