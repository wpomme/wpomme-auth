# frozen_string_literal: true

module Wpomme
  module Test
    USERS = [
      {
        account_name: 'taro',
        email_address: 'example@example.com',
        password: 'password1',
        created_at: 'DATE',
        updated_at: 'DATE'
      },
      {
        account_name: 'hanako',
        email_address: 'example2@example.com',
        password: 'password2',
        created_at: 'DATE',
        updated_at: 'DATE'
      },
      {
        account_name: 'yamada',
        email_address: 'example3@example.com',
        password: 'password3',
        created_at: 'DATE',
        updated_at: 'DATE'
      },
      {
        account_name: 'suzuki',
        email_address: 'example4@example.com',
        password: 'passwd33',
        created_at: 'DATE',
        updated_at: 'DATE'
      }
    ].freeze
    SESSIONS = [
      {
        ip_address: '192:168:11:2',
        user_agent: 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:161.0) Gecko/20100101 Firefox/161.0'
      },
      {
        ip_address: '::1',
        user_agent: 'curl/8.7.1'
      },
      {
        ip_address: '192:168:11:3',
        user_agent: 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:161.0) Gecko/20100101 Firefox/161.0'
      },
      {
        ip_address: '::1',
        user_agent: 'curl/8.7.1'
      }
    ].freeze
  end
end
