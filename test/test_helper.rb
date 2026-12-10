# frozen_string_literal: true

$LOAD_PATH.unshift File.expand_path("../lib", __dir__)
require "aftercare"

require "minitest/autorun"
require "stringio"

module Aftercare
  module TestHelpers
    # Yields fake stdout/stderr streams; returns [exit_status, stdout, stderr].
    def capture_io_streams
      out = StringIO.new
      err = StringIO.new
      status = yield(out, err)
      [status, out.string, err.string]
    end
  end
end
