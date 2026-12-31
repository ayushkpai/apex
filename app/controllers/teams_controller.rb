class TeamsController < PublicController
  def index
    @teams = Team.published.alphabetical.with_attached_image
  end

  def show
    @team = find_visible(Team, params[:slug])
    @drivers = @team.drivers.published.alphabetical.with_attached_photo
    @cars = @team.cars.published.alphabetical.with_attached_image
  end
end
