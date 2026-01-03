class Api::V1::BatchesController < Api::V1::BaseController
  def index
    @batches = policy_scope(Batch)
    render json: @batches
  end

  def show
    @batch = Batch.find(params[:id])
    authorize @batch
    render json: @batch.as_json(include: :students)
  end
end
