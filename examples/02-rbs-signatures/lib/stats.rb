# frozen_string_literal: true

# Calculations over numbers.
class Stats
  def initialize(precision:)
    @precision = precision
  end

  def average(numbers)
    numbers.sum / numbers.size
  end

  def percent(part, whole)
    (part * 100.0 / whole).round(@precision)
  end
end
