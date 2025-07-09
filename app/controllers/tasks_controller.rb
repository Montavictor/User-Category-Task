class TasksController < ApplicationController
  before_action :authenticate_user!
  before_action :set_category, only: [:index, :show, :new, :create, :edit, :update, :destroy]
  before_action :set_task, only: [:show, :edit, :update, :destroy ]
  before_action :set_user, only: [:new, :edit, :update]
  rescue_from ActiveRecord::RecordNotFound, with: :render_not_found
  rescue_from ActiveRecord::InvalidForeignKey, with: :render_internal_error
  rescue_from ActionController::ParameterMissing, with: :render_internal_error
  
  def index
    @tasks = @category.tasks.all
  end
  
  def all
    # SELECT tasks.* FROM TASKS 
    # INNER JOIN categories ON categories.id = tasks.category_id
    # WHERE categories.user_id = id
    @tasks = Task.joins(:category)
                  .where(categories: { user_id: params[:id] })
  end

  def select_category
    @categories = current_user.categories
  end
  
  def priority_task
    today = Date.today
    @tasks = Task.joins(:category)
                  .where(categories: { user_id: params[:id] })
                  .where(deadline: today, status: false)
  end

  def redirect_to_new_task
    category_id = params[:category_id]
    if current_user.categories.exists?(id: category_id)
      redirect_to new_user_category_task_path(current_user, category_id)
    else
      redirect_to select_task_category_path, alert: "Invalid category selected."
    end
  end

  def show;  end

  def new
    @task = Task.new(category_id: @category.id)
  end

  def create
    @task = @category.tasks.new(task_params)
    if @task.save
      redirect_to all_tasks_user_path(current_user), success: "Task Created."
    else 
      @tasks = @category.tasks
      flash.now[:error] = "Error: Validation Error"
      redirect_to all_tasks_user_path(current_user), success: "Task creation unsuccessful."
    end
  end

  def edit;  end

  def update
    if @task.update(task_params)
      redirect_to all_tasks_user_path(current_user, @category), success: "Task edit successful."
    else  
      flash.now[:error] = "Error: Validation Error"
      @tasks = Task.joins(:category).where(categories: { user_id: params[:id] })
    end
  end
  
  def destroy
    @task.destroy 
    redirect_to all_tasks_user_path(current_user, @category), success: "Comment successful."
  end 
  
  private
  
  def task_params
    params.require(:task).permit(:task, :deadline, :status, :category_id)
  end
  
  def set_category
    @category = current_user.categories.find(params[:category_id])
  end
  
  def set_task
    @task = @category.tasks.find(params[:id])
  end

  def set_user
    @user = current_user
  end

  def render_not_found
    redirect_to not_found_path
  end

  def render_internal_error
    redirect_to internal_server_error_path
  end
end
