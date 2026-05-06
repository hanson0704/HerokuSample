class Complaint < ApplicationRecord
  belongs_to :user
  belongs_to :category
  has_one :assignment, dependent: :destroy

  STATUSES = %w[pending assigned resolved rejected].freeze

  validates :title, presence: true, length: { minimum: 5 }
  validates :description, presence: true, length: { minimum: 10 }
  validates :status, inclusion: { in: STATUSES }

  after_initialize :set_default_status, if: :new_record?

  private

  def set_default_status
    self.status ||= "pending"
  end
end
