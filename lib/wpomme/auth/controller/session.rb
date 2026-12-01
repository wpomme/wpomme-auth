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
    end
  end
end
