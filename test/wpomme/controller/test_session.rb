# frozen_string_literal: true

require 'test_helper'

class TestControllerSession < Minitest::Test
  describe('Controller::Session') do
    include AuthHooks

    def setup
      super
      @session = Wpomme::Controller::Session
    end

    describe('#new, to_h') do
      it('newで有効な引数を得たら、to_hで新しいセッション変数を返す') do
        actual = @session.new(ip_address: '192.168.11.3',
          user_agent: 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36')
          .to_h

        _(actual[:token_digest].length).must_equal(64)
      end
    end
  end
end
