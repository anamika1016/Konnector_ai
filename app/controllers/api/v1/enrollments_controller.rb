class Api::V1::EnrollmentsController < Api::V1::BaseController
  def index
    @enrollments = policy_scope(Enrollment)
    render json: @enrollments
  end

  def create
    @batch = Batch.find(params[:batch_id])
    @enrollment = Enrollment.new(user: current_user, batch: @batch)
    authorize @enrollment
    if @enrollment.save
      render json: @enrollment, status: :created
    else
      render json: @enrollment.errors, status: :unprocessable_entity
    end
  end

  def update
    @enrollment = Enrollment.find(params[:id])
    authorize @enrollment
    if @enrollment.update(enrollment_params)
      render json: @enrollment
    else
      render json: @enrollment.errors, status: :unprocessable_entity
    end
  end

  private

  def enrollment_params
    params.require(:enrollment).permit(:status)
  end
end
