# frozen_string_literal: true

module Aftercare
  module Commands
    # `aftercare run-procfile PROCFILE`
    class RunProcfile < Base
      def self.command_name = "run-procfile"
      def self.summary = "Run the processes defined in a Procfile"
      def self.arguments_usage = "PROCFILE"

      private

      def execute(args)
        procfile, *rest = args
        raise OptionParser::MissingArgument, "PROCFILE" if procfile.nil?
        raise OptionParser::NeedlessArgument, rest.join(" ") unless rest.empty?
        return failure("no such file: #{procfile}") unless File.file?(procfile)

        @out.puts "TODO: run processes from #{procfile}"
        0
      end
    end
  end
end
