module Admin
  class DriversController < BaseController
    before_action :set_driver, only: %i[ edit update destroy ]

    def index
      @drivers = Driver.alphabetical
    end

    def new
      @driver = Driver.new
    end

    def create
      @driver = Driver.new(driver_params)

      if @driver.save
        redirect_to edit_admin_driver_path(@driver), notice: "Driver saved."
      else
        render :new, status: :unprocessable_entity
      end
    end

    def edit
    end

    def update
      if @driver.update(driver_params)
        redirect_to edit_admin_driver_path(@driver), notice: "Driver saved."
      else
        render :edit, status: :unprocessable_entity
      end
    end

    def destroy
      @driver.destroy!
      redirect_to admin_drivers_path, notice: "Driver deleted.", status: :see_other
    end

    private
      def set_driver
        @driver = Driver.find_by!(slug: params[:id])
      end

      def driver_params
        params.require(:driver).permit(
          :name, :nationality, :photo, :photo_url, :remove_photo, :story, :published,
          team_ids: [], car_ids: []
        )
      end
  end
end
