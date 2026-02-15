class PostsController < ApplicationController
  before_action :set_post, only: %i[ show edit update destroy ]

  # GET /posts or /posts.json
  def index
    # @posts = Post.all
    @posts = []
    Relationship.where(follower_id: Current.user.id).each do |relation|
      Post.where(user_id: relation.followed_id).each do |post|
        @posts << post
      end
    end
    # @posts = Post.paginate(page: 1, per_page: 4)
    # render json: @posts
    
    # render json: {
    #   data: @posts
    # }
  end

  # GET /posts/1 or /posts/1.json
  def show
  end

  # GET /posts/new
  def new
    @post = Post.new
  end

  # GET /posts/1/edit
  def edit
  end

  # POST /posts or /posts.json
  def create
    # @post = Post.new(post_params)
    #  @post = current_user.post.build(post_params)
    # puts '____________________'
    # puts params
    # puts "_____________________"
    # puts post_params
    @post = current_user.post.build(post_params)
    #  puts "________________________________________"
    # puts Current.user.full_name
    # puts "_________________________________________"
    respond_to do |format|
      if @post.save
        format.html { redirect_to @post, notice: "Post was successfully created." }
        format.json { render :show, status: :created, location: @post }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @post.errors, status: :unprocessable_entity }
      end
    end
  end
  def api_fn      
    render json: { body: :success , status: :ok}
  end

  # PATCH/PUT /posts/1 or /posts/1.json
  def update
    # current_user
    
    if current_user[:id]!=@post[:user_id]
      redirect_to posts_path
      return
    end
    respond_to do |format|
      if @post.update(post_params)
        format.html { redirect_to @post, notice: "Post was successfully updated.", status: :see_other }
        format.json { render :show, status: :ok, location: @post }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @post.errors, status: :unprocessable_entity }
      end
    end
  end

  def add_comment
    # byebug
    if params[:body] == "" || params[:body] == nil
      render json: {error: "Comment is empty" , status: :not_found}
      return
    end
    if current_user == nil
      render json: {error: "You are not Unauthorized", status: :unauthorized}   
    end
    # puts "________________________________________"
    # puts current_user.full_name
    # puts "_________________________________________"
    
    @post = set_post
    # puts "________________________________________"
    # puts @post.comments
    # puts "_________________________________________"

    
    a = @post.comments.new(body: "#{params[:body]}", name: "#{current_user.full_name}")
    # if @posts.save
    #   redirect_to posts_path
    # else
    #   redirect_to @post
    # end
    # redirect_to post_path
    if a.save
    respond_to do |format|
      format.js  {render 'posts/show'}
      format.html { redirect_to @post, notice: "Post created!" }
      
    end
    else
      respond_to do |format|
        format.html { render :new, status: :unprocessable_entity }
        format.js   # looks for create.js.erb (to handle errors via JS)
      end
    end
    # @post = set_post
    # @post[:comments] << params[:body]
    # if @post.save
    #   redirect_to posts_path
    # else
    #   redirect_to @post
    # end
    

  end

  # DELETE /posts/1 or /posts/1.json
  def destroy
    @post.destroy!

    respond_to do |format|
      format.html { redirect_to posts_path, notice: "Post was successfully destroyed.", status: :see_other }
      format.json { head :no_content }
    end
  end
  def import
    file = params[:file]
    
    if file.nil?
      render json: {error: "file is empty"}
    end

    Post.import(file)
    render json: {success: "Yes added successfully"}
  end
  private
    # Use callbacks to share common setup or constraints between actions.
    def set_post
      @post = Post.find(params.expect(:id))
    end

    # Only allow a list of trusted parameters through.
    def post_params
      params.expect(post: [ :title, :description,images: []])
      # params.require(:post).
      # params.require(:post)
    end
end
