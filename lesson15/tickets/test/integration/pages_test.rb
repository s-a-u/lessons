require "test_helper"

class PagesTest < ActionDispatch::IntegrationTest
  RECORDS = {
    "routes" => -> { routes(:west) },
    "railway_stations" => -> { railway_stations(:kiev) },
    "trains" => -> { trains(:k091) },
    "cars" => -> { cars(:coupe) },
    "tickets" => -> { tickets(:ivan_west) },
    "users" => -> { users(:ivan) }
  }

  RECORDS.each do |resource, record|
    test "#{resource} pages render" do
      id = instance_exec(&record).id
      [ "/#{resource}", "/#{resource}/new", "/#{resource}/#{id}", "/#{resource}/#{id}/edit" ].each do |path|
        get path
        assert_response :success, path
      end
    end
  end

  test "root shows routes" do
    get root_path
    assert_select "h1", "Routes"
  end

  test "create a route from stations" do
    post routes_path, params: { route: { railway_station_ids: [ railway_stations(:kiev).id, railway_stations(:dnepr).id ] } }
    assert_redirected_to route_path(Route.last)
    assert_equal "Kiev - Dnepr", Route.last.title
  end

  test "route with one station re-renders the form" do
    assert_no_difference("Route.count") do
      post routes_path, params: { route: { railway_station_ids: [ railway_stations(:kiev).id ] } }
    end
    assert_response :unprocessable_content
  end

  test "create a car of a given type" do
    post cars_path, params: { car: { type: "BucketSeatsCar", number: 7, bucket_seats: 60, train_id: trains(:k091).id } }
    car = Car.last
    assert_instance_of BucketSeatsCar, car
    assert_redirected_to car_path(car)
  end

  test "unknown car type is rejected, not instantiated" do
    assert_no_difference("Car.count") do
      post cars_path, params: { car: { type: "User", number: 8 } }
    end
    assert_response :unprocessable_content
  end

  test "change car type" do
    patch car_path(cars(:free_sv)), params: { car: { type: "BucketSeatsCar", bucket_seats: 40 } }
    assert_instance_of BucketSeatsCar, Car.find(cars(:free_sv).id)
  end

  test "attach cars to a train" do
    patch train_path(trains(:k091)), params: { train: { car_ids: [ cars(:free_sv).id ] } }
    assert_equal [ cars(:free_sv).id ], trains(:k091).reload.car_ids
  end

  test "buy a ticket with a passenger name" do
    post tickets_path, params: { ticket: { user_name: "Olga", train_id: trains(:k091).id,
                                           first_station_id: railway_stations(:kiev).id,
                                           latest_station_id: railway_stations(:lviv).id } }
    assert_redirected_to ticket_path(Ticket.last)
    get tickets_path
    assert_includes response.body, "Olga"
  end

  test "delete pages" do
    delete user_path(users(:ivan))
    assert_redirected_to users_path
    delete railway_station_path(railway_stations(:dnepr))
    assert_redirected_to railway_stations_path
  end
end
