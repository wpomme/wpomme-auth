# frozen_string_literal: true

module Wpomme
  DATABASE_PATH = File.expand_path('../../../db/auth_db', __dir__)
  DB = Sequel.sqlite(DATABASE_PATH)
end
