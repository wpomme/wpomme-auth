# frozen_string_literal: true

module Wpomme
  module Controller
    class Authentication
      include Wpomme::Message

      def authenticated?(email_address, input_password)
        return false if validate_before?(input_password, email_address)

        Wpomme::Controller::User.find_user_and_check_password?(input_password, email_address)
      end

      private

      def cond_decides_auth?(cond, bool, message)
        Controller.cond_decides_auth?(cond, bool, message)
      end

      def validate_before?(input_password, email_address)
        cond_decides_auth?(input_password.length < 8, true, PW_IS_TOO_SHORT)
        cond_decides_auth?(input_password.ascii_only?, false, Message::PW_IS_ASCII_ONLY)
        cond_decides_auth?(URI::MailTo::EMAIL_REGEXP.match?(email_address), false, Message::EMAIL_IS_NOT_VALID)
      end
    end
  end
end
