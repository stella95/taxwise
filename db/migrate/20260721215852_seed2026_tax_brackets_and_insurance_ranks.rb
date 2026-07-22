class Seed2026TaxBracketsAndInsuranceRanks < ActiveRecord::Migration[7.1]
  def up
    [
      { lower_bound: 0, upper_bound: 10_000, rate: 0.09 },
      { lower_bound: 10_000, upper_bound: 20_000, rate: 0.20 },
      { lower_bound: 20_000, upper_bound: 30_000, rate: 0.26 },
      { lower_bound: 30_000, upper_bound: 40_000, rate: 0.34 },
      { lower_bound: 40_000, upper_bound: 60_000, rate: 0.39 },
      { lower_bound: 60_000, upper_bound: nil, rate: 0.44 },
    ].each do |attrs|
      bracket = TaxBracket.find_or_initialize_by(year: 2026, category: "default", lower_bound: attrs[:lower_bound])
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
      rank = InsuranceRank.find_or_initialize_by(year: 2026, key: key)
      rank.update!(monthly_amount: monthly_amount)
    end
  end

  def down
    TaxBracket.where(year: 2026, category: "default").delete_all
    InsuranceRank.where(year: 2026).delete_all
  end
end
