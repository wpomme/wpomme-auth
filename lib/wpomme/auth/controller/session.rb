# frozen_string_literal: true

module Wpomme
  module Controller
    class Session
      def initialize
        @model = Wpomme::Model::Session
      end

      def create(user_id, session)
        @model.create(session).add_user(user_id)
      end

      def find_user(session)
        @model.find_user(session)
      end

      # サーバー側のセッションとクライアント側のセッションが同じ文字列であることを確認する
      # どちらも文字列を引数としてとる
      def self.equal_two_sessions?(server_session, client_session)
        !server_session.empty? && !client_session.empty? && (server_session == client_session)
      end
    end
  end
end
