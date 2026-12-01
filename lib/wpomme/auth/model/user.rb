# frozen_string_literal: true

module Wpomme
  module Model
    class User < Sequel::Model(Wpomme::DB[:users])
      def new(*)
        super(*, password_digest: Controller.to_hash(password))
      end

      def validate
        super
        errors.add(:email_address, Message::EMAIL_IS_NOT_VALID) unless URI::MailTo::EMAIL_REGEXP.match?(email_address)
      end
    end
  end
end
