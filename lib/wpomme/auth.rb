# frozen_string_literal: true

require 'bcrypt'
require 'sequel'
require 'logger'
require 'uri'
require 'forwardable'

require_relative 'auth/version'
require_relative 'auth/message'
require_relative 'auth/model/user'
require_relative 'auth/controller/password'
require_relative 'auth/controller/authentication'
require_relative 'auth/controller/user'
require_relative 'auth/database/setup'
require_relative 'auth/database/prepare'

module Wpomme
  DATABASE_PATH = File.expand_path('../../db/auth_db', __dir__)

  module Auth
    class Error < StandardError; end
    # Your code goes here...
  end
end
