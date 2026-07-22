require "test_helper"

class InsuranceRankTest < ActiveSupport::TestCase
  test "for_year scopes to year, ordered by key" do
    ranks = InsuranceRank.for_year(2026)

    assert_equal 7, ranks.size
    assert_equal ranks.sort_by(&:key).map(&:id), ranks.map(&:id)
  end

  test "for_year excludes other years" do
    assert_empty InsuranceRank.for_year(2099)
  end

  test "current uses this calendar year" do
    assert_equal InsuranceRank.for_year(Date.current.year).map(&:id), InsuranceRank.current.map(&:id)
  end

  test "requires year, key, and monthly_amount" do
    rank = InsuranceRank.new
    assert_not rank.valid?
    assert_includes rank.errors.attribute_names, :year
    assert_includes rank.errors.attribute_names, :key
    assert_includes rank.errors.attribute_names, :monthly_amount
  end
end
