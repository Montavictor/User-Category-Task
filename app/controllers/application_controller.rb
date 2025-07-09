class ApplicationController < ActionController::Base
  # Only allow modern browsers supporting webp images, web push, badges, import maps, CSS nesting, and CSS :has.
  allow_browser versions: :modern
  rescue_from ActionController::ParameterMissing, with: :render_internal_error

  private

  def render_not_found
    redirect_to not_found_path
  end

  def render_internal_error
    redirect_to internal_server_error_path
  end
end
