# frozen_string_literal: true

require 'net/smtp'

module Wpomme
  module Controller
    class Mail
      def self.send(host: 'localhost', port: 1025)
        mail_str = <<~END_OF_MAIL
          From: 佐藤　博 <aaa@example.com>
          To: 高橋 光 <to@example.net>
          Subject: メール送受信テスト
          Date: Mon, 3 Dec 2026 10:26:43 +0900
          Message-Id: <unique.message.id.string@yourhost.example.com>

          This is a test mail.
          メールの送受信テストです。
        END_OF_MAIL
        # NOTE: 自己署名証明書付きのメールを送信するため
        # 本番機では検証を有効にすること
        context = OpenSSL::SSL::SSLContext.new
        context.verify_mode = OpenSSL::SSL::VERIFY_NONE

        smtp = Net::SMTP.new(host, port)
        smtp.enable_starttls(context)
        smtp.start(host) do |smtp|
          smtp.send_message mail_str, 'sender@example.com', 'to@example.com'
        end
      end
    end
  end
end
