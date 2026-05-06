class AssignmentsController < ApplicationController
  before_action :require_admin!
  before_action :set_complaint

  def new
    @assignment = @complaint.build_assignment
  end

  def create
    @assignment = @complaint.build_assignment(assignment_params.merge(admin: current_user))
    if @assignment.save
      @complaint.update(status: 'assigned')
      redirect_to @complaint, notice: 'Complaint assigned successfully!'
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
    @assignment = @complaint.assignment
  end

  def update
    @assignment = @complaint.assignment
    if @assignment.update(assignment_params)
      redirect_to @complaint, notice: 'Assignment updated.'
    else
      render :edit, status: :unprocessable_entity
    end
  end

  private

  def set_complaint
    @complaint = Complaint.find(params[:complaint_id])
  end

  def assignment_params
    params.require(:assignment).permit(:note)
  end
end
