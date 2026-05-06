class ComplaintsController < ApplicationController
  before_action :set_complaint, only: [ :show, :edit, :update, :destroy, :update_status ]
  before_action :check_ownership, only: [ :edit, :update, :destroy ]
  before_action :require_admin!, only: [ :update_status ]

  def index
    if current_user.admin?
      @complaints = Complaint.includes(:user, :category, :assignment).all.order(created_at: :desc)
    else
      @complaints = current_user.complaints.includes(:category, :assignment).order(created_at: :desc)
    end
  end

  def show
  end

  def new
    @complaint = Complaint.new
    @categories = Category.all
  end

  def create
    @complaint = current_user.complaints.build(complaint_params)
    if @complaint.save
      redirect_to @complaint, notice: "Complaint submitted successfully!"
    else
      @categories = Category.all
      render :new, status: :unprocessable_entity
    end
  end

  def edit
    @categories = Category.all
  end

  def update
    if @complaint.update(complaint_params)
      redirect_to @complaint, notice: "Complaint updated."
    else
      @categories = Category.all
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @complaint.destroy
    redirect_to complaints_path, notice: "Complaint deleted."
  end

  def update_status
    if @complaint.update(status: params[:status])
      redirect_to @complaint, notice: "Status updated to #{params[:status]}."
    else
      redirect_to @complaint, alert: "Failed to update status."
    end
  end

  private

  def set_complaint
    @complaint = Complaint.find(params[:id])
  end

  def complaint_params
    params.require(:complaint).permit(:title, :description, :category_id)
  end

  def check_ownership
    require_owner_or_admin!(@complaint)
  end
end
