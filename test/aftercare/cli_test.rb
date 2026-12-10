# frozen_string_literal: true

require "test_helper"
require "stringio"

module Aftercare
  class CLITest < Minitest::Test
    def test_version_prints_the_version
      status, out, = run_cli("--version")

      assert_equal 0, status
      assert_equal "#{Aftercare::VERSION}\n", out
    end

    def test_help_prints_usage
      status, out, = run_cli("--help")

      assert_equal 0, status
      assert_includes out, "Usage: aftercare"
    end

    def test_unknown_option_fails_with_usage_on_stderr
      status, out, err = run_cli("--nope")

      assert_equal 1, status
      assert_empty out
      assert_includes err, "invalid option: --nope"
      assert_includes err, "Usage: aftercare"
    end

    private

    def run_cli(*argv)
      out = StringIO.new
      err = StringIO.new
      status = CLI.new(argv, out:, err:).run
      [status, out.string, err.string]
    end
  end
end
