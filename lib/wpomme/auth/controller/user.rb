# frozen_string_literal: true

module Wpomme
  module Controller
    class User
      extend Forwardable

      def_delegator :@authentication, :authenticated?

      def initialize
        @model = Model::User.new(Database.db)
        @authentication = Authentication.new
      end

      def find_by_email(email_address)
        @model.find_by_email(email_address)
      end

      # テスト用のみに限定したい
      def create_mock(users)
        users.map do |user|
          @model.create(user)
        end
      end
    end
  end
end
