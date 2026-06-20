# frozen_string_literal: true

require_relative '../../commands/show'

RSpec.describe Commands::Show do
  it "will return the version of a gem" do
    show = Commands::Show.new

    stub_request(:get, "https://rubygems.org/api/v1/gems/ice_cube.json").
      to_return(status: 200, body: '{"version": "0.17.0"}', headers: {})

    expect { show.(name: "ice_cube") }.to output("\"0.17.0\"\n").to_stdout
  end
end