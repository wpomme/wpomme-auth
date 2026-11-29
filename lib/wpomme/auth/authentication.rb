# frozen_string_literal: true

module Wpomme
  class Authentication
    TRANSITIONS = {
      initial: :validate_plain_password,
      validate_plain_password: :validate_email,
      validate_email: :login_by_email,
      login_by_email: :validate_hashed_password,
      validate_hashed_password: :success
    }.freeze

    attr_reader :error_status

    def initialize(users)
      @users = users
      @transition = :initial
      @error_status = :none
    end

    def authenticated?(email_address, input_password)
      @email_address = email_address
      @input_password = input_password

      while @transition != :error && @transition != :success
        @transition = TRANSITIONS[@transition]

        return true if @transition == :success

        @transition = send(@transition)
      end

      false if @transition == :error
    end

    private

    # パスワードについて、文字列の長さと文字列がASCIIであることを検証する
    def validate_plain_password
      if @input_password.length < 8
        @error_status = :plain_password_is_too_short
        return :error
      end

      unless @input_password.ascii_only?
        @error_status = :plain_password_is_not_ascii_only
        return :error
      end

      :validate_email
    end

    # メールアドレスがアドレスの形式であるかを検証する
    def validate_email
      :login_by_email
    end

    # データベースから該当のユーザーを探す
    def login_by_email
      # @user = Controller::User.new.find_by_email(@email_address)
      @user = Controller::User.new.login_by_email(@email_address)

      if @user == false
        @error_status = :user_is_not_found_by_email
        return :error
      end
      # if @user == false
      #   @error_status = :user_is_not_found_by_email
      #   return :error
      # end

      :validate_hashed_password
    end

    # 復号化したパスワードと入力されたパスワードが一致しているかどうかを確認する
    def validate_hashed_password
      decrypted_password = Controller::Password.to_plain(@input_password)

      if decrypted_password == @input_password
        :success
      else
        @error_status = :password_is_not_equal
        :error
      end
    end
  end
end
