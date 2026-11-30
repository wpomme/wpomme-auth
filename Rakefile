# frozen_string_literal: true

require 'bundler/gem_tasks'
require 'minitest/test_task'

require_relative 'lib/wpomme/auth'
require_relative 'test/mock_data'

Minitest::TestTask.create

require 'rubocop/rake_task'

RuboCop::RakeTask.new

task default: %i[test rubocop]

desc 'ソースコードのメトリクスを計測する'
task :metrics do
  sh 'bundle exec rubocop -c .rubocop.metrics.yml -a lib/ test/'
end

desc 'rake rubocop -aを実行する'
task :lint do
  sh 'bundle exec rubocop -a lib/ test/ web/ Rakefile'
end

desc 'rake rubocop -Aを実行する'
task :fix do
  sh 'bundle exec rubocop -A lib/ test/ web/ Rakefile'
end

desc 'Web APIサーバーを起動する'
task :web do
  sh 'cd web/ && dotenv -f "../.env.development" rackup'
end

desc 'Web APIサーバーの起動をE2Eで確認する'
task :health_check do
  sh 'bash e2e/health-check.sh'
end

namespace :e2e do
  desc '/loginにE2Eテストを実行する。このテストはログインに成功する。'
  task :login_success do
    sh 'bash e2e/login-success.sh'
  end

  desc '/loginにE2Eテストを実行する。このテストはログインに失敗する。'
  task :login_failed do
    sh 'bash e2e/login-failed.sh'
  end
end

desc 'テストデータを投入する'
task :seeds do
  db = Wpomme::Database.db
  Wpomme::Database::Setup.new(db).execute(Wpomme::Test::USERS, Wpomme::Test::SESSIONS)
end

desc 'テストDBを再構築する'
task :prepare do
  db = Wpomme::Database.db
  Wpomme::Database::Setup.new(db).prepare
end
