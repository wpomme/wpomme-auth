# frozen_string_literal: true

module Wpomme
  module Controller
    class Session
      def initialize(ip_address: '', user_agent: '', token_digest: SecureRandom.hex(32))
        @model = Wpomme::Model::Session
        @token_digest = token_digest
        @ip_address = ip_address
        @user_agent = user_agent
      end

      def create(user_id)
        @model.create(to_h).add_user(user_id)
      end

      def find_user
        @model.find_user(to_h)
      end

      def to_h
        { token_digest: @token_digest, ip_address: @ip_address, user_agent: @user_agent }
      end

      # サーバー側のセッションとクライアント側のセッションが同じ文字列であることを確認する
      # どちらも文字列を引数としてとる
      def self.equal_two_sessions?(server_session, client_session)
        !server_session.empty? && !client_session.empty? && (server_session == client_session)
      end
    end
  end
end
