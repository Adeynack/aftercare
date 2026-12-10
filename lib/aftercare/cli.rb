# frozen_string_literal: true

require "optparse"

module Aftercare
  # Entry point of the `aftercare` executable.
  #
  #   Aftercare::CLI.new(ARGV).run # => exit status (Integer)
  #
  # Output streams are injectable so the CLI can be tested without touching the real stdout/stderr.
  class CLI
    def initialize(argv, out: $stdout, err: $stderr)
      @argv = argv.dup
      @out = out
      @err = err
      @action = :help
    end

    def run
      parser.parse!(@argv)
      case @action
      when :version then @out.puts VERSION
      else @out.puts parser.help
      end
      0
    rescue OptionParser::ParseError => e
      @err.puts e.message
      @err.puts parser.help
      1
    end

    private

    def parser
      @parser ||= OptionParser.new do |opts|
        opts.banner = "Usage: aftercare [options]"
        opts.on("-v", "--version", "Print the version and exit") { @action = :version }
        opts.on("-h", "--help", "Print this help and exit") { @action = :help }
      end
    end
  end
end
