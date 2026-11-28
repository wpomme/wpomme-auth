# frozen_string_literal: true

module Wpomme
  module Controller
    class User
      # NOTE: SQLで操作するなら、usersをデータに入れる必要はないはず
      def initialize(users)
        @users = users
      end

      # 事前条件: usersのemail_addressは一意であること
      # NOTE: SQLで操作するなら、このメソッドはSQL文と置き換わることになる
      def find_by_email(email_adress)
        @users.find do |user|
          return user if user[:email_address] == email_adress
        end

        false
      end
    end
  end
end
