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
      it('メールアカウントとパスワードがデータと同じなら任意のユーザーIDを返す') do
        actual = @user.new(email_address: 'example2@example.com', password: 'password2').login

        _(actual).must_be_instance_of(Integer)
      end
    end

    describe('#create') do
      it('email_addressなどが有効なら、新しいアカウントを作成する') do
        email_address = 'example_new@example.com'

        Wpomme::Model::User.delete_from_email(email_address)

        user = @user.new(email_address: email_address, account_name: 'new_user', password: 'new_password')
        actual = user.create(ip_address: '192.168.11.3', user_agent: 'curl/8.7.1')

        # UserではなくSessionを返してしまう
        _(actual[:id]).must_be_instance_of(Integer)
      end
    end

    describe('#pre_register') do
      it('email_addressが登録されていなければ、Mail#pre_registerが呼び出されること') do
        email_address = 'new@example.com'
        auth_code = 123_456

        Wpomme::Model::User.delete_from_email(email_address)

        user = @user.new(email_address: email_address)

        called = false

        Wpomme::Controller::Mail.stub(:pre_register, ->(*) { called = true }) do
          user.pre_register(auth_code)
        end

        _(called).must_equal(true)
      end
    end
  end
end
