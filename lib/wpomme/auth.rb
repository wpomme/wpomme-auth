# frozen_string_literal: true

require_relative 'auth/version'
require_relative 'auth/authentication'
require_relative 'auth/model/user'

module Wpomme
  module Auth
    class Error < StandardError; end
    # Your code goes here...
  end
end
