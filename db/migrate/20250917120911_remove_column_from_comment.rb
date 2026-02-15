class RemoveColumnFromComment < ActiveRecord::Migration[8.0]
  def change
    remove_column :comments, :likes
  end
end
