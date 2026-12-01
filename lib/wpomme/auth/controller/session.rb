# frozen_string_literal: true

module Wpomme
  module Controller
    class Session
      def create(user_id, ip_address, user_agent)
        token = ENV.fetch('SESSION_SECRET')
        _create(token, user_id, ip_address: ip_address, user_agent: user_agent)
      end

      private

      def _create(token, user_id, ip_address: '', user_agent: '')
        session_id = DB[:sessions].insert(
          token_digest: Controller.to_hash(token),
          ip_address: ip_address,
          user_agent: user_agent
        )
        DB[:users_sessions].insert(
          user_id: user_id,
          session_id: session_id
        )
      end
    end
  end
end
