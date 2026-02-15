class RelationshipsController < ApplicationController


  def create
    @r = Relationship.new(follower_id: Current.user.id, followed_id: params.expect([:id]))
    respond_to do |format|
      if @r.save
        
        MailPostJob.perform_later
        redirect_to posts_path
        format.json {render json:{success: "Created Successfully"}}
      end
    end
  end

  def destroy
    rel = Relationship.find_by(follower_id: Current.user.id)
    if rel.destroy
      redirect_to posts_path
    else
      render json: {error: "ERROR IN DELETING RELATIONSHIP"}
    end
  end

  def show_followers

    relations_array = Relationship.where(followed_id: Current.user.id).includes(:follower)
    @followers_array = relations_array.map(&:follower)
    # relations_array = Rails.cache.fetch("followers_of_n#{Current.user.id}") do
    #   Relationship.where(followed_id: Current.user.id).to_a
    # end
    # relations_array = []
    # byebug
    # if Rails.cache.fetch("followers_of_#{Current.user.id}") == nil
    #   relations_array=Rails.cache.fetch("followers_of_#{Current.user.id}") {followed_id}
    # else
    #   relations_array=Rails.cache.fetch("followers_of_#{Current.user.id}")
    # end

    # relations_array = Rails.cache.fetch("followers_of_#{Current.user.id}") {followed_id}
    # relations_array = Relationship.where(followed_id: Current.user.id).paginate(page: params[:page_num],per_page: 20)
    # @followers_array = []
    # relations_array.each do |relation|
    #   u = User.find(relation.follower_id)
    #   @followers_array << u
    # end
    
    # render json: {followers: @followers_array}
  end

  def show_followings
    # relations_array = Rails.cache.fetch("followings_of_n#{Current.user.id}") do
    #   Relationship.where(follower_id: Current.user.id).to_a
    # end
    relations_array = Relationship.where(follower_id: Current.user.id).includes(:followed)
    @following_array = relations_array.map(&:followed)
    # relations_array = Relationship.where(follower_id: Current.user.id).paginate(page: params[:page_num],per_page: 20)
    # @following_array = []
    # relations_array.each do |relation|
    #   u = User.find(relation.followed_id)
    #   @following_array << u
    # end
    # render json: {followings: @following_array}
  end
  
  private
 
  def set_user
    @user = User.find(params.expect([:id]))
  end
end