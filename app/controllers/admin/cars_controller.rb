module Admin
  class CarsController < BaseController
    before_action :set_car, only: %i[ edit update destroy ]

    def index
      @cars = Car.alphabetical
    end

    def new
      @car = Car.new
    end

    def create
      @car = Car.new(car_params)

      if @car.save
        redirect_to edit_admin_car_path(@car), notice: "Car saved."
      else
        render :new, status: :unprocessable_entity
      end
    end

    def edit
    end

    def update
      if @car.update(car_params)
        redirect_to edit_admin_car_path(@car), notice: "Car saved."
      else
        render :edit, status: :unprocessable_entity
      end
    end

    def destroy
      @car.destroy!
      redirect_to admin_cars_path, notice: "Car deleted.", status: :see_other
    end

    private
      def set_car
        @car = Car.find_by!(slug: params[:id])
      end

      def car_params
        params.require(:car).permit(
          :name, :image, :image_url, :remove_image, :story, :published,
          generations_attributes: [ :id, :label, :text, :image, :image_url, :remove_image, :position, :_destroy ]
        )
      end
  end
end
