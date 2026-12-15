class Car < ApplicationRecord
  TYPES = {
    "CoupeCar" => "Купе",
    "PlatscartCar" => "Плацкарт",
    "SvCar" => "СВ",
    "BucketSeatsCar" => "Сидячий"
  }.freeze

  SEAT_KINDS = %i[upper_seats lower_seats side_upper_seats side_lower_seats bucket_seats].freeze

  belongs_to :train, optional: true

  validates :type, inclusion: { in: TYPES.keys }
  validates :number, numericality: { only_integer: true, greater_than: 0 }, allow_nil: true
  validates(*SEAT_KINDS, numericality: { only_integer: true, greater_than_or_equal_to: 0 })

  # Subclasses share the "car" routes, params and form names.
  def self.model_name
    Car.equal?(self) ? super : Car.model_name
  end

  def type_name
    TYPES[type]
  end

  def seats_total
    SEAT_KINDS.sum { |kind| public_send(kind).to_i }
  end
end
