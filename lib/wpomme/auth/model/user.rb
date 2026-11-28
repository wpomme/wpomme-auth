# frozen_string_literal: true

require 'bcrypt'

module Wpomme
  module Model
    class User
      def initialize(user)
        @user = user
      end

      def password
        # AdapterによるPasswordオブジェクトの抽象化があると望ましい
        @password ||= BCrypt::Password.new(password_hash)
      end
    end
  end
end
