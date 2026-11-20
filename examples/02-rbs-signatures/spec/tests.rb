# frozen_string_literal: true

require 'rantly/rbs'
require_relative '../lib/stats'

RSpec.describe Stats do
  it 'returns the type its signature promises' do
    Rantly.check_method(Stats, :average, allow_raise: [ZeroDivisionError])
  end

  it 'calculates percentages' do
    Rantly.check_method(Stats, :percent,
                        receiver: -> { Stats.new(precision: 2) },
                        overrides: { whole: -> { range(1, 1000) } })
  end
end
