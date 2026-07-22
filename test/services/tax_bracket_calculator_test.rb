require "test_helper"

class TaxBracketCalculatorTest < ActiveSupport::TestCase
  setup do
    @brackets = TaxBracket.current
  end

  test "computes marginal tax across brackets" do
    calculator = TaxBracketCalculator.new(brackets: @brackets, taxable_income: 25_000)

    assert_in_delta 4_200.0, calculator.total_tax, 0.01
  end

  test "income within the first bracket only taxes that slice" do
    calculator = TaxBracketCalculator.new(brackets: @brackets, taxable_income: 5_000)

    assert_in_delta 450.0, calculator.total_tax, 0.01
  end

  test "unbounded top bracket taxes everything above its lower bound" do
    calculator = TaxBracketCalculator.new(brackets: @brackets, taxable_income: 100_000)
    top_row = calculator.rows.last

    assert_nil top_row.upper_bound
    assert_in_delta 40_000, top_row.slice, 0.01
  end

  test "negative or zero taxable income produces zero tax" do
    assert_in_delta 0.0, TaxBracketCalculator.new(brackets: @brackets, taxable_income: 0).total_tax, 0.01
    assert_in_delta 0.0, TaxBracketCalculator.new(brackets: @brackets, taxable_income: -500).total_tax, 0.01
  end
end
