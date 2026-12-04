# frozen_string_literal: true

module Wpomme
  module Model
    class Session < Sequel::Model(Wpomme::DB[:sessions])
      plugin :validation_helpers
      many_to_many :users, join_table: :users_sessions

      def validate
        super
        autoincrementing_primary_key
        validates_unique :token_digest
      end

      dataset_module do
        def find_user(session)
          select(:email_address, :account_name)
            .association_join(:users)
            .where(token_digest: session[:token_digest])
            .first
        end
      end
    end
  end
end
