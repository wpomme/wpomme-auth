# frozen_string_literal: true

module Wpomme
  module Test
    USERS = [
      {
        account_name: 'taro',
        email_address: 'example@example.com',
        ## password1
        password: '$2a$12$Lu4lgwLuHJfW4hmVTZgc.er4XHFao1e.qqPzAhPyzvQ55xcwPt1Mm',
        created_at: 'DATE',
        updated_at: 'DATE'
      },
      {
        account_name: 'hanako',
        email_address: 'example2@example.com',
        ## password2
        password: '$2a$12$R7I9Hg10dEOUmEEUIFwd4OPAY2G8garm/8/8FtlV08bmTqHftbTcq',
        created_at: 'DATE',
        updated_at: 'DATE'
      },
      {
        account_name: 'yamada',
        email_address: 'example3@example.com',
        ## password3
        password: '$2a$12$9HPNTUMAfEmqs6qBV0i3auhfGusMxCRqF8CsScxz6pXXtWEJIP1E6',
        created_at: 'DATE',
        updated_at: 'DATE'
      }
    ].freeze
  end
end
