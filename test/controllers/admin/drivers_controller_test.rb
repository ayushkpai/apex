require "test_helper"

class Admin::DriversControllerTest < ActionDispatch::IntegrationTest
  setup do
    @admin = users(:admin)
  end

  test "requires authentication" do
    get admin_drivers_path
    assert_redirected_to new_admin_session_path
  end

  test "create a published driver with team and car links" do
    team = Team.create!(name: "Ferrari", story: "Scuderia")
    car = Car.create!(name: "Ferrari SF-24", story: "F1 car")
    sign_in_as(@admin)

    post admin_drivers_path, params: { driver: {
      name: "Charles Leclerc",
      nationality: "Monaco",
      story: "Ferrari driver.",
      published: "1",
      team_ids: [ team.id.to_s ],
      car_ids: [ car.id.to_s ]
    } }

    driver = Driver.find_by!(slug: "charles-leclerc")
    assert_redirected_to edit_admin_driver_path(driver)
    assert_equal [ team ], driver.teams.to_a
    assert_equal [ car ], driver.cars.to_a
    assert_equal [ driver ], team.drivers.to_a
  end

  test "update can clear all links" do
    team = Team.create!(name: "Ferrari", story: "Scuderia")
    car = Car.create!(name: "Ferrari SF-24", story: "F1 car")
    driver = Driver.create!(name: "Charles Leclerc", story: "Ferrari driver.", teams: [ team ], cars: [ car ])
    sign_in_as(@admin)

    patch admin_driver_path(driver), params: { driver: { team_ids: [ "" ], car_ids: [ "" ] } }

    assert_redirected_to edit_admin_driver_path(driver)
    assert_empty driver.teams.reload
    assert_empty driver.cars.reload
  end

  test "cannot publish a driver without a story" do
    sign_in_as(@admin)

    post admin_drivers_path, params: { driver: { name: "Max Verstappen", published: "1" } }

    assert_response :unprocessable_entity
    assert_not Driver.exists?
  end

  test "destroy a driver" do
    sign_in_as(@admin)
    driver = Driver.create!(name: "Ayrton Senna", story: "Three-time champion.")

    assert_difference -> { Driver.count }, -1 do
      delete admin_driver_path(driver)
    end

    assert_redirected_to admin_drivers_path
  end
end
