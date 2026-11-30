# frozen_string_literal: true

module Wpomme
  module Database
    TABLE_NAMES = %i[users].freeze
    CONTROLLER_NAMES = %w[User].freeze
    TABLE_SCHEMAS = {
      users: proc do
        primary_key :id
        String :email_address, null: false, unique: true
        String :account_name, null: false, size: 128
        String :password_digest, null: false, size: 128
      end
      # sessions: proc do
      #   primary_key :id
      #   foreign_key :user_id, :users, null: false
      #   String :token, null: false
      #   String :ip_address, null: false, size: 64
      #   String :user_agent, null: false
      # end
    }.freeze

    def self.db(database_path: Wpomme::DATABASE_PATH)
      @db ||= Wpomme::Database::Prepare.execute(database_path: database_path)
    end

    class Setup
      def initialize(db)
        @db = db
      end

      def execute(mock_data)
        prepare
        create_user(mock_data)
      end

      # テーブルだけ作成するメソッド
      def prepare
        drop_tables_if_exist
        create_tables
      end

      private

      # テスト用のみ
      def create_user(users)
        @model = Model::User.new(Database.db)

        users.map do |user|
          @model.create(user)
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
