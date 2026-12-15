require "test_helper"

class CarTest < ActiveSupport::TestCase
  test "type picks the STI subclass" do
    assert_instance_of PlatscartCar, Car.new(type: "PlatscartCar")
    assert_equal "Плацкарт", cars(:platscart).type_name
  end

  test "base car without a type is invalid" do
    assert_not Car.new.valid?
  end

  test "subclasses require their own seats" do
    assert_not CoupeCar.new(upper_seats: 0, lower_seats: 10).valid?
    assert_not PlatscartCar.new(upper_seats: 1, lower_seats: 1).valid?
    assert SvCar.new(lower_seats: 18).valid?
    assert BucketSeatsCar.new(bucket_seats: 60).valid?
  end

  test "counts seats" do
    assert_equal 54, cars(:platscart).seats_total
    assert_equal 36, trains(:k091).seats_count(:lower_seats)
  end
end
