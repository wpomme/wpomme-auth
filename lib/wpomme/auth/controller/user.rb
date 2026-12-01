# frozen_string_literal: true

module Wpomme
  module Controller
    class User
      include Message

      def login(email_address, input_password)
        return false unless authenticated?(email_address, input_password)

        @user_found_by_email
      end

      def create(user)
        DB[:users].insert(
          email_address: user[:email_address],
          account_name: user[:account_name],
          password_digest: password_digest(user[:password])
        )
      end

      private

      def authenticated?(email_address, input_password)
        return false if validate_before?(input_password, email_address)

        find_user_and_check_password?(input_password, email_address)
      end

      def find_user_and_check_password?(input_password, email_address)
        found = find_by_email(email_address)

        return false if cond_decides_auth?(found == false, true, Message::ACCOUNT_NOT_FOUND)

        decrypted_password = Controller.to_plain(found[:password_digest])

        return false if cond_decides_auth?(decrypted_password == input_password, false, Message::PWS_ARE_NOT_SAME)

        @user_found_by_email = found

        true
      end

      def find_by_email(email_address)
        user = DB[:users]
          .where(email_address: email_address)

        return user.first unless user.empty?

        false
      end

      def password_digest(password)
        Controller.to_hash(password)
      end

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
