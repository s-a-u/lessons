class RailwayStationsController < ApplicationController
  before_action :set_railway_station, only: %i[show edit update destroy]

  def index
    @railway_stations = RailwayStation.order(:title)
  end

  def show
  end

  def new
    @railway_station = RailwayStation.new
  end

  def edit
  end

  def create
    @railway_station = RailwayStation.new(railway_station_params)

    if @railway_station.save
      redirect_to @railway_station, notice: "Station was successfully created."
    else
      render :new, status: :unprocessable_content
    end
  end

  def update
    if @railway_station.update(railway_station_params)
      redirect_to @railway_station, notice: "Station was successfully updated.", status: :see_other
    else
      render :edit, status: :unprocessable_content
    end
  end

  def destroy
    @railway_station.destroy!
    redirect_to railway_stations_path, notice: "Station was successfully deleted.", status: :see_other
  end

  private

  def set_railway_station
    @railway_station = RailwayStation.find(params.expect(:id))
  end

  def railway_station_params
    params.expect(railway_station: [ :title ])
  end
end
