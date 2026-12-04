# frozen_string_literal: true

require 'test_helper'

class TestControllerMail < Minitest::Test
  describe('Controller::Mail') do
    include AuthHooks

    def setup
      super
      @mail = Wpomme::Controller::Mail
      @host = 'localhost'
      @port = 1025
    end

    describe('#pre_register') do
      it('Mail.sendが呼び出されること') do
        called = false

        @mail.stub(:send, ->(*_args) { called = true }) do
          @mail.pre_register('to@example.com', '123456')
        end

        assert called
      end
    end

    describe('#send') do
      it('@mail.sendに適切な引数を与えると、Net::SMTPの#startが呼び出されること') do
        smtp_mock = Minitest::Mock.new
        smtp_mock.expect(:enable_starttls, nil, [OpenSSL::SSL::SSLContext])
        smtp_mock.expect(:start, nil) do |_host, &block|
          block&.call(smtp_mock)
          true
        end
        smtp_mock.expect(:send_message, nil, [String, String, String])

        Net::SMTP.stub(:new, smtp_mock) do
          @mail.send('mail body', 'sender@localhost:1025', 'to@example.com')
        end

        smtp_mock.verify
      end
    end
  end
end
