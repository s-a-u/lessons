class CarsController < ApplicationController
  before_action :set_car, only: %i[show edit update destroy]

  def index
    @cars = Car.includes(:train).order(:train_id, :number)
  end

  def show
  end

  def new
    @car = Car.new
  end

  def edit
  end

  def create
    @car = Car.new(car_params)

    if @car.save
      redirect_to @car, notice: "Car was successfully created."
    else
      render :new, status: :unprocessable_content
    end
  end

  def update
    new_type = car_params[:type]
    @car = @car.becomes!(new_type.constantize) if new_type && new_type != @car.type

    if @car.update(car_params)
      redirect_to @car, notice: "Car was successfully updated.", status: :see_other
    else
      render :edit, status: :unprocessable_content
    end
  end

  def destroy
    @car.destroy!
    redirect_to cars_path, notice: "Car was successfully deleted.", status: :see_other
  end

  private

  def set_car
    @car = Car.find(params.expect(:id))
  end

  # Only known car types may be instantiated (they become STI subclasses).
  def car_params
    @car_params ||= params.expect(car: [ :type, :number, :train_id, :upper_seats, :lower_seats, :side_upper_seats, :side_lower_seats, :bucket_seats ]).tap do |attrs|
      attrs.delete(:type) unless Car::TYPES.key?(attrs[:type])
    end
  end
end
