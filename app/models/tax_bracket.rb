class TaxBracket < ApplicationRecord
  validates :year, :category, :lower_bound, :rate, presence: true

  scope :for_year, ->(year) { where(year: year).order(:lower_bound) }
  scope :for_category, ->(category) { where(category: category) }
  scope :current, -> { for_year(Date.current.year).for_category("default") }
end
