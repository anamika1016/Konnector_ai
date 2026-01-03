class BatchesController < ApplicationController
  before_action :authenticate_user!
  before_action :set_batch, only: [ :show, :edit, :update, :destroy ]

  def index
    @batches = policy_scope(Batch)
  end

  def show
    # Students view classmates
    @enrollments = @batch.enrollments.approved
  end

  def new
    @batch = Batch.new
    authorize @batch
  end

  def create
    @batch = Batch.new(batch_params)
    authorize @batch
    if @batch.save
      redirect_to batches_path, notice: "Batch created successfully."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
    authorize @batch
  end

  def update
    authorize @batch
    if @batch.update(batch_params)
      redirect_to batches_path, notice: "Batch updated successfully."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    authorize @batch
    @batch.destroy
    redirect_to batches_path, notice: "Batch deleted successfully."
  end

  private

  def set_batch
    @batch = Batch.find(params[:id])
  end

  def batch_params
    params.require(:batch).permit(:name, :start_date, :end_date, :course_id)
  end
end
