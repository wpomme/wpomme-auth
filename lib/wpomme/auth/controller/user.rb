# frozen_string_literal: true

module Wpomme
  module Controller
    class User
      include Message

      def initialize(email_address: '', account_name: '', password: '')
        @model = Wpomme::Model::User
        @email_address = email_address
        @account_name = account_name
        @password = password
      end

      def to_h
        { email_address: @email_address, account_name: @account_name, password: @password }
      end

      def register(generated_auth_code, input_auth_code, ip_address, user_agent)
        return false if generated_auth_code != input_auth_code.to_i

        # NOTE: ユーザーが作成できなければ、その例外を捉えること
        create(ip_address: ip_address, user_agent: user_agent)
      end

      def pre_register(auth_code)
        return false if @model.registered?(@email_address)

        # NOTE: メールが送信できなければ、その例外を捉えること
        Wpomme::Controller::Mail.pre_register(@email_address, auth_code)
      end

      def login
        authenticated
      end

      # NOTE: セッションの方を返してしまうことに注意
      def create(ip_address:, user_agent:)
        validate_before?

        user_attrs = { email_address: @email_address, account_name: @account_name }
        user_attrs[:password_digest] = Controller.to_hash(to_h[:password])

        session = Wpomme::Controller::Session.new(ip_address: ip_address, user_agent: user_agent).to_h

        @model.create(user_attrs).add_session(session)
      end

      # NOTE: will deprecated
      def self.create_mock(user:, session:)
        user_attrs = user.slice(:email_address, :account_name)
        user_attrs[:password_digest] = Controller.to_hash(user[:password])

        Wpomme::Model::User.create(user_attrs).add_session(session)
      end

      private

      def authenticated
        return false if validate_before?

        find_user_and_check_password
      end

      def find_user_and_check_password
        found = @model.find_for_login(@email_address)

        return false if cond_decides_auth?(found.nil?, true, Message::ACCOUNT_NOT_FOUND)

        decrypted_password = Controller.to_plain(found[:password_digest])

        return false if cond_decides_auth?(decrypted_password == @password, false, Message::PWS_ARE_NOT_SAME)

        found[:id]
      end

      def cond_decides_auth?(cond, bool, message)
        Controller.cond_decides_auth?(cond, bool, message)
      end

      def validate_before?
        cond_decides_auth?(@password.length < 8, true, PW_IS_TOO_SHORT)
        cond_decides_auth?(@password.ascii_only?, false, Message::PW_IS_ASCII_ONLY)
      end
    end
  end
end
