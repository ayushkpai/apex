require "test_helper"

class Admin::CircuitsControllerTest < ActionDispatch::IntegrationTest
  setup do
    @admin = users(:admin)
    @png = Rack::Test::UploadedFile.new(file_fixture("sample.png"), "image/png")
  end

  test "requires authentication" do
    get admin_circuits_path
    assert_redirected_to new_admin_session_path
  end

  test "create a published circuit with two layouts" do
    sign_in_as(@admin)

    assert_difference -> { Circuit.count } => 1, -> { Layout.count } => 2 do
      post admin_circuits_path, params: { circuit: {
        name: "Spa-Francorchamps",
        story: "Ardennes classic.",
        published: "1",
        layouts_attributes: {
          "0" => { name: "Grand Prix Circuit", map: @png, text: "Current layout", position: 0 },
          "1" => { name: "Old 14 km layout", map_url: "https://example.com/old.png", text: "Historic", position: 1 }
        }
      } }
    end

    circuit = Circuit.find_by!(slug: "spa-francorchamps")
    assert_redirected_to edit_admin_circuit_path(circuit)
    assert_equal [ "Grand Prix Circuit", "Old 14 km layout" ], circuit.layouts.map(&:name)
    assert circuit.layouts.first.map.attached?
  end

  test "cannot publish a circuit without a story and layout maps" do
    sign_in_as(@admin)

    post admin_circuits_path, params: { circuit: {
      name: "Monza",
      story: "",
      published: "1",
      layouts_attributes: { "0" => { name: "Grand Prix Circuit", position: 0 } }
    } }

    assert_response :unprocessable_entity
    assert_not Circuit.exists?
  end

  test "update reorders layouts and removes one" do
    sign_in_as(@admin)
    circuit = Circuit.create!(
      name: "Silverstone",
      story: "Home of British motorsport.",
      layouts: [
        Layout.new(name: "2010 layout", position: 0, map_url: "https://example.com/new.png"),
        Layout.new(name: "2009 layout", position: 1, map_url: "https://example.com/old.png")
      ]
    )
    current, old = circuit.layouts.to_a

    patch admin_circuit_path(circuit), params: { circuit: { layouts_attributes: {
      "0" => { id: old.id, name: "2009 layout", position: 0, _destroy: "1" },
      "1" => { id: current.id, name: "Grand Prix Circuit", position: 1 }
    } } }

    assert_redirected_to edit_admin_circuit_path(circuit)
    assert_equal [ "Grand Prix Circuit" ], circuit.layouts.reload.map(&:name)
  end

  test "destroy a circuit" do
    sign_in_as(@admin)
    circuit = Circuit.create!(name: "Suzuka", story: "Figure eight.")

    assert_difference -> { Circuit.count }, -1 do
      delete admin_circuit_path(circuit)
    end

    assert_redirected_to admin_circuits_path
  end
end
