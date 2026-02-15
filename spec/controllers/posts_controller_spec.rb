# frozen_string_literal: true
require 'rails_helper'

RSpec.describe PostsController, type: :controller do
  describe "Get#index" do
    

    context "when user is logged in" do
      before do
        post session_path, params: { email: "t@t.com", password: "1234" } 
        get "/posts"
      end
      it 'Getting All Posts' do

        get :index
        expect(response).to be_successful
      end
    end
    context "when user is not logged in" do
      before { get posts_path }

      it "redirects to login" do
        expect(response).to redirect_to(new_user_session_path)
      end
    end
  end
end