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

      def create(user)
        @db[:users].insert(
          user_id: user[:user_id],
          email_address: user[:email_address],
          account_name: user[:account_name],
          password: password_hash(user)
        )
      end

      def password(user)
        # AdapterによるPasswordオブジェクトの抽象化があると望ましい
        @password ||= BCrypt::Password.new(user[:password])
      end

      def password_hash(user)
        @password_hash ||= BCrypt::Password.create(user[:password] + user[:salt])
      end
    end
  end
end
