class ApplicationMailer < ActionMailer::Base
  default from: "jagrit.bharara@reddoorz.com"
  layout "mailer"

  def welcome_email(user)
    @user = user
    @post = Post.last
    mail(to: user.email_address, subject: "Learning Action Mailer")
  end

  def post_mail
    # @user = user
    user_followed = Relationship.find_by(follower_id: 6).followed_id

    Post.find_by(user_id: user_followed)
    mail(to: "jagrit.bharara@reddoorz.com", subject: "Active Job")

  end
end
