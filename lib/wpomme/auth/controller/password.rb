# frozen_string_literal: true

module Wpomme
  module Controller
    class Password
      def self.to_plain(hashed_password)
        BCrypt::Password.new(hashed_password)
      end

      def self.to_hash(input_password)
        BCrypt::Password.create(input_password)
      end
    end
  end
end
