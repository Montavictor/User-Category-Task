require "test_helper"

class UserTest < ActiveSupport::TestCase
  test "Should be valid with valid attributes" do
    user = User.new(email: "try@gmail.com", password: "123456")
    assert user.save
  end

  test "Should be invalid without email" do
    user = User.new(password: "123456")
    assert_not user.save
  end

  test "Should be invalid without password" do
    user = User.new(email: "tryt@gmail.com")
    assert_not user.save
  end
end
