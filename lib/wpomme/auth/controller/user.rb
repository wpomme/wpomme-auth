# frozen_string_literal: true

module Wpomme
  module Controller
    class User
      def initialize
        @model = Model::User.new(Database.db)
      end

      def login_by_email(email_address)
        @model.find_by_email(email_address)
      end

      # テスト用のみに限定したい
      def create_all(users)
        users.map do |user|
          @model.create(user)
        end
      end
    end
  end
end
