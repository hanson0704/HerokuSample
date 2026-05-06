class ApplicationController < ActionController::Base
  before_action :authenticate_user!

  def require_admin!
    redirect_to root_path, alert: "Access denied." unless current_user&.admin?
  end

  def require_owner_or_admin!(complaint)
    unless current_user.admin? || complaint.user == current_user
      redirect_to root_path, alert: "Access denied."
    end
  end
end
