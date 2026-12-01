# frozen_string_literal: true

module Wpomme
  module Controller
    class User
      extend Forwardable

      def_delegator :@authentication, :authenticated?

      def initialize
        @db = Database.db
        @model = Model::User.new(@db)
        @authentication = Authentication.new
      end

      def user_id(email_address)
        find_by_email(email_address)
      end

      def find_by_email(email_address)
        user = @db[:users]
          .where(email_address: email_address)

        return user.first unless user.empty?

        false
      end

      # テスト用のみに限定したい
      def create_mock(users)
        users.map do |user|
          create(user)
        end
      end

      def create(user)
        @db[:users].insert(
          email_address: user[:email_address],
          account_name: user[:account_name],
          password_digest: Controller.to_hash(user[:password])
        )
      end

      def self.find_user_and_check_password?(input_password, email_address)
        ctrl = new

        found = ctrl.find_by_email(email_address)

        return false if Controller.cond_decides_auth?(found == false, true, Message::ACCOUNT_NOT_FOUND)

        decrypted_password = Controller.to_plain(found[:password_digest])

        return false if Controller.cond_decides_auth?(decrypted_password == input_password, false, Message::PWS_ARE_NOT_SAME)

        # NOTE: authenticated?メソッドをbooleanではなく、false | user_idを返す設計にする？
        @user = found

        true
      end
    end
  end
end
