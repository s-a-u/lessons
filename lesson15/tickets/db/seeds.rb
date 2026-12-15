# Demo data: bin/rails db:seed (safe to run several times).
stations = %w[Kiev Lviv Dnepr Kharkov Odessa].map do |title|
  RailwayStation.find_or_create_by!(title: title)
end
kiev, lviv, dnepr, kharkov, odessa = stations

def route_through(*stations)
  Route.joins(:railway_stations).where(railway_stations: { id: stations.first.id }).find { |r| r.railway_stations.to_a == stations } ||
    Route.create!(railway_stations: stations)
end

west  = route_through(kiev, lviv)
east  = route_through(kiev, dnepr, kharkov)
south = route_through(kiev, odessa)

trains = {
  "091K" => [ west, kiev ],
  "072D" => [ east, dnepr ],
  "105O" => [ south, kiev ]
}.map do |number, (route, station)|
  Train.find_or_create_by!(number: number) { |t| t.route = route; t.current_station = station }
end

if Car.none?
  CoupeCar.create!(train: trains[0], number: 1, upper_seats: 18, lower_seats: 18)
  PlatscartCar.create!(train: trains[0], number: 2, upper_seats: 18, lower_seats: 18, side_upper_seats: 9, side_lower_seats: 9)
  SvCar.create!(train: trains[1], number: 1, lower_seats: 18)
  BucketSeatsCar.create!(train: trains[2], number: 1, bucket_seats: 60)
end

ivan = User.find_or_create_by!(name: "Ivan Petrenko")
olga = User.find_or_create_by!(name: "Olga Shevchenko")

if Ticket.none?
  Ticket.create!(train: trains[0], user: ivan, first_station: kiev, latest_station: lviv)
  Ticket.create!(train: trains[1], user: olga, first_station: kiev, latest_station: kharkov)
  Ticket.create!(train: trains[2], user_name: "Guest passenger", first_station: kiev, latest_station: odessa)
end
