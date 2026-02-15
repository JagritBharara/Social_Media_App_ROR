
class RoomChannel < ApplicationCable::Channel
  def subscribed
    # turbo_stream_from "chat_room" uses this topic; keep stream_from name consistent
    stream_from "chat_room"
    puts "Subscribe fn is run for the room channel by jagrit bhai f"
  end

  def unsubscribed; end

  # called from client to create a message
  def speak(data)
    # current_user is set by Connection
    Message.create!(user: current_user, body: data['message'])
    # after_create_commit in Message will broadcast via Turbo Streams
    puts "message is created through the speack fn in roomchannel."
  end
end