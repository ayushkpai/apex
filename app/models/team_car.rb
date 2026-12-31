class TeamCar < ApplicationRecord
  belongs_to :team
  belongs_to :car

  validates :car_id, uniqueness: { scope: :team_id }
end
