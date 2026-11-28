# frozen_string_literal: true

module Wpomme
  module Test
    USERS = [
      {
        user_id: '1',
        account_name: 'taro',
        email_address: 'example@example.com',
        password: 'SHOULD_BE_HASHED1',
        salt: 'SALT',
        created_at: 'DATE',
        updated_at: 'DATE'
      },
      {
        user_id: '2',
        account_name: 'hanako',
        email_address: 'example2@example.com',
        password: 'SHOULD_BE_HASHED2',
        salt: 'SALT2',
        created_at: 'DATE',
        updated_at: 'DATE'
      },
      {
        user_id: '3',
        account_name: 'yamada',
        email_address: 'example3@example.com',
        # 平文パスワード: passwordwithouthash
        password: '$2a$12$MXMFwKmIG0Chulu3rv42Zej7urVVhXgoguJeym3U.XwuucYJcUb7e',
        salt: 'abcd=\n',
        created_at: 'DATE',
        updated_at: 'DATE'
      }
    ].freeze
  end
end
