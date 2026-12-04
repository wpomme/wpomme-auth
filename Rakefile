# frozen_string_literal: true

require 'bundler/gem_tasks'
require 'minitest/test_task'

require_relative 'lib/wpomme/auth'
require_relative 'test/mock_data'

require_relative 'script/reloader/file_change_detector'
require_relative 'script/reloader/reload_printer'
require_relative 'script/reloader/puma_reloader'

Minitest::TestTask.create

require 'rubocop/rake_task'

RuboCop::RakeTask.new

task default: %i[test rubocop]

desc 'ソースコードのメトリクスを計測する'
task :metrics do
  sh 'bundle exec rubocop -c .rubocop.metrics.yml -a lib/ test/'
end

desc 'Linterの結果を確認する'
task :lint do
  sh 'bundle exec rubocop -a lib/ test/ web/ Rakefile'
end

desc 'Linterの結果を元に対象のファイルをフォーマットする'
task :fix do
  sh 'bundle exec rubocop -A lib/ test/ web/ config/ Rakefile'
end

desc '対象のファイル全てにLinterを実行する'
task :fix_all do
  sh 'bundle exec rubocop -A lib/ test/ web/ config/ Rakefile Gemfile'
end

desc 'Web APIサーバーを起動する'
task :start do
  sh 'bundle exec puma -C config/puma.rb web/config.ru'
end

desc 'web APIサーバーを停止する'
task :stop do
  sh "ps ax | grep puma | grep -v grep | awk '{ print $1 }' | xargs -I@ kill -9 @"
end

desc 'Web APIサーバーのホットリロードを行う'
task :reload do
  director = FileChangeDetector.new(['lib/', 'web/', 'test/'])

  ReloadPrinter.new(director)
  PumaReloader.new(director, ['rake stop', 'rake start'])

  director.run
end

desc 'Web APIサーバーの起動をE2Eで確認する'
task :health_check do
  sh 'bash e2e/health-check.sh'
end

desc '/loginにE2Eテストを実行する。このテストはログインに成功する'
task :login_success do
  sh 'bash e2e/login-success.sh'
end

desc '/loginにE2Eテストを実行する。このテストはログインに失敗する'
task :login_failed do
  sh 'bash e2e/login-failed.sh'
end

desc '/meにE2Eテストを実行する'
task :me do
  sh 'bash e2e/me.sh'
end

desc '/pre-registerにE2Eテストを実行する'
task :pre_register do
  sh 'bash e2e/pre-register.sh'
end

desc '/registerにE2Eテストを実行する。AUTH_CODEを入力待ちで受け取る'
task :register do
  print 'AUTH_CODE: '
  auth_code = $stdin.gets.chomp
  sh "bash e2e/register.sh #{auth_code}"
end

desc 'E2Eのregister, pre-registerで使用したメールアカウントをDBから削除する'
task :reset_register do
  puts Wpomme::Model::User.delete_from_email('register.e2e@example.com')
end

desc 'テストデータを投入する'
task :seeds do
  Wpomme::Database::Setup.new.execute(Wpomme::Test::USERS, Wpomme::Test::SESSIONS)
end

desc 'テストDBを再構築する'
task :prepare do
  Wpomme::Database::Setup.new.prepare
end
