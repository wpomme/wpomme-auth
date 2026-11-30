# frozen_string_literal: true

module Wpomme
  module Model
    class Session
      def initialize(db)
        @db = db
      end

      def create(token, user_id, ip_address: '', user_agent: '')
        session_id = @db[:sessions].insert(
          token_digest: to_hash(token),
          ip_address: ip_address,
          user_agent: user_agent
        )
        @db[:users_sessions].insert(
          user_id: user_id,
          session_id: session_id
        )
      end

      private

      def to_hash(token)
        Controller::Session.to_hash(token)
      end
    end
  end
end
