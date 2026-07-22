require "test_helper"

class CalculationTest < ActiveSupport::TestCase
  test "mode defaults to simple when blank" do
    assert_equal "simple", Calculation.new.mode
    assert_equal "simple", Calculation.new(mode: "").mode
  end

  test "language defaults to en when blank" do
    assert_equal "en", Calculation.new.language
    assert_equal "en", Calculation.new(language: "").language
  end

  test "simple? and full? reflect mode" do
    assert Calculation.new(mode: "simple").simple?
    assert_not Calculation.new(mode: "simple").full?

    assert Calculation.new(mode: "full").full?
    assert_not Calculation.new(mode: "full").simple?
  end

  test "money-ish attributes have no default and stay nil when unset" do
    calculation = Calculation.new

    assert_nil calculation.taxable_income
    assert_nil calculation.total_gains
    assert_nil calculation.expenses
    assert_nil calculation.insurance_rank_key
    assert_nil calculation.last_years_advance
  end

  test "validates mode inclusion" do
    calculation = Calculation.new(mode: "bogus")
    assert_not calculation.valid?
    assert_includes calculation.errors.attribute_names, :mode
  end

  test "validates language inclusion" do
    calculation = Calculation.new(language: "bogus")
    assert_not calculation.valid?
    assert_includes calculation.errors.attribute_names, :language
  end

  test "insurance_rank finds the matching rank for the current year" do
    calculation = Calculation.new(insurance_rank_key: "3")
    assert_equal insurance_ranks(:rank_3), calculation.insurance_rank
  end

  test "insurance_rank is nil when no key is set" do
    assert_nil Calculation.new.insurance_rank
  end

  test "to_query round-trips the current attributes and applies overrides" do
    calculation = Calculation.new(
      mode: "full",
      language: "el",
      total_gains: "40000",
      expenses: "8000",
      insurance_rank_key: "3",
      last_years_advance: "1200",
    )

    query = calculation.to_query(mode: "simple")

    assert_equal "simple", query[:mode]
    assert_equal "el", query[:language]
    assert_equal "40000", query[:total_gains]
    assert_equal "8000", query[:expenses]
    assert_equal "3", query[:insurance_rank_key]
    assert_equal "1200", query[:last_years_advance]
  end
end
