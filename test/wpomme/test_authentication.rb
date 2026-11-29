# frozen_string_literal: true

require 'test_helper'

module Wpomme
  class TestAuthentication < Minitest::Test
    include AuthHooks

    describe('Authentication') do
      describe('#authenticated?') do
        it('メールアカウントとパスワードがデータと同じならtrueを返す') do
          authen = Wpomme::Authentication.new
          actual = authen.authenticated?('example3@example.com', 'password3')

          assert_equal(:none, authen.error_status)
          assert_equal(true, actual)
        end

        it('アカウントが見つからなければ、falseを返す') do
          authen = Wpomme::Authentication.new
          actual = authen.authenticated?('not-found@not-found.com', 'SHOULD_BE_HASHED3')

          assert_equal(false, actual)
          assert_equal(:user_is_not_found_by_email, authen.error_status)
        end

        it('パスワードが8文字未満なら、falseを返す') do
          authen = Wpomme::Authentication.new
          actual = authen.authenticated?('example@example.com', 'shortps')

          assert_equal(false, actual)
          assert_equal(:plain_password_is_too_short, authen.error_status)
        end

        it('パスワードが8文字以上なら、trueを返す') do
          authen = Wpomme::Authentication.new
          actual = authen.authenticated?('example4@example.com', 'passwd33')

          assert_equal(:none, authen.error_status)
          assert_equal(true, actual)
        end

        it('パスワードに日本語が混ざっていれば、falseを返す') do
          authen = Wpomme::Authentication.new
          actual = authen.authenticated?('example@example.com', 'abcdefgあ')

          assert_equal(false, actual)
          assert_equal(:plain_password_is_not_ascii_only, authen.error_status)
        end
      end
    end
  end
end
