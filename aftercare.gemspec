# frozen_string_literal: true

require_relative "lib/aftercare/version"

Gem::Specification.new do |spec|
  spec.name = "aftercare"
  spec.version = Aftercare::VERSION
  spec.authors = ["Adeynack"]
  spec.email = ["Adeynack@users.noreply.github.com"]

  spec.summary = "CLI tool for running local workflows using TMUX as an interface."
  spec.homepage = "https://github.com/adeynack/aftercare"
  spec.license = "MIT"
  spec.required_ruby_version = ">= 3.3"

  spec.metadata["homepage_uri"] = spec.homepage
  spec.metadata["source_code_uri"] = spec.homepage
  spec.metadata["changelog_uri"] = "#{spec.homepage}/blob/main/CHANGELOG.md"
  spec.metadata["rubygems_mfa_required"] = "true"

  # Files shipped inside the packaged gem. Tests, dev scripts and config stay out.
  spec.files = Dir["lib/**/*.rb", "exe/*", "LICENSE.txt", "README.md", "CHANGELOG.md"]
  spec.bindir = "exe"
  spec.executables = ["aftercare"]
  spec.require_paths = ["lib"]

  # Runtime dependencies go here, e.g.:
  # spec.add_dependency "example-gem", "~> 1.0"
end
