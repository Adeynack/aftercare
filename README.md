# Aftercare

TODO: Describe what aftercare does.

## Installation

```sh
gem install aftercare
```

Or add it to a project's `Gemfile`:

```ruby
gem "aftercare"
```

## Usage

```sh
aftercare run-procfile Procfile   # run the processes defined in a Procfile
aftercare --help                  # list commands
aftercare run-procfile --help     # help for one command
aftercare --version
```

## Development

```sh
bin/setup              # install dependencies
bundle exec rake       # run tests + RuboCop (default task)
bundle exec rake test  # tests only
bundle exec rubocop    # lint only
bin/console            # IRB with the gem loaded
bundle exec exe/aftercare --help  # run the executable from source
```

### Releasing

1. Bump `Aftercare::VERSION` in `lib/aftercare/version.rb` and update `CHANGELOG.md`.
2. Run `bundle exec rake release`. It builds the gem, tags `vX.Y.Z`, pushes the tag and pushes the gem to rubygems.org.

## License

Available as open source under the terms of the [MIT License](LICENSE.txt).
