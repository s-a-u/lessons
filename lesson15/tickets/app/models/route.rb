class Route < ApplicationRecord
  has_many :railway_stations_routes, dependent: :destroy
  has_many :railway_stations, -> { order("railway_stations_routes.id") }, through: :railway_stations_routes
  has_many :trains, dependent: :nullify

  before_validation :set_title
  validates :title, presence: true
  validate :stations_count

  private

  def set_title
    return if railway_stations.size < 2

    self.title = "#{railway_stations.first.title} - #{railway_stations.last.title}"
  end

  def stations_count
    errors.add(:base, "Route should contain at least 2 stations") if railway_stations.size < 2
  end
end
