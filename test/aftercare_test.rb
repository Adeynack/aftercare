# frozen_string_literal: true

require "test_helper"

class AftercareTest < Minitest::Test
  def test_that_it_has_a_version_number
    refute_nil ::Aftercare::VERSION
  end
end
