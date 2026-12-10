# frozen_string_literal: true

require "optparse"

module Aftercare
  # Entry point of the `aftercare` executable: parses global options, then dispatches to a command.
  #
  #   Aftercare::CLI.new(ARGV).run # => exit status (Integer)
  #
  # Output streams are injectable so the CLI can be tested without touching the real stdout/stderr.
  class CLI
    # Registry of available commands, keyed by the name typed on the command line.
    COMMANDS = [
      Commands::RunProcfile
    ].to_h { |command| [command.command_name, command] }.freeze

    def initialize(argv, out: $stdout, err: $stderr)
      @argv = argv.dup
      @out = out
      @err = err
      @action = nil
    end

    def run
      # `order!` (unlike `parse!`) stops at the first non-option, so the command's own options stay in @argv.
      parser.order!(@argv)
      return succeed(VERSION) if @action == :version
      return succeed(parser.help) if @action == :help

      dispatch(@argv.shift)
    rescue OptionParser::ParseError => e
      usage_error(e.message)
    end

    private

    def dispatch(name)
      return usage_error if name.nil?

      command = COMMANDS[name]
      return usage_error("unknown command: #{name}") if command.nil?

      command.new(@argv, out: @out, err: @err).call
    end

    def succeed(text)
      @out.puts text
      0
    end

    def usage_error(message = nil)
      @err.puts message if message
      @err.puts parser.help
      1
    end

    def parser
      @parser ||= OptionParser.new do |opts|
        opts.banner = "Usage: aftercare [options] <command> [command options]"
        list_commands(opts)
        opts.separator ""
        opts.separator "Options:"
        opts.on("-v", "--version", "Print the version and exit") { @action = :version }
        opts.on("-h", "--help", "Print this help and exit") { @action = :help }
      end
    end

    def list_commands(opts)
      opts.separator ""
      opts.separator "Commands:"
      COMMANDS.each_value do |command|
        opts.separator format("    %<name>-32s %<summary>s", name: command.command_name, summary: command.summary)
      end
    end
  end
end
