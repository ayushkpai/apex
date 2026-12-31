module Admin
  class CircuitsController < BaseController
    before_action :set_circuit, only: %i[ edit update destroy ]

    def index
      @circuits = Circuit.alphabetical
    end

    def new
      @circuit = Circuit.new
    end

    def create
      @circuit = Circuit.new(circuit_params)

      if @circuit.save
        redirect_to edit_admin_circuit_path(@circuit), notice: "Circuit saved."
      else
        render :new, status: :unprocessable_entity
      end
    end

    def edit
    end

    def update
      if @circuit.update(circuit_params)
        redirect_to edit_admin_circuit_path(@circuit), notice: "Circuit saved."
      else
        render :edit, status: :unprocessable_entity
      end
    end

    def destroy
      @circuit.destroy!
      redirect_to admin_circuits_path, notice: "Circuit deleted.", status: :see_other
    end

    private
      def set_circuit
        @circuit = Circuit.find_by!(slug: params[:id])
      end

      def circuit_params
        params.require(:circuit).permit(
          :name, :story, :published,
          layouts_attributes: [ :id, :name, :map, :map_url, :remove_map, :text, :position, :_destroy ]
        )
      end
  end
end
