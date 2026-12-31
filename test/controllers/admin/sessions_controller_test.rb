require "test_helper"

class Admin::SessionsControllerTest < ActionDispatch::IntegrationTest
  setup { @user = users(:admin) }

  test "login page is at /admin/login" do
    get admin_login_path
    assert_response :success
    assert_select "a[href='/']", text: /Back to home/
  end

  test "create with valid credentials" do
    post admin_login_path, params: { email_address: @user.email_address, password: "password" }

    assert_redirected_to admin_root_url
    assert cookies[:session_id]
  end

  test "create with invalid credentials" do
    post admin_login_path, params: { email_address: @user.email_address, password: "wrong" }

    assert_redirected_to admin_login_path
    assert_nil cookies[:session_id]
  end

  test "logout via DELETE" do
    sign_in_as(@user)

    delete admin_logout_path

    assert_redirected_to admin_login_path
    assert_empty cookies[:session_id]
  end

  test "logout via GET" do
    sign_in_as(@user)

    get admin_logout_path

    assert_redirected_to admin_login_path
    assert_empty cookies[:session_id]
  end

  test "already signed in admin is sent to the dashboard from login" do
    sign_in_as(@user)

    get admin_login_path

    assert_redirected_to admin_root_path
  end
end
