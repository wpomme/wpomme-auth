# frozen_string_literal: true

$LOAD_PATH.unshift File.expand_path('../lib', __dir__)
require 'wpomme/auth'

require 'minitest/autorun'
require_relative 'mock_data'

module AuthHooks
  def setup
    super
    @test_users = Wpomme::Test::USERS
    @db = Wpomme::Database.db
  end
end
