require "test_helper"

class TasksControllerTest < ActionDispatch::IntegrationTest
  include Devise::Test::IntegrationHelpers
  setup do
    @user = User.create!(email: "try@gmail.com", password: "123456")
    sign_in @user
    @category = Category.create!(category: "Initial Category", user_id: @user.id)
    @task = Task.create!(task: "Initial Task", category_id: @category.id, deadline: Date.tomorrow, status: false)
    @initial_count = Task.count
  end

  test "Should GET index" do
    get user_category_tasks_path(@user, @category)
    assert_response :success
  end
  
  test "Should GET show" do
    get user_category_task_path(@user, @category, @task)
    assert_response 200
  end

  test "Should GET Edit" do
    get edit_user_category_path(@user, @category, @task)
    assert_response 200
  end

  test "Should PATCH Update" do
    patch user_category_task_path(@user, @category, @task), params: { task: {
      task: "Update Task", 
      category_id: @category.id, 
      deadline: Date.tomorrow, 
      status: false}
    }
    @task.reload
    assert_equal "Update Task", @task.task
  end

  test "Should Create Task" do
    post user_category_tasks_path(@user, @category), params:{task: {
      task: "Create Task", 
      category_id: @category.id, 
      deadline: Date.tomorrow, 
      status: false}
    }

    assert_not_equal @initial_count, Task.count
  end

  test "Should Delete a task" do
    task2 = Task.create!(
      task: "Create Task", 
      category_id: @category.id, 
      deadline: Date.tomorrow, 
      status: false)

    task2.destroy
    assert_equal @initial_count, Task.count
  end
end
