# frozen_string_literal: true

require 'test_helper'

module Wpomme
  class TestUser < Minitest::Test
    describe('Setup') do
      include AuthHooks

      def setup
        super
        @model = Model::User.new(Database.db)
      end

      describe('#find_by_email') do
        it('ユーザーが存在する場合、ユーザーのデータが取得できること') do
          email_address = 'example3@example.com'

          result = @model.find_by_email(email_address)

          actual = result[:account_name]

          expected = 'yamada'

          _(actual).must_equal(expected)
        end

        it('ユーザーが存在しない場合、が取得できること') do
          email_address = 'does_not_exist@example.com'

          actual = @model.find_by_email(email_address)

          expected = false

          _(actual).must_equal(expected)
        end
      end
    end
  end
end
