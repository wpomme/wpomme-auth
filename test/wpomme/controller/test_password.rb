# frozen_string_literal: true

require 'test_helper'

class TestControllerPassword < Minitest::Test
  describe('Controller::Password') do
    include AuthHooks

    def setup
      super
      @ps = Wpomme::Controller::Password.new
    end

    describe('#to_hash') do
      it('入力したパスワードがハッシュ化されること') do
        input_password = 'password'
        actual = @ps.to_hash(input_password)

        _(actual).must_respond_to(:version)
      end
    end

    describe('#to_plain') do
      it('ハッシュ化されたパスワードを入力して、入力されたパスワードと比較するとtrueが返ってくる') do
        hashed_password = '$2a$12$gU/c5Ewghkz1lSdMMsbzYejNsCxMfg0WTK45FV6L3wDrFCRxI1JWO'
        actual = @ps.to_plain(hashed_password)

        expected = 'password'

        # _(actual).must_equal(expected)にはならない
        _(actual == expected).must_equal(true)
      end
    end
  end
end
