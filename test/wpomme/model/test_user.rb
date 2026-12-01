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
    end
  end
end
