require "csv"
class User < ApplicationRecord
  has_secure_password
  has_many :sessions, dependent: :destroy
  has_many :post , dependent: :destroy
  has_many :bookmarks, dependent: :destroy
  has_many :bookmarked_by, through: :bookmarks, source: :post
  has_many :likes, dependent: :destroy
  has_many :like_comments, dependent: :destroy
  validates :email_address , uniqueness: true
  normalizes :email_address, with: ->(e) { e.strip.downcase }
  validates :first_name, :last_name ,presence:true
  after_save :send_mail
  has_many :messages

  def self.to_csv
    attributes = %w{id email_address first_name last_name}
    CSV.generate(headers: true) do  |csv|
      csv << attributes

      all.find_each do |user|
        csv << attributes.map {|attr| user.send(attr)}
      end
    end

  end


  def send_mail
    ApplicationMailer.welcome_email(self).deliver_now
  end
  def full_name
    "#{first_name} #{last_name}"
  end
end
