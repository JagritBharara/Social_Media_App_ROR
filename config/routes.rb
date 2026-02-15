Rails.application.routes.draw do
  mount ActionCable.server => "/cable"
  resources :comments
  # match '/posts/api', to: 'posts#api_fn' , via: [:get , :post]
  resource :session
  resources :passwords, param: :token
  get '/posts/csv_import', to: 'posts#import'
  post '/posts/:id/bookmark/add_bookmark', to: 'bookmarks#add', as: "post_add_bookmark"
  get '/posts/my_bookmarks', to: 'bookmarks#show_all' ,as: "show_bookmarks"
  put '/posts_bookmark/:id', to: 'bookmarks#destroy', as: "post_destroy_bookmark"

  get '/posts/:id/like', to: 'likes#create_on_post', as: "post_like"
  resources :posts
  get '/posts/:id', to: 'posts#update', constraints: {id: /\d+/}


  resource :sign_up




  
  resources :users , only: %i[index show update] do
    get '/show_followers', to: 'relationships#show_followers'
    get '/show_followings', to: 'relationships#show_followings'
  end
  get '/users/:id/follow', to:'relationships#create', as: "follow_user"
  get '/users/:id/unfollow', to:'relationships#destroy', as:"unfollow_user"
  # namespace :api do
  #   resources :posts
  # end

  # namespace :posts do
  #   resources :comments  
  # end
  
  # get 'posts' , to: 'posts#index', as: 'posts_path'
  
  # get 'post' , to: 'posts#show', as: 'post_path'
 
  
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  # Render dynamic PWA files from app/views/pwa/* (remember to link manifest in application.html.erb)
  # get "manifest" => "rails/pwa#manifest", as: :pwa_manifest
  # get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker

  # Defines the root path route ("/")
  # root "posts#index"
  resources :messages, only: [:index, :create]
  get '/chat', to: 'rooms#show'
  # get 'posts', to:"posts#index"
  # get 'posts/:id', to:"posts#show"
  # get 'posts/new', to:"posts#new"
  # get 'posts/:id/edit', to:"posts#edit"
  patch 'posts/:id/add_comment', to:"posts#add_comment" , as: "add_comment_post"
  # post 'posts/', to:"posts#create"
  # put 'posts/:id', to:"posts#update"
  # patch 'posts/:id', to:"posts#update"
  # delete 'posts/:id', to:"posts#destroy"
  #action parameters , ActiveModel::ForbiddenAttributesError (ActiveModel::ForbiddenAttributesError)
end
