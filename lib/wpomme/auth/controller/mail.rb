# frozen_string_literal: true

require 'net/smtp'
require 'date'
require 'securerandom'

module Wpomme
  module Controller
    class Mail
      attr_reader :smtp

      PRE_REGISTER_MAIL = <<~END_OF_PRE_REGISTER
        From: アカウント管理者 <from_str>
        To: アカウント仮登録ユーザー <to_str>
        Subject: アカウント仮登録のお知らせ
        Date: date_str
        Message-Id: <message_id_str>

        アカウントを登録するには次の数字６桁をフォームに記入してください。
        num_str
      END_OF_PRE_REGISTER

      def self.pre_register(to_address, num_str)
        now = Time.now.strftime('%a, %-d %b %Y %H:%M:%S %z')
        domain = "#{@host}:#{@port}"
        from_address = "sender@#{domain}"
        message_id = "#{SecureRandom.hex(8)}@#{domain}"

        mail_str = PRE_REGISTER_MAIL
          .sub('from_str', from_address)
          .sub('to_str', to_address)
          .sub('date_str', now)
          .sub('message_id_str', message_id)
          .sub('num_str', num_str)

        # Kernel#sendが呼び出されてしまうことを防ぐためseld.classを付ける
        send(mail_str, from_address, to_address)
      end

      def self.send(mail_str, from_address, to_address)
        new.smtp.start(@host) do |smtp|
          smtp.send_message(mail_str, from_address, to_address)
        end
      end

      def initialize(host: 'localhost', port: 1025)
        @host = host
        @port = port

        # NOTE: 自己署名証明書付きのメールを送信するため
        # 本番機では検証を有効にすること
        context = OpenSSL::SSL::SSLContext.new
        context.verify_mode = OpenSSL::SSL::VERIFY_NONE

        smtp = Net::SMTP.new(@host, @port)
        smtp.enable_starttls(context)

        @smtp = smtp
      end
    end
  end
end
