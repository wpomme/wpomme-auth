# frozen_string_literal: true

module Wpomme
  module Controller
    class Authentication
      include Wpomme::Message

      def initialize
        @logger = Logger.new($stdout)
      end

      def authenticated?(email_address, input_password)
        return false if validate_before?(input_password, email_address)

        find_user_and_check_password?(input_password, email_address)
      end

      # NOTE: 後ほど改修すること
      def user_id
        return @user.id if @user != false

        false
      end

      private

      def cond_decides_auth?(cond, bool, message)
        return false unless cond == bool

        @logger.info(message)
        true
      end

      def validate_before?(input_password, email_address)
        cond_decides_auth?(input_password.length < 8, true, PW_IS_TOO_SHORT)
        cond_decides_auth?(input_password.ascii_only?, false, Message::PW_IS_ASCII_ONLY)
        cond_decides_auth?(URI::MailTo::EMAIL_REGEXP.match?(email_address), false, Message::EMAIL_IS_NOT_VALID)
      end

      def find_user_and_check_password?(input_password, email_address)
        found = Controller::User.new.find_by_email(email_address)

        return false if cond_decides_auth?(found == false, true, Message::ACCOUNT_NOT_FOUND)

        decrypted_password = Controller::Password.to_plain(found[:password_digest])

        return false if cond_decides_auth?(decrypted_password == input_password, false, Message::PWS_ARE_NOT_SAME)

        # NOTE: authenticated?メソッドをbooleanではなく、false | user_idを返す設計にする？
        @user = found

        true
      end
    end
  end
end
