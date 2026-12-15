class Train < ApplicationRecord
  belongs_to :route, optional: true
  belongs_to :current_station, class_name: "RailwayStation", optional: true
  has_many :cars, -> { order(:number) }, dependent: :nullify
  has_many :tickets, dependent: :destroy

  validates :number, presence: true, uniqueness: true

  def seats_count(kind)
    cars.sum(kind)
  end
end
