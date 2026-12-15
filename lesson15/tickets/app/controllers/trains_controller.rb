class TrainsController < ApplicationController
  before_action :set_train, only: %i[show edit update destroy]

  def index
    @trains = Train.includes(:route, :current_station).order(:number)
  end

  def show
  end

  def new
    @train = Train.new
  end

  def edit
  end

  def create
    @train = Train.new(train_params)

    if @train.save
      redirect_to @train, notice: "Train was successfully created."
    else
      render :new, status: :unprocessable_content
    end
  end

  def update
    if @train.update(train_params)
      redirect_to @train, notice: "Train was successfully updated.", status: :see_other
    else
      render :edit, status: :unprocessable_content
    end
  end

  def destroy
    @train.destroy!
    redirect_to trains_path, notice: "Train was successfully deleted.", status: :see_other
  end

  private

  def set_train
    @train = Train.find(params.expect(:id))
  end

  def train_params
    params.expect(train: [ :number, :route_id, :current_station_id, car_ids: [] ])
  end
end
