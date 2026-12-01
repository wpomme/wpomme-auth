# frozen_string_literal: true

require 'test_helper'

class TestControllerUser < Minitest::Test
  describe('Controller::User') do
    include AuthHooks

    def setup
      super
      @user = Wpomme::Controller::User
    end

    describe('#login') do
      it('メールアカウントとパスワードがデータと同じならユーザーの情報を返す') do
        out, = capture_io do
          actual = @user.new.login('example2@example.com', 'password2')

          expected = 'hanako'

          _(actual[:account_name]).must_equal(expected)
        end

        _(out).must_include('')
      end

      it('パスワードが一致しなければ、falseを返す') do
        out, = capture_io do
          actual = @user.new.login('example@example.com', 'anothor-password')

          _(actual).must_equal(false)
        end

        _(out).must_include(Wpomme::Message::PWS_ARE_NOT_SAME)
      end

      it('メールアカウントの形式が不正なら、falseを返す') do
        out, = capture_io do
          actual = @user.new.login('あ@example.com', 'password')

          _(actual).must_equal(false)
        end

        _(out).must_include(Wpomme::Message::EMAIL_IS_NOT_VALID)
      end

      it('アカウントが見つからなければ、falseを返す') do
        out, = capture_io do
          actual = @user.new.login('not_found@example.com', 'password')

          _(actual).must_equal(false)
        end

        _(out).must_include(Wpomme::Message::ACCOUNT_NOT_FOUND)
      end

      it('パスワードが8文字未満なら、falseを返す') do
        out, = capture_io do
          actual = @user.new.login('example@example.com', 'shortps')

          _(actual).must_equal(false)
        end

        _(out).must_include(Wpomme::Message::PW_IS_TOO_SHORT)
      end

      it('パスワードが8文字以上なら、trueを返す') do
        out, = capture_io do
          actual = @user.new.login('example4@example.com', 'passwd33')

          expected = 'suzuki'

          _(actual[:account_name]).must_equal(expected)
        end

        _(out).must_equal('')
      end

      it('パスワードに日本語が混ざっていれば、falseを返す') do
        out, = capture_io do
          actual = @user.new.login('example@example.com', 'abcdefgあ')

          _(actual).must_equal(false)
        end

        _(out).must_include(Wpomme::Message::PW_IS_ASCII_ONLY)
      end
    end
  end
end
