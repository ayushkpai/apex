class CircuitsController < PublicController
  def index
    @circuits = Circuit.published.alphabetical.includes(layouts: { map_attachment: :blob })
  end

  def show
    @circuit = find_visible(Circuit, params[:slug])
    @layouts = @circuit.layouts.to_a
  end
end
