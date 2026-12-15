class BucketSeatsCar < Car
  validates :bucket_seats, numericality: { greater_than: 0 }
end
