class UsersController < ApplicationController
  before_action :authenticate_user!
  before_action :set_user
  

  def index
    # @user = User.all

    # respond_to do |format|
    #   format.html
    #   format.csv {send_data @user.to_csv, filename: "users-#{Date.today}.csv"}
    # end
  end

  def show  
    # @user 

    respond_to do |format|
      format.html {@user}
      format.json {render json:{user: @user}}
    end
    # csv upload and download
    # active storage
    # direct , download , upload image
    
  end


  def update
    if check_user_access
      @user.update(params_user)
      render json: {Success: "Changed Successfully"}
    else
      render json: {Error: "You are not autherise to update this profile"}
    end
  end

  private

  def check_user_access
    @user.id == Current.user.id
  end
  
  def params_user
    params.expect(user: [:first_name , :last_name])
  end

  def set_user
    @user = User.find(params.expect([:id]))
  end
end