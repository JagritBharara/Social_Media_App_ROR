namespace :blog_app do
  desc "My first task"
  task :do_first_task => :environment do
    f = File.open(File.expand_path('t.txt', __dir__), 'w')
    f.syswrite(Time.now)
    f.close
    Rails.logger.info "DSFLDSKFJSDL"
    puts "HELLO FROM TASK"
  end

  task :greet, [:name] => :environment do |t,args|
    puts "FDJFLSAJLDAS"
  end
end