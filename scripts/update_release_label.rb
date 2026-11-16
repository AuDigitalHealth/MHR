#!/usr/bin/env ruby
# Updates the `releaseLabel` line in sushi-config.yaml with the current
# abbreviated git commit hash, e.g.:
#   releaseLabel: ci-build (7c01b92737a)

require 'pathname'

ROOT_DIR = Pathname.new(__dir__).join('..').expand_path
CONFIG_PATH = ROOT_DIR.join('sushi-config.yaml')

commit_hash = `git -C "#{ROOT_DIR}" rev-parse --short HEAD`.strip
abort('Failed to determine the current git commit hash.') if commit_hash.empty?

config_contents = CONFIG_PATH.read
updated_contents = config_contents.sub(
  /^releaseLabel:.*$/,
  "releaseLabel: ci-build (#{commit_hash})"
)

if updated_contents == config_contents
  abort("Could not find a 'releaseLabel:' line in #{CONFIG_PATH}.")
end

CONFIG_PATH.write(updated_contents)
puts "Updated releaseLabel to ci-build (#{commit_hash}) in #{CONFIG_PATH}"
