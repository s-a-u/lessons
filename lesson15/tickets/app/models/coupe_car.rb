class CoupeCar < Car
  validates :upper_seats, :lower_seats, numericality: { greater_than: 0 }
end
