class SchoolsController < ApplicationController
  before_action :authenticate_user!
  before_action :set_school

  def edit
    authorize @school
  end

  def update
    authorize @school
    if @school.update(school_params)
      redirect_to dashboard_path, notice: "School updated successfully."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  private

  def set_school
    @school = School.find(params[:id])
  end

  def school_params
    params.require(:school).permit(:name, :address, :contact_number)
  end
end
