class PlatscartCar < Car
  validates :upper_seats, :lower_seats, :side_upper_seats, :side_lower_seats, numericality: { greater_than: 0 }
end
