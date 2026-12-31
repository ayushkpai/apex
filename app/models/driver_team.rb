class DriverTeam < ApplicationRecord
  belongs_to :driver
  belongs_to :team

  validates :team_id, uniqueness: { scope: :driver_id }
end
