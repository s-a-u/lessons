class RailwayStation < ApplicationRecord
  has_many :railway_stations_routes, dependent: :destroy
  has_many :routes, through: :railway_stations_routes
  has_many :trains, foreign_key: :current_station_id, dependent: :nullify, inverse_of: :current_station

  validates :title, presence: true, uniqueness: true
end
