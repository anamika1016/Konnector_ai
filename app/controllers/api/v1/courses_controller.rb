class Api::V1::CoursesController < Api::V1::BaseController
  def index
    @courses = policy_scope(Course)
    render json: @courses
  end

  def show
    @course = Course.find(params[:id])
    authorize @course
    render json: @course
  end
end
