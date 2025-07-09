class CategoriesController < ApplicationController
  before_action :authenticate_user!
  before_action :set_category, only: [:show, :edit, :update, :destroy]
  before_action :set_user, only: [:edit, :update, :new, :create]
  rescue_from ActiveRecord::RecordNotFound, with: :render_not_found
  rescue_from ActiveRecord::InvalidForeignKey, with: :render_internal_error
  rescue_from ActionController::ParameterMissing, with: :render_internal_error


  def index
    @categories = current_user.categories
  end

  def show
    @tasks = @category.tasks.all
  end
  
  def edit;  end
  
  def update

    if @category.update(category_params)
      redirect_to user_categories_path(current_user), success: "Category successful."
    else 
      flash.now[:error] = "Error: Validation Error"
      @categories = current_user.categories
      render :index, status: :unprocessable_entity
    end
  end
  
  def new 
    @category = current_user.categories.new
  end
  
  def create
    @category = current_user.categories.new(category_params)
    if @category.save
      redirect_to user_categories_path(current_user), success: "Create Category Successful."
    else
      flash[:error] = "Error: Create Article Failed."
      @categories = current_user.categories
    end
  end

  def destroy
    @category.destroy
    redirect_to user_categories_path(current_user), status: :see_other, warning: "Category deleted."
  end
  private
  
  def category_params
    params.require(:category).permit(:category)
  end
  
  def set_category
    @category = current_user.categories.find(params[:id])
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
