# frozen_string_literal: true

require 'test_helper'

module Wpomme
  class TestAuthentication < Minitest::Test
    include AuthHooks
    include Message

    describe('Controller::Authentication') do
      describe('#authenticated?') do
        def setup
          super
          # loggerがsetup内で動作しないように、テストケースの方でオブジェクトを生成する
          @auth = Wpomme::Controller::User
        end

        it('メールアカウントとパスワードがデータと同じならtrueを返す') do
          out, = capture_io do
            actual = @auth.new.authenticated?('example2@example.com', 'password2')

            _(actual).must_equal(true)
          end

          _(out).must_include('')
        end

        it('メールアカウントとパスワードがデータと同じならtrueを返す') do
          out, = capture_io do
            actual = @auth.new.authenticated?('example3@example.com', 'password3')

            _(actual).must_equal(true)
          end

          _(out).must_include('')
        end

        it('パスワードが一致しなければ、falseを返す') do
          out, = capture_io do
            actual = @auth.new.authenticated?('example@example.com', 'anothor-password')

            _(actual).must_equal(false)
          end

          _(out).must_include(Message::PWS_ARE_NOT_SAME)
        end

        it('メールアカウントの形式が不正なら、falseを返す') do
          out, = capture_io do
            actual = @auth.new.authenticated?('あ@example.com', 'password')

            _(actual).must_equal(false)
          end

          _(out).must_include(Message::EMAIL_IS_NOT_VALID)
        end

        it('アカウントが見つからなければ、falseを返す') do
          out, = capture_io do
            actual = @auth.new.authenticated?('not_found@example.com', 'password')

            _(actual).must_equal(false)
          end

          _(out).must_include(Message::ACCOUNT_NOT_FOUND)
        end

        it('パスワードが8文字未満なら、falseを返す') do
          out, = capture_io do
            actual = @auth.new.authenticated?('example@example.com', 'shortps')

            _(actual).must_equal(false)
          end

          _(out).must_include(Message::PW_IS_TOO_SHORT)
        end

        it('パスワードが8文字以上なら、trueを返す') do
          out, = capture_io do
            actual = @auth.new.authenticated?('example4@example.com', 'passwd33')

            _(actual).must_equal(true)
          end

          _(out).must_equal('')
        end

        it('パスワードに日本語が混ざっていれば、falseを返す') do
          out, = capture_io do
            actual = @auth.new.authenticated?('example@example.com', 'abcdefgあ')

            _(actual).must_equal(false)
          end

          _(out).must_include(Message::PW_IS_ASCII_ONLY)
        end
      end
    end
  end
end
