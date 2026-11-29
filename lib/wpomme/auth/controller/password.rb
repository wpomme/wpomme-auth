# frozen_string_literal: true

module Wpomme
  module Controller
    class Password
      def self.to_plain(input_password)
        BCrypt::Password.new(input_password)
      end

      def self.to_hash(input_password)
        BCrypt::Password.create(input_password)
      end
    end
  end
end
