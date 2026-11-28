# frozen_string_literal: true

require 'test_helper'

module Wpomme
  class TestUser < Minitest::Test
    # authenticated?関数
    # メールアカウントとパスワードがデータと同じならOKを返す
    def test_return_a_user_if_email_and_password_are_equal
      users = Wpomme::Model::User.new(Test::USERS)
      actual = users.get_user_by_email('example3@example.com')

      # とりあえず
      assert_equal(Test::USERS[2], actual)
    end

    def test_return_false_if_email_in_not_found
      users = Wpomme::Model::User.new(Test::USERS)
      actual = users.get_user_by_email('not-found@not-found.com')

      assert_equal(false, actual)
    end
  end
end
