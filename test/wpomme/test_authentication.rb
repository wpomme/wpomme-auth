# frozen_string_literal: true

require 'test_helper'

module Wpomme
  class TestAuthentication < Minitest::Test
    # authenticated?関数
    # メールアカウントとパスワードがデータと同じならOKを返す
    def test_return_true_if_email_and_password_are_equal
      authen = Wpomme::Authentication.new(Test::USERS)
      actual = authen.authenticated?('example3@example.com', 'SHOULD_BE_HASHED3')

      assert_equal(true, actual)
    end

    def test_return_false_if_email_in_not_found
      authen = Wpomme::Authentication.new(Test::USERS)
      actual = authen.authenticated?('not-found@not-found.com', 'SHOULD_BE_HASHED3')

      assert_equal(false, actual)
    end
  end
end
