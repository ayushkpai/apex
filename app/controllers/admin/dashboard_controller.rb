module Admin
  class DashboardController < BaseController
    def index
      @sections = [
        { label: "Cars", accent: :cars, path: admin_cars_path, new_path: new_admin_car_path, total: Car.count, published: Car.published.count },
        { label: "Circuits", accent: :circuits, path: admin_circuits_path, new_path: new_admin_circuit_path, total: Circuit.count, published: Circuit.published.count },
        { label: "Drivers", accent: :drivers, path: admin_drivers_path, new_path: new_admin_driver_path, total: Driver.count, published: Driver.published.count },
        { label: "Teams", accent: :teams, path: admin_teams_path, new_path: new_admin_team_path, total: Team.count, published: Team.published.count }
      ]
    end
  end
end
