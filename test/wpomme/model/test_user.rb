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
        it('メールの形式に問題があれば、検証が通らずDBに登録ができない') do
          invalid_param = 'exampleあ@gmail.com'

          actual = @model.new(
            email_address: invalid_param,
            account_name: 'taro',
            password_digest: 'password10'
          ).valid?

          _(actual).must_equal(false)
        end
      end

      describe('#find_for_login') do
        it('引数で受け取ったメールアドレスがDBにあれば、そのレコードの一部を返す') do
          valid_param = 'example2@example.com'

          actual = @model.find_for_login(valid_param)

          _(actual).must_respond_to(:id)
          _(actual).must_respond_to(:password_digest)
        end

        it('引数で受け取ったメールアドレスがDBになければ、nilを返す') do
          invalid_param = 'does_not_exist@example.com'

          actual = @model.find_for_login(invalid_param)

          _(actual).must_be_nil
        end
      end

      describe('#find_by_email') do
        it('引数で受け取ったメールアドレスがDBにあれば、trueを返す') do
          valid_param = 'example2@example.com'

          actual = @model.registered?(valid_param)

          _(actual).must_equal(true)
        end

        it('引数で受け取ったメールアドレスがDBになければ、falseを返す') do
          invalid_param = 'does_not_exist@example.com'

          actual = @model.registered?(invalid_param)

          _(actual).must_equal(false)
        end
      end
    end
  end
end
