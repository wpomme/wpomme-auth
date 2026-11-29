# frozen_string_literal: true

module Wpomme
  module Database
    module Prepare
      class << self
        def execute(database_path: Wpomme::DATABASE_PATH)
          db = Sequel.sqlite(database_path)

          if block_given?
            yield db
            db.disconnect
          else
            db
          end
        end
      end
    end
  end
end
