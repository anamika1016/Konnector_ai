class EnrollmentsController < ApplicationController
  before_action :authenticate_user!

  def index
    @enrollments = policy_scope(Enrollment)
  end

  def create
    @batch = Batch.find(params[:batch_id])
    @enrollment = Enrollment.new(user: current_user, batch: @batch)
    authorize @enrollment
    if @enrollment.save
      redirect_to dashboard_path, notice: "Enrollment request submitted."
    else
      redirect_to dashboard_path, alert: "Could not submit request."
    end
  end

  def update
    @enrollment = Enrollment.find(params[:id])
    authorize @enrollment
    if @enrollment.update(enrollment_params)
      redirect_to enrollments_path, notice: "Enrollment status updated."
    else
      redirect_to enrollments_path, alert: "Could not update enrollment."
    end
  end

  private

  def enrollment_params
    params.require(:enrollment).permit(:status)
  end
end
