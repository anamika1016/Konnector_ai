class Admin::SchoolAdminsController < Admin::BaseController
  def index
    @school_admins = User.school_admin
  end

  def new
    @school_admin = User.new(role: :school_admin)
  end

  def create
    @school_admin = User.new(school_admin_params)
    @school_admin.role = :school_admin
    if @school_admin.save
      redirect_to admin_school_admins_path, notice: "School Admin created successfully."
    else
      render :new, status: :unprocessable_entity
    end
  end

  private

  def school_admin_params
    params.require(:user).permit(:name, :email, :password, :password_confirmation, :school_id)
  end
end
