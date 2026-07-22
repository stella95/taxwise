require "test_helper"

class CalculationResultTest < ActiveSupport::TestCase
  test "simple mode uses taxable_income directly" do
    calculation = Calculation.new(mode: "simple", taxable_income: "25000", last_years_advance: "1200")
    result = CalculationResult.new(calculation)

    assert_in_delta 25_000.0, result.taxable_income, 0.01
    assert_in_delta 4_200.0, result.taxes, 0.01
  end

  test "full mode derives taxable_income from gains, expenses, and insurance rank" do
    calculation = Calculation.new(
      mode: "full",
      total_gains: "40000",
      expenses: "8000",
      insurance_rank_key: "3",
      last_years_advance: "1200",
    )
    result = CalculationResult.new(calculation)

    # 40000 - 8000 - (360.63 * 12) = 27672.44
    assert_in_delta 27_672.44, result.taxable_income, 0.01
  end

  test "advance payment is 55% of taxes minus last year's advance" do
    calculation = Calculation.new(mode: "simple", taxable_income: "25000", last_years_advance: "1200")
    result = CalculationResult.new(calculation)

    assert_in_delta 4_200.0, result.taxes, 0.01
    assert_in_delta 2_310.0, result.taxes_times_rate, 0.01
    assert_in_delta 1_110.0, result.advance, 0.01
    assert_in_delta 5_310.0, result.total_due, 0.01
  end

  test "blank inputs compute as zero rather than raising" do
    result = CalculationResult.new(Calculation.new(mode: "simple"))

    assert_in_delta 0.0, result.taxable_income, 0.01
    assert_in_delta 0.0, result.taxes, 0.01
    assert_in_delta 0.0, result.total_due, 0.01
  end

  test "non-numeric input computes as zero rather than raising" do
    calculation = Calculation.new(mode: "simple", taxable_income: "not a number", last_years_advance: "also garbage")
    result = CalculationResult.new(calculation)

    assert_in_delta 0.0, result.taxable_income, 0.01
    assert_in_delta 0.0, result.last_years_advance, 0.01
    assert_in_delta 0.0, result.total_due, 0.01
  end

  test "money values are exact BigDecimal, not float" do
    calculation = Calculation.new(mode: "simple", taxable_income: "25000", last_years_advance: "1200")
    result = CalculationResult.new(calculation)

    assert_kind_of BigDecimal, result.taxes
    assert_kind_of BigDecimal, result.total_due
  end

  test "max_slice is never zero, to keep bracket bar widths safe to divide by" do
    result = CalculationResult.new(Calculation.new(mode: "simple", taxable_income: "0"))

    assert_equal 1, result.max_slice
  end
end
