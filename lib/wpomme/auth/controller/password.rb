# frozen_string_literal: true

module Wpomme
  module Controller
    class Password
      def self.to_plain(hashed_password)
        Controller.to_plain(hashed_password)
      end

      def self.to_hash(input_password)
        Controller.to_hash(input_password)
      end
    end
  end
end
