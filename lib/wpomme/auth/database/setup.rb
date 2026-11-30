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

    def self.db(database_path: Wpomme::DATABASE_PATH)
      @db ||= Wpomme::Database::Prepare.execute(database_path: database_path)
    end

    class Setup
      def initialize(db)
        @db = db
      end

      def execute(users, sessions)
        prepare
        # create_user(mock_data)
        create_test_database(users, sessions)
      end

      # テーブルだけ作成するメソッド
      def prepare
        drop_tables_if_exist
        create_tables
      end

      private

      def create_test_database(users, sessions)
        user_ids = create_user(users)
        create_session(user_ids, sessions)
      end

      # テスト用のみ
      def create_user(users)
        @model = Model::User.new(Database.db)

        users.map do |user|
          @model.create(user)
        end
      end

      # テスト用のみ
      # FIXME: 各ユーザーについて、全員同じセッション情報を持っている状態になってしまう
      def create_session(user_ids, sessions)
        @ctl = Controller::Session.new

        user_ids.map do |user_id|
          sessions.map do |session|
            @ctl.create(user_id, session[:ip_address], session[:user_agent])
          end
        end
      end

      # テーブルを作成する順番と逆に削除する
      def drop_tables_if_exist
        TABLE_NAMES.reverse.each do |table_name|
          @db.drop_table(table_name) if @db.table_exists?(table_name)
        end
      end

      def create_tables
        TABLE_NAMES.map do |table_name|
          @db.create_table table_name, &to_schema(table_name)
        end
      end

      def to_schema(table_symbol)
        TABLE_SCHEMAS[table_symbol]
      end
    end
  end
end
