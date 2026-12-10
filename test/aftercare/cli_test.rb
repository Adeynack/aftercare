# frozen_string_literal: true

require "test_helper"

module Aftercare
  class CLITest < Minitest::Test
    include TestHelpers

    def test_version_prints_the_version
      status, out, = run_cli("--version")

      assert_equal 0, status
      assert_equal "#{Aftercare::VERSION}\n", out
    end

    def test_help_prints_usage_and_lists_commands
      status, out, = run_cli("--help")

      assert_equal 0, status
      assert_includes out, "Usage: aftercare [options] <command>"
      assert_match(/run-procfile\s+Run the processes defined in a Procfile/, out)
    end

    def test_no_command_fails_with_usage_on_stderr
      status, out, err = run_cli

      assert_equal 1, status
      assert_empty out
      assert_includes err, "Usage: aftercare"
    end

    def test_unknown_command_fails
      status, out, err = run_cli("nope")

      assert_equal 1, status
      assert_empty out
      assert_includes err, "unknown command: nope"
      assert_includes err, "Usage: aftercare"
    end

    def test_unknown_global_option_fails
      status, out, err = run_cli("--nope")

      assert_equal 1, status
      assert_empty out
      assert_includes err, "invalid option: --nope"
    end

    def test_dispatches_to_the_command_with_its_own_options
      status, out, = run_cli("run-procfile", "--help")

      assert_equal 0, status
      assert_includes out, "Usage: aftercare run-procfile [options] PROCFILE"
    end

    def test_returns_the_command_exit_status
      status, _, err = run_cli("run-procfile")

      assert_equal 1, status
      assert_includes err, "missing argument: PROCFILE"
    end

    private

    def run_cli(*argv)
      capture_io_streams { |out, err| CLI.new(argv, out:, err:).run }
    end
  end
end
