# This file is auto-generated from the current state of the database. Instead
# of editing this file, please use the migrations feature of Active Record to
# incrementally modify your database, and then regenerate this schema definition.
#
# This file is the source Rails uses to define your schema when running `bin/rails
# db:schema:load`. When creating a new database, `bin/rails db:schema:load` tends to
# be faster and is potentially less error prone than running all of your
# migrations from scratch. Old migrations may fail to apply correctly if those
# migrations use external dependencies or application code.
#
# It's strongly recommended that you check this file into your version control system.

ActiveRecord::Schema[8.1].define(version: 2026_01_01_000001) do
  create_table "cars", force: :cascade do |t|
    t.string "type", null: false
    t.integer "number"
    t.integer "train_id"
    t.integer "upper_seats", default: 0, null: false
    t.integer "lower_seats", default: 0, null: false
    t.integer "side_upper_seats", default: 0, null: false
    t.integer "side_lower_seats", default: 0, null: false
    t.integer "bucket_seats", default: 0, null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["train_id"], name: "index_cars_on_train_id"
  end

  create_table "railway_stations", force: :cascade do |t|
    t.string "title", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["title"], name: "index_railway_stations_on_title", unique: true
  end

  create_table "railway_stations_routes", force: :cascade do |t|
    t.integer "railway_station_id", null: false
    t.integer "route_id", null: false
    t.index ["railway_station_id"], name: "index_railway_stations_routes_on_railway_station_id"
    t.index ["route_id", "railway_station_id"], name: "idx_on_route_id_railway_station_id_fb57e8c88b", unique: true
    t.index ["route_id"], name: "index_railway_stations_routes_on_route_id"
  end

  create_table "routes", force: :cascade do |t|
    t.string "title", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "tickets", force: :cascade do |t|
    t.integer "train_id", null: false
    t.integer "user_id"
    t.string "user_name"
    t.integer "first_station_id", null: false
    t.integer "latest_station_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["first_station_id"], name: "index_tickets_on_first_station_id"
    t.index ["latest_station_id"], name: "index_tickets_on_latest_station_id"
    t.index ["train_id"], name: "index_tickets_on_train_id"
    t.index ["user_id"], name: "index_tickets_on_user_id"
  end

  create_table "trains", force: :cascade do |t|
    t.string "number", null: false
    t.integer "route_id"
    t.integer "current_station_id"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["current_station_id"], name: "index_trains_on_current_station_id"
    t.index ["number"], name: "index_trains_on_number", unique: true
    t.index ["route_id"], name: "index_trains_on_route_id"
  end

  create_table "users", force: :cascade do |t|
    t.string "name", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  add_foreign_key "cars", "trains"
  add_foreign_key "railway_stations_routes", "railway_stations"
  add_foreign_key "railway_stations_routes", "routes"
  add_foreign_key "tickets", "railway_stations", column: "first_station_id"
  add_foreign_key "tickets", "railway_stations", column: "latest_station_id"
  add_foreign_key "tickets", "trains"
  add_foreign_key "tickets", "users"
  add_foreign_key "trains", "railway_stations", column: "current_station_id"
  add_foreign_key "trains", "routes"
end
