class Seed2026TaxBracketsAndInsuranceRanks < ActiveRecord::Migration[7.1]
  # Scoped to this table only, deliberately decoupled from the real TaxBracket model — a migration
  # should be an immutable historical snapshot, so it can't break later if TaxBracket ever gains a
  # new required validation or a renamed column.
  class MigrationTaxBracket < ActiveRecord::Base
    self.table_name = "tax_brackets"
  end

  class MigrationInsuranceRank < ActiveRecord::Base
    self.table_name = "insurance_ranks"
  end

  def up
    [
      { lower_bound: 0, upper_bound: 10_000, rate: 0.09 },
      { lower_bound: 10_000, upper_bound: 20_000, rate: 0.20 },
      { lower_bound: 20_000, upper_bound: 30_000, rate: 0.26 },
      { lower_bound: 30_000, upper_bound: 40_000, rate: 0.34 },
      { lower_bound: 40_000, upper_bound: 60_000, rate: 0.39 },
      { lower_bound: 60_000, upper_bound: nil, rate: 0.44 },
    ].each do |attrs|
      bracket = MigrationTaxBracket.find_or_initialize_by(year: 2026, category: "default", lower_bound: attrs[:lower_bound])
      bracket.update!(upper_bound: attrs[:upper_bound], rate: attrs[:rate])
    end

    {
      "1" => 250.77,
      "2" => 300.93,
      "3" => 360.63,
      "4" => 433.47,
      "5" => 519.45,
      "6" => 675.87,
      "special" => 150.46,
    }.each do |key, monthly_amount|
      rank = MigrationInsuranceRank.find_or_initialize_by(year: 2026, key: key)
      rank.update!(monthly_amount: monthly_amount)
    end
  end

  def down
    MigrationTaxBracket.where(year: 2026, category: "default").delete_all
    MigrationInsuranceRank.where(year: 2026).delete_all
  end
end
