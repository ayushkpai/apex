require "test_helper"

class PublicPagesTest < ActionDispatch::IntegrationTest
  setup do
    @admin = users(:admin)
    @car = Car.create!(
      name: "Porsche 911 GT3 R",
      story: "A GT3 racer.",
      image_url: "https://example.com/car.jpg",
      published: true,
      generations: [
        Generation.new(label: "991.2 (2019–2022)", text: "First generation.", position: 0),
        Generation.new(label: "992 (2023–)", text: "Current generation.", position: 1)
      ]
    )
    @circuit = Circuit.create!(
      name: "Spa-Francorchamps",
      story: "Ardennes classic.",
      published: true,
      layouts: [
        Layout.new(name: "Grand Prix Circuit", map_url: "https://example.com/spa.png", text: "Current layout.", position: 0),
        Layout.new(name: "Old 14 km layout", map_url: "https://example.com/old.png", text: "Historic layout.", position: 1)
      ]
    )
    @driver = Driver.create!(
      name: "Charles Leclerc",
      nationality: "Monaco",
      story: "Ferrari driver.",
      photo_url: "https://example.com/charles.jpg",
      published: true
    )
    @team = Team.create!(
      name: "Ferrari",
      story: "The oldest team in F1.",
      image_url: "https://example.com/ferrari.jpg",
      published: true
    )
  end

  test "home lists published pages grouped by type and hides drafts" do
    Car.create!(name: "Draft Car", story: "Hidden.", published: false)

    get root_path

    assert_response :success
    [ "Cars", "Circuits", "Drivers", "Teams", "Porsche 911 GT3 R", "Spa-Francorchamps", "Charles Leclerc", "Ferrari" ].each do |text|
      assert_includes response.body, text
    end
    assert_not_includes response.body, "Draft Car"
    assert_select "footer a[href='https://ayushpai.com']", text: "Ayush Pai"
    assert_select "section a[href='https://ayushpai.com']"
    assert_select "section img[alt='Ayush Pai logo']"
  end

  test "cars index is alphabetical and hides drafts" do
    Car.create!(name: "Audi R8 LMS", story: "GT3.", image_url: "https://example.com/audi.jpg", published: true)
    Car.create!(name: "Draft Car", story: "Hidden.", published: false)

    get cars_path

    assert_response :success
    assert_operator response.body.index("Audi R8 LMS"), :<, response.body.index("Porsche 911 GT3 R")
    assert_not_includes response.body, "Draft Car"
  end

  test "car page shows story and generations but never driver or team links" do
    @driver.update!(cars: [ @car ], teams: [ @team ])
    @team.update!(cars: [ @car ])

    get car_path(@car)

    assert_response :success
    assert_includes response.body, "A GT3 racer."
    assert_includes response.body, "991.2 (2019–2022)"
    assert_includes response.body, "992 (2023–)"
    assert_not_includes response.body, "Charles Leclerc"
    assert_not_includes response.body, "Ferrari"
    assert_not_includes response.body, "Charles Leclerc"
  end

  test "draft car is hidden from visitors but previewable by the admin" do
    draft = Car.create!(name: "Secret Prototype", story: "Not ready.", published: false)

    get car_path(draft)
    assert_response :not_found

    sign_in_as(@admin)
    get car_path(draft)
    assert_response :success
    assert_includes response.body, "Draft preview"
    assert_includes response.body, "Secret Prototype"
  end

  test "circuit page shows every layout with its map" do
    get circuit_path(@circuit)

    assert_response :success
    assert_includes response.body, "Ardennes classic."
    assert_includes response.body, "Grand Prix Circuit"
    assert_includes response.body, "Old 14 km layout"
    assert_includes response.body, "https://example.com/spa.png"
    assert_includes response.body, "https://example.com/old.png"
  end

  test "driver page shows linked published teams and cars" do
    @driver.update!(teams: [ @team ], cars: [ @car ])
    draft_team = Team.create!(name: "Secret Team", story: "Hidden.", published: false)
    @driver.teams << draft_team

    get driver_path(@driver)

    assert_response :success
    assert_includes response.body, "Monaco"
    assert_includes response.body, "Ferrari driver."
    assert_includes response.body, "Ferrari"
    assert_includes response.body, "Porsche 911 GT3 R"
    assert_not_includes response.body, "Secret Team"
  end

  test "team page shows linked published drivers and cars" do
    @team.update!(drivers: [ @driver ], cars: [ @car ])
    draft_driver = Driver.create!(name: "Secret Driver", story: "Hidden.", published: false)
    @team.drivers << draft_driver

    get team_path(@team)

    assert_response :success
    assert_includes response.body, "The oldest team in F1."
    assert_includes response.body, "Charles Leclerc"
    assert_includes response.body, "Porsche 911 GT3 R"
    assert_not_includes response.body, "Secret Driver"
  end

  test "search finds published pages by name across all types and hides drafts" do
    Car.create!(name: "Porsche 911 GT3 R Evo", story: "Draft.", published: false)

    get search_path, params: { q: "P" }

    assert_response :success
    assert_includes response.body, "Porsche 911 GT3 R"
    assert_not_includes response.body, "Porsche 911 GT3 R Evo"

    get search_path, params: { q: "ferrari" }
    assert_response :success
    assert_includes response.body, "Ferrari"
    assert_not_includes response.body, "Porsche 911 GT3 R"

    get search_path, params: { q: "zzz-nothing" }
    assert_response :success
    assert_includes response.body, "No pages match"
  end
end
