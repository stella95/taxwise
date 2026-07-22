class TaxBracketCalculator
  Row = Struct.new(:lower_bound, :upper_bound, :rate, :slice, :tax, keyword_init: true)

  def initialize(brackets:, taxable_income:)
    @brackets = brackets
    @taxable_income = [taxable_income, BigDecimal("0")].max
  end

  def rows
    @rows ||= @brackets.map do |bracket|
      lower = bracket.lower_bound
      ceiling = bracket.upper_bound || BigDecimal::INFINITY
      slice = [[@taxable_income, ceiling].min - lower, BigDecimal("0")].max

      Row.new(lower_bound: lower, upper_bound: bracket.upper_bound, rate: bracket.rate, slice: slice, tax: slice * bracket.rate)
    end
  end

  def total_tax
    rows.sum(&:tax)
  end
end
