# # app/channels/application_cable/connection.rb
# module ApplicationCable
#   class Connection < ActionCable::Connection::Base
#     identified_by :current_user
#     rescue_from StandardError, with: :report_error

#     def connect
#       self.current_user = find_verified_user
#     end

#     private

#     def find_verified_user
#       # Use the same signed session cookie that Rails uses for authentication
#       user_id = request.session[:user_id]

#       if user_id && (verified_user = User.find_by(id: user_id))
#         verified_user
#       else
#         reject_unauthorized_connection
#       end
#     end
#     def report_error(e)
#       SomeExternalBugtrackingService.notify(e)
#     end
#   end
# end


module ApplicationCable
  class Connection < ActionCable::Connection::Base
    identified_by :current_user

    def connect
      self.current_user = find_verified_user
    end

    private

    def find_verified_user
      # Prefer a signed/encrypted cookie set at login (safer than session here)
      if (user_id = cookies.encrypted[:user_id])
        User.find_by(id: user_id) || reject_unauthorized_connection
      else
        reject_unauthorized_connection
      end
    end
  end
end
