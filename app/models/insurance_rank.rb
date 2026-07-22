class InsuranceRank < ApplicationRecord
  validates :year, :key, :monthly_amount, presence: true

  scope :for_year, ->(year) { where(year: year).order(:key) }
  scope :current, -> { for_year(Date.current.year) }
end
