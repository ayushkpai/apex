require "test_helper"

class Admin::TeamsControllerTest < ActionDispatch::IntegrationTest
  setup do
    @admin = users(:admin)
  end

  test "requires authentication" do
    get admin_teams_path
    assert_redirected_to new_admin_session_path
  end

  test "create a published team with driver and car links" do
    driver = Driver.create!(name: "Charles Leclerc", story: "Ferrari driver.")
    car = Car.create!(name: "Ferrari SF-24", story: "F1 car")
    sign_in_as(@admin)

    post admin_teams_path, params: { team: {
      name: "Ferrari",
      story: "The oldest team in F1.",
      published: "1",
      driver_ids: [ driver.id.to_s ],
      car_ids: [ car.id.to_s ]
    } }

    team = Team.find_by!(slug: "ferrari")
    assert_redirected_to edit_admin_team_path(team)
    assert_equal [ driver ], team.drivers.to_a
    assert_equal [ car ], team.cars.to_a
    assert_equal [ team ], driver.teams.to_a
  end

  test "update can clear all links" do
    driver = Driver.create!(name: "Charles Leclerc", story: "Ferrari driver.")
    car = Car.create!(name: "Ferrari SF-24", story: "F1 car")
    team = Team.create!(name: "Ferrari", story: "Scuderia", drivers: [ driver ], cars: [ car ])
    sign_in_as(@admin)

    patch admin_team_path(team), params: { team: { driver_ids: [ "" ], car_ids: [ "" ] } }

    assert_redirected_to edit_admin_team_path(team)
    assert_empty team.drivers.reload
    assert_empty team.cars.reload
  end

  test "destroy a team" do
    sign_in_as(@admin)
    team = Team.create!(name: "Manthey", story: "GT3 powerhouse.")

    assert_difference -> { Team.count }, -1 do
      delete admin_team_path(team)
    end

    assert_redirected_to admin_teams_path
  end
end
