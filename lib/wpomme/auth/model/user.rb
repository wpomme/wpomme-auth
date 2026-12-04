# frozen_string_literal: true

module Wpomme
  module Model
    class User < Sequel::Model(Wpomme::DB[:users])
      plugin :validation_helpers
      many_to_many :sessions, join_table: :users_sessions

      def validate
        super
        errors.add(:email_address, Message::EMAIL_IS_NOT_VALID) unless URI::MailTo::EMAIL_REGEXP.match?(email_address)

        autoincrementing_primary_key
        validates_unique :email_address
        validates_max_length 60, :password_digest
      end

      dataset_module do
        def find_for_login(email_address)
          select(:id, :password_digest)
            .where(email_address: email_address)
            .first
        end

        def registered?(email_address)
          select(:id)
            .where(email_address: email_address)
            .any?
        end
      end
    end
  end
end
