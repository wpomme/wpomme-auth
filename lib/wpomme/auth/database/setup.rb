# frozen_string_literal: true

module Wpomme
  module Database
    TABLE_NAMES = %i[users sessions users_sessions].freeze
    TABLE_SCHEMAS = {
      users: proc do
        primary_key :id
        String :email_address, null: false, unique: true
        String :account_name, null: false, size: 128
        String :password_digest, null: false, size: 128
      end,
      sessions: proc do
        primary_key :id
        String :token_digest, null: false
        String :ip_address, null: false, size: 64
        String :user_agent, null: false
      end,
      users_sessions: proc do
        primary_key :id
        foreign_key :user_id, :users, null: false
        foreign_key :session_id, :sessions, null: false
      end
    }.freeze

    class Setup
      def execute(users, sessions)
        prepare
        create_test_database(users, sessions)
      end

      # テーブルだけ作成するメソッド
      def prepare
        drop_tables_if_exist
        create_tables
      end

      private

      def create_test_database(users, sessions)
        create_user_session(users, sessions)
      end

      # テスト用
      def create_user_session(users, sessions)
        users.map.with_index do |user, index|
          Wpomme::Controller::User.create_mock(user: user, session: sessions[index])
        end
      end

      # テーブルを作成する順番と逆に削除する
      def drop_tables_if_exist
        TABLE_NAMES.reverse.each do |table_name|
          DB.drop_table(table_name) if DB.table_exists?(table_name)
        end
      end

      def create_tables
        TABLE_NAMES.map do |table_name|
          DB.create_table table_name, &to_schema(table_name)
        end
      end

      def to_schema(table_symbol)
        TABLE_SCHEMAS[table_symbol]
      end
    end
  end
end
