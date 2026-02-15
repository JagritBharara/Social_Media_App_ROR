class AddColumnToComments < ActiveRecord::Migration[8.0]
  def change
    add_column :comments, :name, :string 
  end
end
