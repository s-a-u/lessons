# Tickets (lesson 15, final version)

Railway tickets app from the course, rebuilt on Rails 8.1 / Ruby 3.4.
It brings together the work from lessons 10, 11, 14 and the `branch_lesson15` branch:

* stations, routes (title built from the first and last station, at least 2 stations);
* trains with a route, current station and cars;
* car types via STI: Купе (`CoupeCar`), Плацкарт (`PlatscartCar`), СВ (`SvCar`), Сидячий (`BucketSeatsCar`),
  each validating its own seats; seat totals per train;
* users and tickets (a ticket has a user or a free-form passenger name).

## Run

```sh
bundle install
bin/rails db:prepare   # creates the database and loads demo data
bin/rails server
```

Open http://localhost:3000.

## Tests

```sh
bin/rails test
```
