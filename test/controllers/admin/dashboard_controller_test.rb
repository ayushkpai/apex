require "test_helper"

class Admin::DashboardControllerTest < ActionDispatch::IntegrationTest
  setup { @admin = users(:admin) }

  test "requires authentication" do
    get admin_root_path
    assert_redirected_to new_admin_session_path
  end

  test "shows content counts" do
    Car.create!(name: "Porsche 911 GT3 R", story: "GT3 racer", image_url: "https://example.com/a.jpg", published: true)
    Circuit.create!(name: "Spa-Francorchamps", story: "Classic.")
    sign_in_as(@admin)

    get admin_root_path

    assert_response :success
    assert_includes response.body, "Cars"
    assert_includes response.body, "1 total · 1 published"
  end
end
