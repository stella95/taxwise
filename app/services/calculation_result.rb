class CalculationResult
  ADVANCE_RATES = { 2026 => 0.55 }.freeze

  def initialize(calculation)
    @calculation = calculation
  end

  def taxable_income
    @taxable_income ||= @calculation.simple? ? @calculation.taxable_income.to_f : full_taxable_income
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
    @calculation.last_years_advance.to_f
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
    @calculation.total_gains.to_f - @calculation.expenses.to_f - (@calculation.insurance_rank&.monthly_amount.to_f * 12)
  end
end
