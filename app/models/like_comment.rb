class LikeComment < ApplicationRecord
  belongs_to :comment
  belongs_to :user
  validates :user_id, uniqueness: { scope: :comment_id, message: "has already liked this post" }
end
