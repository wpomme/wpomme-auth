# frozen_string_literal: true

module Wpomme
  module Controller
    class Session
      def create(user_id, session_attr)
        token = ENV.fetch('SESSION_SECRET')
        session_attr[:token_digest] = Controller.to_hash(token)

        Wpomme::Model::Session.create(session_attr).add_user(user_id)
      end
    end
  end
end
