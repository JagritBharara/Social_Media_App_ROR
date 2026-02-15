class Comment < ApplicationRecord
  belongs_to :post
  has_many :like_comments

  validates :body, presence: true
end