class CreateBookmarks < ActiveRecord::Migration[8.0]
  def change
    create_table :bookmarks do |t|
      t.timestamps
      t.belongs_to :user
      t.belongs_to :post
    end
  end
end
