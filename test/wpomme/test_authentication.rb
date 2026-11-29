# frozen_string_literal: true

require 'test_helper'

module Wpomme
  class TestAuthentication < Minitest::Test
    include AuthHooks

    describe('Authentication') do
      describe('#authenticated?') do
        it('メールアカウントとパスワードがデータと同じならOKを返す') do
          authen = Wpomme::Authentication.new(Test::USERS)
          actual = authen.authenticated?('example3@example.com', 'passwordwithouthash')

          assert_equal(true, actual)
        end
      end
    end
    # アカウントが見つからなければ、FAILEDを返す
    # ステータスも設定する
    def test_return_false_if_email_in_not_found
      authen = Wpomme::Authentication.new(Test::USERS)
      actual = authen.authenticated?('not-found@not-found.com', 'SHOULD_BE_HASHED3')

      assert_equal(false, actual)
      assert_equal(:user_is_not_found_by_email, authen.error_status)
    end

    # パスワードが要件を満たしていなければ、falseを返す
    # ステータスも設定する
    def test_return_false_if_password_is_too_short
      authen = Wpomme::Authentication.new(Test::USERS)
      actual = authen.authenticated?('not-found@not-found.com', 'zaq1xsw')

      assert_equal(false, actual)
      assert_equal(:plain_password_is_too_short, authen.error_status)
    end

    # パスワードが要件を満たしていなければ、falseを返す
    # UTF-8は不可
    def test_return_false_if_password_is_not_only_ascii1
      authen = Wpomme::Authentication.new(Test::USERS)
      actual = authen.authenticated?('not-found@not-found.com', 'abcdefgあ')

      assert_equal(false, actual)
      assert_equal(:plain_password_is_not_ascii_only, authen.error_status)
    end
  end
end
