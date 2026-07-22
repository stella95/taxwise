require "test_helper"

class TaxBracketTest < ActiveSupport::TestCase
  test "for_year scopes to year, ordered by lower_bound" do
    brackets = TaxBracket.for_year(2026)

    assert_equal 6, brackets.size
    assert_equal brackets.sort_by(&:lower_bound).map(&:id), brackets.map(&:id)
  end

  test "for_year excludes other years" do
    assert_empty TaxBracket.for_year(2099)
  end

  test "for_category scopes to category" do
    assert_equal 6, TaxBracket.for_category("default").size
    assert_empty TaxBracket.for_category("age_25")
  end

  test "for_year and for_category compose" do
    assert_equal 6, TaxBracket.for_year(2026).for_category("default").size
    assert_empty TaxBracket.for_year(2026).for_category("age_25")
  end

  test "current uses this calendar year and the default category" do
    expected = TaxBracket.for_year(Date.current.year).for_category("default")
    assert_equal expected.map(&:id), TaxBracket.current.map(&:id)
  end

  test "requires year, lower_bound, and rate" do
    bracket = TaxBracket.new
    assert_not bracket.valid?
    assert_includes bracket.errors.attribute_names, :year
    assert_includes bracket.errors.attribute_names, :lower_bound
    assert_includes bracket.errors.attribute_names, :rate
  end

  test "requires category when explicitly blank" do
    bracket = TaxBracket.new(category: "")
    assert_not bracket.valid?
    assert_includes bracket.errors.attribute_names, :category
  end
end
