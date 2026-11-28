# frozen_string_literal: true

module Wpomme
  class Authentication
    def initialize(user_account, plain_password)
      @user_account = user_account
      @plain_password = plain_password
    end
  end
end
