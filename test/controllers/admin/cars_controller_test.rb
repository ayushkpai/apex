require "test_helper"

class Admin::CarsControllerTest < ActionDispatch::IntegrationTest
  setup do
    @admin = users(:admin)
    @png = Rack::Test::UploadedFile.new(file_fixture("sample.png"), "image/png")
  end

  test "requires authentication" do
    get admin_cars_path
    assert_redirected_to new_admin_session_path
  end

  test "index lists cars" do
    Car.create!(name: "Porsche 911 GT3 R", story: "GT3 racer")
    sign_in_as(@admin)

    get admin_cars_path

    assert_response :success
    assert_includes response.body, "Porsche 911 GT3 R"
  end

  test "create a car with a generation and uploaded image" do
    sign_in_as(@admin)

    assert_difference -> { Car.count } => 1, -> { Generation.count } => 1 do
      post admin_cars_path, params: { car: {
        name: "Porsche 911 GT3 R",
        story: "A GT3 car.",
        image: @png,
        generations_attributes: { "0" => { label: "992", text: "Current car", position: 0 } }
      } }
    end

    car = Car.find_by!(slug: "porsche-911-gt3-r")
    assert_redirected_to edit_admin_car_path(car)
    assert car.image.attached?
    assert_equal "A GT3 car.", car.story
    assert_equal [ "992" ], car.generations.map(&:label)
  end

  test "cannot publish a car without a story and an image" do
    sign_in_as(@admin)

    post admin_cars_path, params: { car: { name: "McLaren MP4/4", published: "1" } }

    assert_response :unprocessable_entity
    assert_not Car.exists?
  end

  test "update reorders generations and removes one" do
    sign_in_as(@admin)
    car = Car.create!(
      name: "Porsche 911 GT3 R",
      story: "GT3",
      image_url: "https://example.com/a.jpg",
      generations: [
        Generation.new(label: "991.2", position: 0, text: "old"),
        Generation.new(label: "992", position: 1, text: "new")
      ]
    )
    older, newer = car.generations.to_a

    patch admin_car_path(car), params: { car: { generations_attributes: {
      "0" => { id: newer.id, label: "992 (2023–)", text: "newer", position: 0 },
      "1" => { id: older.id, label: "991.2", text: "old", position: 1, _destroy: "1" }
    } } }

    assert_redirected_to edit_admin_car_path(car)
    assert_equal [ "992 (2023–)" ], car.generations.reload.map(&:label)
  end

  test "destroy a car" do
    sign_in_as(@admin)
    car = Car.create!(name: "Ferrari SF-24", story: "F1 car")

    assert_difference -> { Car.count }, -1 do
      delete admin_car_path(car)
    end

    assert_redirected_to admin_cars_path
  end
end
