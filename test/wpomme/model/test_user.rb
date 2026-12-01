# frozen_string_literal: true

require 'test_helper'

module Wpomme
  class TestUser < Minitest::Test
    describe('Setup') do
      include AuthHooks
    end
  end
end
