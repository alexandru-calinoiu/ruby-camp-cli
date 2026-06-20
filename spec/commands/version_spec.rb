# frozen_string_literal: true
require_relative '../../commands/version'

RSpec.describe Commands::Version do
  it "prints version" do
    version = Commands::Version.new

    expect { version.() }.to output("1.0.0\n").to_stdout
  end
end
