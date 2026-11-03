# frozen_string_literal: true

require_relative '../shared/utils'

DIAL_STARTING_POSITION = 50

dial_position = DIAL_STARTING_POSITION
dial_resting_at_zero_count = 0
dial_pointing_at_zero_count = 0

input.lines.each do |line|
  next if (rotation = line.strip).empty?

  indicator, distance = rotation.split('', 2)
  raise "invalid rotation indicator #{indicator}" unless %w[L R].include?(indicator)
  raise "invalid distance #{distance}" unless (value = distance.to_i).is_a?(Integer)

  # the trick: "mirror" the dial when rotating left, before and after the calculation
  dial_position = 100 - dial_position if indicator == 'L' && dial_position.positive?
  dial_position += value
  full_rotation_count = dial_position / 100
  dial_position %= 100
  dial_position = 100 - dial_position if indicator == 'L' && dial_position.positive?

  dial_resting_at_zero_count += 1 if dial_position.zero?
  dial_pointing_at_zero_count += full_rotation_count
end

puts dial_resting_at_zero_count
puts dial_pointing_at_zero_count
