class User < ApplicationRecord
  devise :database_authenticatable, :registerable,
        :recoverable, :rememberable, :validatable

  has_many :complaints, dependent: :destroy
  has_many :assignments, foreign_key: :admin_id

  ROLES = %w[user admin].freeze

  def admin?
    role == "admin"
  end

  def user?
    role == "user"
  end
end
