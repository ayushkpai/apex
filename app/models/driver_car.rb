class DriverCar < ApplicationRecord
  belongs_to :driver
  belongs_to :car

  validates :car_id, uniqueness: { scope: :driver_id }
end
