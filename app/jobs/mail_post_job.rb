class MailPostJob < ApplicationJob
  queue_as :default

  def perform(*args)
    ApplicationMailer.post_mail.deliver_now
    # Do something later
  end
end
