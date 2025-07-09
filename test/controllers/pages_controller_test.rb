require "test_helper"

class PagesControllerTest < ActionDispatch::IntegrationTest
  include Devise::Test::IntegrationHelpers

  setup do
    @user = User.create!(email: "try@gmail.com", password: "123456")
    sign_in @user
  end

  test "should get index" do
    get root_url
    assert_response :success
  end
end
