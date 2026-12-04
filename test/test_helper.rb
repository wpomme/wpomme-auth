# frozen_string_literal: true

$LOAD_PATH.unshift File.expand_path('../lib', __dir__)
require 'wpomme/auth'

require 'minitest/autorun'
require 'minitest/mock'
require_relative 'mock_data'

module AuthHooks
end
