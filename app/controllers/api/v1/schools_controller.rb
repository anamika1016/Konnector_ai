class Api::V1::SchoolsController < Api::V1::BaseController
  def index
    @schools = School.all
    render json: @schools
  end

  def show
    @school = School.find(params[:id])
    render json: @school
  end
end
