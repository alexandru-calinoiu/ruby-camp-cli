#!/usr/bin/env ruby
require "bundler/setup"
require "dry/cli"

require_relative 'commands/version'

module CLI
  module Commands
    extend Dry::CLI::Registry

    register "version", ::Commands::Version, aliases: %w[v -v --version]
  end
end

Dry::CLI.new(CLI::Commands).call
