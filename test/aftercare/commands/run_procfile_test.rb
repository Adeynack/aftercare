# frozen_string_literal: true

require "test_helper"
require "tmpdir"
require "fileutils"

module Aftercare
  module Commands
    class RunProcfileTest < Minitest::Test
      include TestHelpers

      def setup
        @dir = Dir.mktmpdir
        @procfile = File.join(@dir, "Procfile")
        File.write(@procfile, "web: bin/rails server\n")
      end

      def teardown
        FileUtils.remove_entry(@dir)
      end

      def test_succeeds_with_an_existing_procfile
        status, out, err = run_command(@procfile)

        assert_equal 0, status
        assert_includes out, @procfile
        assert_empty err
      end

      def test_missing_procfile_argument_fails_with_usage
        status, out, err = run_command

        assert_equal 1, status
        assert_empty out
        assert_includes err, "missing argument: PROCFILE"
        assert_includes err, "Usage: aftercare run-procfile [options] PROCFILE"
      end

      def test_nonexistent_procfile_fails
        missing = File.join(@dir, "missing")
        status, out, err = run_command(missing)

        assert_equal 1, status
        assert_empty out
        assert_equal "no such file: #{missing}\n", err
      end

      def test_extra_argument_fails_with_usage
        status, _, err = run_command(@procfile, "extra")

        assert_equal 1, status
        assert_includes err, "needless argument: extra"
      end

      def test_help_prints_usage
        status, out, = run_command("--help")

        assert_equal 0, status
        assert_includes out, "Usage: aftercare run-procfile [options] PROCFILE"
      end

      def test_unknown_option_fails_with_usage
        status, _, err = run_command(@procfile, "--bogus")

        assert_equal 1, status
        assert_includes err, "invalid option: --bogus"
        assert_includes err, "Usage: aftercare run-procfile"
      end

      private

      def run_command(*argv)
        capture_io_streams { |out, err| RunProcfile.new(argv, out:, err:).call }
      end
    end
  end
end
