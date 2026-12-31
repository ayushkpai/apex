class HomeController < PublicController
  def index
    @cars = Car.published.alphabetical
    @circuits = Circuit.published.alphabetical
    @drivers = Driver.published.alphabetical
    @teams = Team.published.alphabetical
  end
end
