class CalculationResult
  ADVANCE_RATES = { 2026 => BigDecimal("0.55") }.freeze

  def initialize(calculation)
    @calculation = calculation
  end

  def taxable_income
    @taxable_income ||= @calculation.simple? ? decimal(@calculation.taxable_income) : full_taxable_income
  end

  def bracket_rows
    @bracket_rows ||= TaxBracketCalculator.new(brackets: @calculation.tax_brackets, taxable_income: taxable_income).rows
  end

  def max_slice
    [bracket_rows.map(&:slice).max, 1].max
  end

  def taxes
    @taxes ||= bracket_rows.sum(&:tax)
  end

  def last_years_advance
    decimal(@calculation.last_years_advance)
  end

  def advance_rate
    ADVANCE_RATES.fetch(Date.current.year)
  end

  def taxes_times_rate
    taxes * advance_rate
  end

  def advance
    taxes_times_rate - last_years_advance
  end

  def total_due
    taxes + advance
  end

  private

  def full_taxable_income
    decimal(@calculation.total_gains) - decimal(@calculation.expenses) - ((@calculation.insurance_rank&.monthly_amount || 0) * 12)
  end

  # Raw Calculation attributes are always strings straight from a form field, so blank/garbage input
  # must safely become 0 rather than raise — BigDecimal(str) raises on non-numeric input, unlike .to_f.
  def decimal(value)
    BigDecimal(value.presence || "0", exception: false) || BigDecimal("0")
  end
end
