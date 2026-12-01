# frozen_string_literal: true

module Wpomme
  module Controller
    class Password
      def to_plain(hashed_password)
        Controller.to_plain(hashed_password)
      end

      def to_hash(input_password)
        Controller.to_hash(input_password)
      end
    end
  end
end
