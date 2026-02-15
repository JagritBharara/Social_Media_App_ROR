class SessionsController < ApplicationController
  allow_unauthenticated_access only: %i[ new create ]
  
  rate_limit to: 10, within: 3.minutes, only: :create, with: -> { redirect_to new_session_url, alert: "Try again later." }

  def new
  end

  # def create
  #   if user = User.authenticate_by(params.permit(:email_address, :password))
  #     start_new_session_for user
  #     redirect_to after_authentication_url
  #   else
  #     redirect_to new_session_path, alert: "Try another email address or password."
  #   end
  # end

  def create
    user = User.authenticate_by(params.permit(:email_address, :password))
    puts "hello#{user}"
    if user
      start_new_session_for user
      cookies.encrypted[:user_id] = user.id
      session[:user_id] = user.id         # <-- store the id!
      redirect_to after_authentication_url
    else
      redirect_to new_session_path, alert: "Try another email address or password."
    end
  end

  # def destroy
  #   reset_session                          # <-- clear the whole session
  #   redirect_to new_session_path
  # end

  def destroy
    terminate_session
    cookies.delete(:user_id)
    redirect_to new_session_path
  end
end
