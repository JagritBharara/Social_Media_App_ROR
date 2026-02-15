class RemoveCommentsFromPost < ActiveRecord::Migration[8.0]
  def change
    remove_column :posts, :comments
  end
end
