set :environment, :development
every 1.day do
  rake "blog_app:do_first_task"
  rails "blog_app:do_first_task"
end