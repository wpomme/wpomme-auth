# frozen_string_literal: true

module Wpomme
  class Authentication
    TRANSITIONS = {
      initial: :validate_plain_password,
      validate_plain_password: :validate_email,
      validate_email: :search,
      search: :equal_password,
      equal_password: :success
    }.freeze

    attr_reader :error_status

    def initialize(users)
      @users = users
      @transition = :initial
      @error_status = :none
    end

    def authenticated?(user_account, input_password)
      @user_account = user_account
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
      :search
    end

    # データベースから該当のユーザーを探す
    def search
      @user = Controller::User.new.find_by_email(@user_account)

      if @user == false
        @error_status = :user_is_not_found_by_email
        return :error
      end

      :equal_password
    end

    # 復号化したパスワードと入力されたパスワードが一致しているかどうかを確認する
    def equal_password
      decrypted_password = Model::User.new(Database.db).password(@user)

      if decrypted_password == @input_password
        :success
      else
        @error_status = :password_is_not_equal
        :error
      end
    end
  end
end
