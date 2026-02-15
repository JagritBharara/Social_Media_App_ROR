class ChangeCommentsToBelongToPost < ActiveRecord::Migration[8.0]
  def change
    # Remove polymorphic reference
    remove_reference :comments, :commentable, polymorphic: true, index: true

    # Add regular post reference
    add_reference :comments, :post, foreign_key: true
  end

end
