# frozen_string_literal: true

$LOAD_PATH.unshift File.expand_path('../lib', __dir__)
require 'wpomme/auth'

require 'minitest/autorun'
require_relative 'mock_data'

module AuthHooks
  def setup
    super
    @db = Wpomme::Database.db
  end
end
