# frozen_string_literal: true

require_relative "aftercare/version"
require_relative "aftercare/commands/base"
require_relative "aftercare/commands/run_procfile"
require_relative "aftercare/cli"

module Aftercare
  class Error < StandardError; end
end
