class BookmarksController < ApplicationController
  def add
    @bookmark = Bookmark.new(post_id: params[:id], user_id: Current.user.id)
    if @bookmark.save
      redirect_to posts_path  
    else
      render json: {error: "Not Get Saved"}
    end
  end

  def destroy
    # Bookmark.destroy_by(post_id: params[:id], user_id: Current.user.id)
    set_post
    Current.user.bookmarked_by.destroy(@post)
    redirect_to post_path
  end

  def show_all
    @bookmarked_posts = Current.user.bookmarked_by
    # @bookmarked_posts.each do |el|
    #   puts el.post_id
    # end
    # render json: {body: "YES"}
  end

  private
  def set_post
      @post = Post.find(params.expect(:id))
  end
end