# frozen_string_literal: true

module Wpomme
  module Controller
    class User
      def initialize
        @model = Model::User.new(Database.db)
      end

      def login_by_email(email_address, input_password)
        @model.login_by_email(email_address, input_password)
      end

      # 事前条件: usersのemail_addressは一意であること
      # NOTE: SQLで操作するなら、このメソッドはSQL文と置き換わることになる
      # => login_by_emailにする
      def find_by_email(email_adress)
        @model.read_all.find do |user|
          return user if user[:email_address] == email_adress
        end

        false
      end

      def create_all(users)
        users.map do |user|
          @model.create(user)
        end
      end
    end
  end
end
