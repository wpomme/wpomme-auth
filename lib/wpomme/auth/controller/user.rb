# frozen_string_literal: true

module Wpomme
  module Controller
    class User
      include Message

      def register(num, user, session)
        return false unless @num == num

        create(user: user, session: session)
      end

      def pre_register(email_address)
        return false unless Wpomme::Model.registered?(email_address)

        @num = SecureRandom.random_number(900_000) + 100_000
        Wpomme::Controller::Mail.pre_register(email_address, @num)
      end

      def login(email_address, input_password)
        authenticated(email_address, input_password)
      end

      def create(user:, session:)
        user_attrs = user.slice(:email_address, :account_name)
        user_attrs[:password_digest] = Controller.to_hash(user[:password])

        Wpomme::Model::User.create(user_attrs).add_session(session)
      end

      private

      def authenticated(email_address, input_password)
        return false if validate_before?(input_password)

        find_user_and_check_password(input_password, email_address)
      end

      def find_user_and_check_password(input_password, email_address)
        found = find_by_email(email_address)

        return false if cond_decides_auth?(found.nil?, true, Message::ACCOUNT_NOT_FOUND)

        decrypted_password = Controller.to_plain(found[:password_digest])

        return false if cond_decides_auth?(decrypted_password == input_password, false, Message::PWS_ARE_NOT_SAME)

        found[:id]
      end

      def find_by_email(email_address)
        Wpomme::Model::User.find_for_login(email_address)
      end

      def cond_decides_auth?(cond, bool, message)
        Controller.cond_decides_auth?(cond, bool, message)
      end

      def validate_before?(input_password)
        cond_decides_auth?(input_password.length < 8, true, PW_IS_TOO_SHORT)
        cond_decides_auth?(input_password.ascii_only?, false, Message::PW_IS_ASCII_ONLY)
      end
    end
  end
end
