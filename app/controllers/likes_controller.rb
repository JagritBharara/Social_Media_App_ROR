class LikesController < ApplicationController
  def create_on_post
  
    @post = Post.find(params.expect([:id]))

    @like = @post.likes.new(user_id: Current.user.id, post_id: @post.id)

    if @like.save
      redirect_to post_path
    else
      redirect_to posts_path
    end
    
  end


  def create_on_comment
    @comment = Comment.find(params.expect([:id]))
    
    @like_comment = @comment.likes.new(user_id: Current.user.id, comment_id: @comment.id)

    if @like_comment.save
      redirect_to posts_path
    else
      redirect_to root_path
    end
  end
end