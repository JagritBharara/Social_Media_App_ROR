class CreateLikeComments < ActiveRecord::Migration[8.0]
  def change
    create_table :like_comments do |t|
      t.belongs_to :comment
      t.belongs_to :user
      t.timestamps
    end
  end
end
