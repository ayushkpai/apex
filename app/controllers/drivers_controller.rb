class DriversController < PublicController
  def index
    @drivers = Driver.published.alphabetical.with_attached_photo
  end

  def show
    @driver = find_visible(Driver, params[:slug])
    @teams = @driver.teams.published.alphabetical.with_attached_image
    @cars = @driver.cars.published.alphabetical.with_attached_image
  end
end
