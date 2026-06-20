# frozen_string_literal: true
require "dry/cli"
require "http"

module Commands
  class Show < Dry::CLI::Command
    desc "Print a version of a gem"

    argument :name, required: true, desc: "The name of the gem"

    def call(name:, **)
      json = JSON.parse(HTTP.get("https://rubygems.org/api/v1/gems/#{name}.json").to_s)
      pp json["version"]
    end
  end
end
