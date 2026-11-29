# frozen_string_literal: true

module Wpomme
  class Authentication
    attr_reader :error_status

    def initialize
      @error_status = :none
    end

    def authenticated?(email_address, input_password)
      validate_plain_password?(input_password)

      return false unless validate_plain_password?(input_password)

      validate_email?(email_address)

      user_or_false = find_by_email(email_address)

      return false if user_or_false == false

      validate_hashed_password?(user_or_false[:password], input_password)
    end

    private

    # パスワードについて、文字列の長さと文字列がASCIIであることを検証する
    def validate_plain_password?(input_password)
      if input_password.length < 8
        @error_status = :plain_password_is_too_short
        return false
      end

      unless input_password.ascii_only?
        @error_status = :plain_password_is_not_ascii_only
        return false
      end

      true
    end

    # メールアドレスがアドレスの形式であるかを検証する
    def validate_email?(_email_address)
      true
    end

    # データベースから該当のユーザーを探す
    def find_by_email(email_address)
      # @user = Controller::User.new.find_by_email(email_address)
      user = Controller::User.new.find_by_email(email_address)

      if user == false
        @error_status = :user_is_not_found_by_email
        return false
      end

      user
    end

    # 復号化したパスワードと入力されたパスワードが一致しているかどうかを確認する
    def validate_hashed_password?(hashed_password, input_password)
      decrypted_password = Controller::Password.to_plain(hashed_password)

      if decrypted_password == input_password
        true
      else
        @error_status = :password_is_not_equal
        false
      end
    end
  end
end
