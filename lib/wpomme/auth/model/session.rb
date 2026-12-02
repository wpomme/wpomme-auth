# frozen_string_literal: true

module Wpomme
  module Model
    class Session < Sequel::Model(Wpomme::DB[:sessions])
      plugin :validation_helpers
      many_to_many :users, join_table: :users_sessions

      def validate
        super
        validates_unique :token_digest
      end
    end
  end
end
