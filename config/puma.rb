# frozen_string_literal: true

require 'dotenv'
require 'sequel'

Dotenv.load('.env.development')

before_fork do
  Sequel::DATABASES.each(&:disconnect)
end
