# frozen_string_literal: true

module Wpomme
  module Model
    class User
      def initialize(db)
        @db = db
      end

      def find_by_email(email_address)
        user = @db[:users]
          .where(email_address: email_address)

        return user.first unless user.empty?

        false
      end

      def create(user)
        @db[:users].insert(
          email_address: user[:email_address],
          account_name: user[:account_name],
          password: to_hash(user[:password])
        )
      end

      def create_mock(user)
        @db[:users].insert(
          email_address: user[:email_address],
          account_name: user[:account_name],
          password: user[:password]
        )
      end

      private

      def to_hash(input_password)
        Controller::Password.to_hash(input_password)
      end
    end
  end
end
