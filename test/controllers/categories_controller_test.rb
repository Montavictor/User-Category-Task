require "test_helper"

class CategoriesControllerTest < ActionDispatch::IntegrationTest
  include Devise::Test::IntegrationHelpers
  setup do
    @user = User.create!(email: "try@gmail.com", password: "123456")
    sign_in @user
    @category = Category.create!(category: "Initial Category", user_id: @user.id)
    @initial_count = Category.count
  end

  test "Should GET index" do
    get user_categories_path(@user)
    assert_response :success
  end
  
  test "Should GET show" do
    get user_category_path(@user, @category)
    assert_response 200
  end

  test "Should GET Edit" do
    get edit_user_category_path(@user, @category)
    assert_response 200
  end

  test "Should PATCH Update" do
    patch user_category_path(@user,@category), params: { category: {category: "Update Category Name"}
    }
    @category.reload
    assert_equal "Update Category Name", @category.category
  end

  test "Should Create category" do
    post user_categories_path(@user), params:{category:{category: "New Category"}}

    assert_equal @initial_count +1, Category.count
  end

  test "Should Delete a category" do
    category2 = Category.create!(category: "Delete Category", user_id: @user.id)

    delete user_category_path(@user, category2)
    assert_equal @initial_count, Category.count 
  end
end
