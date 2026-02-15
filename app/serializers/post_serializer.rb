class PostSerializer < ActiveModel::Serializer
  attributes :id , :title
  has_many :comments

  # def show_comment
  #   object.comments
  # end
end
