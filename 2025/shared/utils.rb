# frozen_string_literal: true

# Reads the "input" file that's in the same directory as the calling script
# and returns the content.
def input
  file = File.join(File.dirname(caller_locations.first.path), 'input')
  raise 'file not found' unless File.exist?(file)

  @input ||= File.read(file)
end
