class CoupeCar < Car
  validates :upper_seats, :lower_seats, presence: true
end
