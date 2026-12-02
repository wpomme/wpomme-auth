# frozen_string_literal: true

module Wpomme
  module Controller
    class Session
      def create(user_id, session)
        p session[:token_digest]
        Wpomme::Model::Session.create(session).add_user(user_id)
      end

      # サーバー側のセッションとクライアント側のセッションが同じ文字列であることを確認する
      # どちらも文字列を引数としてとる
      def self.equal_two_sessions?(server_session, client_session)
        Logger.new($stdout).debug("Server: #{server_session}")
        Logger.new($stdout).debug("Client: #{client_session}")

        !server_session.empty? && !client_session.empty? && (server_session == client_session)
      end
    end
  end
end
