# frozen_string_literal: true

require 'test_helper'

class TestControllerUser < Minitest::Test
  describe('Controller::User') do
    include AuthHooks
  end
end
