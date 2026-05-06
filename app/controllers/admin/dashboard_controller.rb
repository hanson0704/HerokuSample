class Admin::DashboardController < ApplicationController
  before_action :require_admin!

  def index
    @total = Complaint.count
    @pending = Complaint.where(status: "pending").count
    @assigned = Complaint.where(status: "assigned").count
    @resolved = Complaint.where(status: "resolved").count
    @recent = Complaint.includes(:user, :category).order(created_at: :desc).limit(5)
  end
end
