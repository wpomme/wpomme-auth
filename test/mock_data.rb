# frozen_string_literal: true

require_relative 'auth/version'

module Wpomme
  module Mock
    USER = [
      {
        user_id: '1',
        account_name: 'taro',
        email_address: 'example@example.com',
        password: 'HASHED',
        salt: 'SALT',
        created_at: 'DATE',
        updated_at: 'DATE'
      }
    ].freeze
  end
end
