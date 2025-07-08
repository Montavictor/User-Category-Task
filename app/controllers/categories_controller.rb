class CategoriesController < ApplicationController
  before_action :authenticate_user!

  def index
    @categories = current_user.categories
  end

  def show
    @category = current_user.categories.find(params[:id])
    @tasks = @category.tasks.all
  end
  
  def edit 
    @user = current_user
    @category = current_user.categories.find(params[:id])
  end
  
  def update
    @user = current_user
    @category = current_user.categories.find(params[:id])
    if @category.update(category_params)
      redirect_to user_categories_path(current_user), success: "Category successful."
    else 
      flash.now[:error] = "Error: Validation Error"
      @categories = current_user.categories
      render :index, status: :unprocessable_entity
    end
  end
  
  def new 
    @user = current_user
    @category = current_user.categories.new
  end
  
  def create
    @user = current_user
    @category = current_user.categories.new(category_params)
    if @category.save
      redirect_to user_categories_path(current_user), success: "Create Category Successful."
    else
      flash[:error] = "Error: Create Article Failed."
    end
  end

  def destroy
    @category = current_user.categories.find(params[:id])
    @category.destroy
    redirect_to user_categories_path(current_user), status: :see_other, warning: "Category deleted."
  end
  private
  
  def category_params
    params.require(:category).permit(:category)
  end
  
end
