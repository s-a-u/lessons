class Ticket < ApplicationRecord
  belongs_to :train
  belongs_to :user, optional: true
  belongs_to :first_station, class_name: "RailwayStation"
  belongs_to :latest_station, class_name: "RailwayStation"

  validate :passenger_present
  validate :different_stations

  def passenger_name
    user_name.presence || user&.name
  end

  private

  def passenger_present
    errors.add(:base, "Choose a user or enter a passenger name") if passenger_name.blank?
  end

  def different_stations
    return unless first_station_id && first_station_id == latest_station_id

    errors.add(:latest_station, "must differ from the first station")
  end
end
