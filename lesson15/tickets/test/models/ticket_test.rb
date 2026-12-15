require "test_helper"

class TicketTest < ActiveSupport::TestCase
  test "passenger name comes from user_name or user" do
    assert_equal "Ivan", tickets(:ivan_west).passenger_name
    assert_equal "Guest", tickets(:guest).passenger_name
  end

  test "needs a passenger and different stations" do
    ticket = Ticket.new(train: trains(:k091), first_station: railway_stations(:kiev), latest_station: railway_stations(:kiev))
    assert_not ticket.valid?
    assert ticket.errors[:base].any?
    assert ticket.errors[:latest_station].any?
  end
end
