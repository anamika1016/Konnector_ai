class CoursesController < ApplicationController
  before_action :authenticate_user!
  before_action :set_course, only: [ :edit, :update, :destroy ]

  def index
    @courses = policy_scope(Course)
  end

  def new
    @course = Course.new(school: current_user.school)
    authorize @course
  end

  def create
    @course = Course.new(course_params)
    @course.school = current_user.school
    authorize @course
    if @course.save
      redirect_to courses_path, notice: "Course created successfully."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
    authorize @course
  end

  def update
    authorize @course
    if @course.update(course_params)
      redirect_to courses_path, notice: "Course updated successfully."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    authorize @course
    @course.destroy
    redirect_to courses_path, notice: "Course deleted successfully."
  end

  private

  def set_course
    @course = Course.find(params[:id])
  end

  def course_params
    params.require(:course).permit(:name, :description)
  end
end
