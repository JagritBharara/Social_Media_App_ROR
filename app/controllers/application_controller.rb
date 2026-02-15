class ApplicationController < ActionController::Base
  helper_method :current_user
  include Authentication
  protect_from_forgery with: :null_session, if: -> { request.format.json? }
  # Only allow modern browsers supporting webp images, web push, badges, import maps, CSS nesting, and CSS :has.
  allow_browser versions: :modern

   private

  def authenticate_user!
    unless Current!=nil
      redirect_to sign_up_path, alert: "Please sign in first."
    end
  end
  def current_user
    @current_user ||= User.find_by(id: session[:user_id]) if session[:user_id]
  end

  # def require_login
  #   redirect_to login_path, alert: "Please log in first" unless current_user
  # end
end
