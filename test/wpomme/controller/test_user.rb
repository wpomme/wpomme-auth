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
        actual = @user.new.login('example2@example.com', 'password2')

        _(actual).must_be_instance_of(Integer)
      end
    end
  end
end
