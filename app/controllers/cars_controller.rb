class CarsController < PublicController
  def index
    @cars = Car.published.alphabetical.with_attached_image
  end

  def show
    @car = find_visible(Car, params[:slug])
  end
end
