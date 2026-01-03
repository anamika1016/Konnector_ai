class DashboardController < ApplicationController
  before_action :authenticate_user!

  def index
    if current_user.admin?
      redirect_to admin_root_path
    elsif current_user.school_admin?
      @school = current_user.school
      if @school
        @courses = @school.courses
        @pending_enrollments = Enrollment.joins(batch: :course).where(courses: { school_id: @school.id }, status: :pending)
      else
        @courses = []
        @pending_enrollments = []
      end
    elsif current_user.student?
      @enrollments = current_user.enrollments
      @school_id = current_user.school_id
      @available_batches = @school_id ? Batch.joins(:course).where(courses: { school_id: @school_id }) : []
    end
  end
end
