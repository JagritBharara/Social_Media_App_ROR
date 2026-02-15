class Post < ApplicationRecord
  belongs_to :user
  has_many :comments, dependent: :destroy
  has_many :bookmarks, dependent: :destroy
  has_many :bookmarked_post, through: :bookmarks, source: :user
  has_many :likes,dependent: :destroy
  validates :title, presence: true
  validates :description, presence: true
  has_many_attached :images
  def self.import(file)
    CSV.foreach(file.path,headers: true) do |row|
      puts "__________________________________________"
      puts row["title"]
      puts row["description"]
      puts row["user_id"]
      puts "_________________________________________"
      post = Post.new(title: row["title"], description: row["description"], user_id: row["user_id"])
      post.save

    end
  end 

end
