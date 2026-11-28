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

    def authenticated?(user_account, plain_password)
      @user_account = user_account
      @plain_password = plain_password

      while @transition != :error && @transition != :success
        @transition = TRANSITIONS[@transition]

        return true if @transition == :success

        @transition = send(@transition)
      end

      false if @transition == :error
    end

    private

    # パスワードが形式を満たしているかどうかをチェックする
    # booleanを返す
    def validate_plain_password
      if @plain_password.length < 8
        @error_status = :plain_password_is_too_short
        return :error
      end

      unless @plain_password.ascii_only?
        @error_status = :plain_password_is_not_ascii_only
        return :error
      end

      :validate_email
    end

    def validate_email
      :search
    end

    # 取得しているデータベースについて、 メールアカウントとパスワードが一致していれば、該当のユーザーを返す
    # userかfalseを返す
    def search
      user = Model::User.new(@users).find_by_email(@user_account)

      if user == false
        @error_status = :user_is_not_found_by_email
        return :error
      end

      :equal_password
    end

    def equal_password
      # AdapterによるPasswordオブジェクトの抽象化があると望ましい
      decrypted_password = BCrypt::Password.new(user[:password])

      if decrypted_password == @plain_password
        :success
      else
        @error_status = :password_is_not_equal
        :error
      end
    end
  end
end
