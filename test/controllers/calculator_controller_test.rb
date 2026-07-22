require "test_helper"

class CalculatorControllerTest < ActionDispatch::IntegrationTest
  test "fresh load with no params renders successfully with blank/zeroed defaults" do
    get root_path

    assert_response :success
    assert_select "input[name=?]", "calculation[taxable_income]"
  end

  test "simple mode computes taxes from taxable_income" do
    get root_path, params: { calculation: { mode: "simple", taxable_income: "25000", last_years_advance: "1200" } }

    assert_response :success
    assert_match "5,310.00", response.body
  end

  test "full mode derives taxable_income and computes total_due" do
    get root_path, params: {
      calculation: {
        mode: "full",
        total_gains: "40000",
        expenses: "8000",
        insurance_rank_key: "3",
        last_years_advance: "1200",
      },
    }

    assert_response :success
    assert_match "27,672.44", response.body
    assert_match "6,386.99", response.body
  end

  test "invalid mode falls back to simple mode instead of raising" do
    get root_path, params: { calculation: { mode: "bogus" } }

    assert_response :success
    assert_select "input[name=?]", "calculation[taxable_income]"
    assert_select "input[name=?]", "calculation[total_gains]", count: 0
  end
end
