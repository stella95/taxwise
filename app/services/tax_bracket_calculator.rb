class TaxBracketCalculator
  Row = Struct.new(:lower_bound, :upper_bound, :rate, :slice, :tax, keyword_init: true)

  def initialize(brackets:, taxable_income:)
    @brackets = brackets
    @taxable_income = [taxable_income.to_f, 0].max
  end

  def rows
    @rows ||= @brackets.map do |bracket|
      lower = bracket.lower_bound.to_f
      upper = bracket.upper_bound&.to_f
      ceiling = upper || Float::INFINITY
      slice = [[@taxable_income, ceiling].min - lower, 0].max

      Row.new(lower_bound: lower, upper_bound: upper, rate: bracket.rate.to_f, slice: slice, tax: slice * bracket.rate.to_f)
    end
  end

  def total_tax
    rows.sum(&:tax)
  end
end
