# frozen_string_literal: true

module Wpomme
  module Controller
    class Session
      def initialize
        @model = Model::Session.new(Database.db)
      end

      def create(user_id, ip_address, user_agent)
        token = ENV.fetch('SESSION_SECRET')
        @model.create(token, user_id, ip_address: ip_address, user_agent: user_agent)
      end

      # NOTE: Password#to_plainと同じロジック
      # どこかで共通化するべき
      def self.to_plain(hashed_password)
        BCrypt::Password.new(hashed_password)
      end

      def self.to_hash(input_password)
        BCrypt::Password.create(input_password)
      end
    end
  end
end
