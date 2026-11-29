# frozen_string_literal: true

module Wpomme
  module Model
    class User
      def initialize(db)
        @db = db
      end

      def read_all
        @db[:users]
      end

      def login_by_email(email_address, input_password)
        @db[:users]
          .where(email_address: email_address, password: input_password)
      end

      def create(user)
        @db[:users].insert(
          user_id: user[:user_id],
          email_address: user[:email_address],
          account_name: user[:account_name],
          password: to_hash(user)
        )
      end

      def to_hash(user)
        @to_hash = Controller::Password.create(user[:password])
      end
    end
  end
end
