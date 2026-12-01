# frozen_string_literal: true

require 'test_helper'

class TestSetup < Minitest::Test
  describe('Setup') do
    include AuthHooks

    it('テーブルが作成されること') do
      actual = Wpomme::Database::TABLE_NAMES.all? do |table_name|
        Wpomme::DB.table_exists?(table_name)
      end
      _(actual).must_equal(true)
    end
  end
end
