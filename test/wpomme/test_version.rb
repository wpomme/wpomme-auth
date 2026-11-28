# frozen_string_literal: true

require 'test_helper'

module Wpomme
  class TestVersion < Minitest::Test
    def test_that_wpomme_auth_has_a_version_number
      refute_nil ::Wpomme::Auth::VERSION
    end
  end
end
