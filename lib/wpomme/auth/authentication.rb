# frozen_string_literal: true

module Wpomme
  class Authentication
    def initialize(users)
      @users = users
    end

    def authenticated?(user_account, plain_password)
      result = search(user_account, plain_password)

      return true unless result == false

      false
    end

    private

    # 取得しているデータベースについて、 メールアカウントとパスワードが一致していれば、該当のユーザーを返す
    # userかfalseを返す
    def search(user_account, plain_password)
      @users.find do |user|
        # NOTE: とりあえず平文パスワードで実装
        return user if user[:email_address] == user_account && user[:password] == plain_password
      end

      false
    end
  end
end
