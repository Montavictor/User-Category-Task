class TasksController < ApplicationController
  before_action :authenticate_user!

  def index
    @category = current_user.categories.find(params[:category_id])
    @tasks = @category.tasks.all
  end
  
  def all
    # SELECT tasks.* FROM TASKS 
    # INNER JOIN categories ON categories.id = tasks.category_id
    # WHERE categories.user_id = id
    @tasks = Task.joins(:category).where(categories: { user_id: params[:id] })
  end

  def select_category
    @categories = current_user.categories
  end
  
  def redirect_to_new_task
    category_id = params[:category_id]
    if current_user.categories.exists?(id: category_id)
      redirect_to new_user_category_task_path(current_user, category_id)
    else
      redirect_to select_task_category_path, alert: "Invalid category selected."
  end
end

  def show
    @category = current_user.categories.find(params[:category_id])
    @task = @category.tasks.find(params[:id])
  end

  def new
    @user = current_user
    @category = current_user.categories.find(params[:category_id])
    @task = Task.new(category_id: @category.id)
  end

  def create
    @category = current_user.categories.find(params[:category_id])
    @task = @category.tasks.new(task_params)
    if @task.save
      redirect_to all_tasks_user_path(current_user, @category), success: "Comment successful."
    else 
      flash.now[:error] = "Error: Validation Error"
      render :index, status: :unprocessable_entity
    end
  end

  def edit
    @user = current_user
    @category = current_user.categories.find(params[:category_id])
    @task = @category.tasks.find(params[:id])
  end

  def update
    @user = current_user
    @category = current_user.categories.find(params[:category_id])
    @task = @category.tasks.find(params[:id])
    if @task.update(task_params)
      redirect_to all_tasks_user_path(current_user, @category), success: "Task edit successful."
    else  
      flash.now[:error] = "Error: Validation Error"
      @tasks = Task.joins(:category).where(categories: { user_id: params[:id] })
      render :index, status: :unprocessable_entity
    end
  end
  
  def destroy
    @category = current_user.categories.find(params[:category_id])
    @task = @category.tasks.find(params[:id])
    @task.destroy 
    redirect_to all_tasks_user_path(current_user, @category), success: "Comment successful."
  end 

  private

  def task_params
    params.require(:task).permit(:task, :deadline, :status, :category_id)
  end
end
