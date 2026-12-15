class SvCar < Car
  validates :lower_seats, numericality: { greater_than: 0 }
end
