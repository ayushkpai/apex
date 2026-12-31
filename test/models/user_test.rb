require "test_helper"

class UserTest < ActiveSupport::TestCase
  test "downcases and strips email_address" do
    user = User.new(email_address: " DOWNCASED@EXAMPLE.COM ")
    assert_equal("downcased@example.com", user.email_address)
  end

  test "only one admin account is allowed" do
    second = User.new(email_address: "second@apex.test", password: "password")

    assert_not second.valid?
    assert_includes second.errors.full_messages, "Apex allows only one Admin account"
  end
end
