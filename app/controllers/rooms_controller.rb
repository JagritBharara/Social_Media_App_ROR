class RoomsController < ApplicationController
  before_action :authenticate_user!
  def show
    @messages = Message.includes(:user).order(:created_at).last(100)
  end
end