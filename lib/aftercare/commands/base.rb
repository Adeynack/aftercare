# frozen_string_literal: true

require "optparse"

module Aftercare
  module Commands
    # Shared plumbing for commands: option parsing, `--help`, and usage errors.
    #
    # A subclass defines:
    # - `self.command_name`    name typed on the command line (required)
    # - `self.summary`         one line shown in `aftercare --help` (required)
    # - `self.arguments_usage` positional arguments shown in the banner, e.g. "PATH" (optional)
    # - `define_options(opts)` adds its options to the OptionParser (optional)
    # - `execute(args)`        does the work with the leftover positional args; returns an exit status
    #
    # Raising an OptionParser::ParseError (e.g. MissingArgument, NeedlessArgument) from `execute`
    # prints the message and the command's usage to stderr and exits with 1.
    class Base
      def self.command_name = raise(NotImplementedError, "#{name}.command_name")
      def self.summary = raise(NotImplementedError, "#{name}.summary")
      def self.arguments_usage = nil

      def initialize(argv, out: $stdout, err: $stderr)
        @argv = argv.dup
        @out = out
        @err = err
        @help = false
      end

      def call
        parser.parse!(@argv)
        return show_help if @help

        execute(@argv)
      rescue OptionParser::ParseError => e
        @err.puts e.message
        @err.puts parser.help
        1
      end

      private

      def define_options(_opts); end

      def execute(_args)
        raise NotImplementedError, "#{self.class.name}#execute"
      end

      # Reports a runtime (non-usage) error and returns the failing exit status.
      def failure(message)
        @err.puts message
        1
      end

      def show_help
        @out.puts parser.help
        0
      end

      def parser
        @parser ||= OptionParser.new do |opts|
          opts.banner = banner
          define_options(opts)
          opts.on("-h", "--help", "Print this help and exit") { @help = true }
        end
      end

      def banner
        ["Usage: aftercare", self.class.command_name, "[options]", self.class.arguments_usage].compact.join(" ")
      end
    end
  end
end
