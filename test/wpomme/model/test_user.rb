# frozen_string_literal: true

require 'test_helper'

module Wpomme
  class TestUser < Minitest::Test
    describe('Model::User') do
      include AuthHooks

      def setup
        super
        @model = Wpomme::Model::User
      end

      describe('#validate') do
        valid_user = {
          email_address: 'example10@example.com',
          account_name: 'taro',
          password: 'password10'
        }

        it('ユーザーが入力した情報に問題がなければ、DBに登録ができる') do
          actual = @model.new(
            email_address: valid_user[:email_address],
            account_name: valid_user[:account_name],
            password_digest: valid_user[:password]
          ).valid?

          _(actual).must_equal(true)
        end

        it('メールの形式に問題があれば、検証が通らずDBに登録ができない') do
          invalid_param = 'exampleあ@gmail.com'

          actual = @model.new(
            email_address: invalid_param,
            account_name: valid_user[:account_name],
            password_digest: valid_user[:password]
          ).valid?

          _(actual).must_equal(false)
        end

        it('パスワードは８文字以上でなければならない') do
          skip 'TODO'

          _(actual).must_equal(false)
        end
      end
    end
  end
end
