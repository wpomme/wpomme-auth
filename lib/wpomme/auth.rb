# frozen_string_literal: true

require 'bcrypt'
require 'sequel'
require 'logger'
require 'uri'
require 'forwardable'
require 'dotenv'

require_relative 'auth/version'
require_relative 'auth/message'
require_relative 'auth/model/user'
require_relative 'auth/model/session'
require_relative 'auth/controller/controller'
require_relative 'auth/controller/password'
require_relative 'auth/controller/authentication'
require_relative 'auth/controller/user'
require_relative 'auth/controller/session'
require_relative 'auth/database/setup'

module Wpomme
  DATABASE_PATH = File.expand_path('../../db/auth_db', __dir__)
  DB = Sequel.sqlite(Wpomme::DATABASE_PATH)
  Dotenv.load('.env.development')

  module Auth
    class Error < StandardError; end
    # Your code goes here...
  end
end
