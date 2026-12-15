class RoutesController < ApplicationController
  before_action :set_route, only: %i[show edit update destroy]

  def index
    @routes = Route.order(:title)
  end

  def show
  end

  def new
    @route = Route.new
  end

  def edit
  end

  def create
    @route = Route.new(route_params)

    if @route.save
      redirect_to @route, notice: "Route was successfully created."
    else
      render :new, status: :unprocessable_content
    end
  end

  def update
    if @route.update(route_params)
      redirect_to @route, notice: "Route was successfully updated.", status: :see_other
    else
      render :edit, status: :unprocessable_content
    end
  end

  def destroy
    @route.destroy!
    redirect_to routes_path, notice: "Route was successfully deleted.", status: :see_other
  end

  private

  def set_route
    @route = Route.find(params.expect(:id))
  end

  def route_params
    params.expect(route: [ railway_station_ids: [] ])
  end
end
