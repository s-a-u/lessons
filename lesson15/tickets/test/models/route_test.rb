require "test_helper"

class RouteTest < ActiveSupport::TestCase
  test "needs at least two stations and builds its title" do
    route = Route.new(railway_stations: [ railway_stations(:kiev) ])
    assert_not route.valid?
    assert_includes route.errors[:base], "Route should contain at least 2 stations"

    route.railway_stations << railway_stations(:dnepr)
    assert route.save
    assert_equal "Kiev - Dnepr", route.title
  end
end
