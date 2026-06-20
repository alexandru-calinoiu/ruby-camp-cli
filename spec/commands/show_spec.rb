# frozen_string_literal: true

require_relative '../../commands/show'

RSpec.describe Commands::Show do
  it "will return the version of a gem" do
    show = Commands::Show.new
    expect { show.(name: "ice_cube") }.to output("\"0.17.0\"\n").to_stdout
  end
end