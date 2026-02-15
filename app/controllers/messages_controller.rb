class MessagesController < ApplicationController
  before_action :authenticate_user!

  def index
    @messages = Message.includes(:user).order(:created_at).last(100)
  end

  def create
    puts "message is goin to be creaated"
    @message = Current.user.messages.build(message_params)
    if @message.save
      respond_to do |format|
        format.turbo_stream
        format.html { redirect_back fallback_location: chat_path }
      end
    else
      head :unprocessable_entity
    end
  end

  private

  def message_params
    params.require(:message).permit(:body)
  end
end