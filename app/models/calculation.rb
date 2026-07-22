class Calculation
  include ActiveModel::Model

  MODES = %w[simple full].freeze
  ATTRIBUTES = %i[mode language taxable_income total_gains expenses insurance_rank_key last_years_advance].freeze

  attr_accessor(*ATTRIBUTES)

  def mode
    MODES.include?(@mode) ? @mode : "simple"
  end

  def language
    available_locales.include?(@language) ? @language : "en"
  end

  def simple?
    mode == "simple"
  end

  def full?
    mode == "full"
  end

  def insurance_ranks
    @insurance_ranks ||= InsuranceRank.current
  end

  def tax_brackets
    @tax_brackets ||= TaxBracket.current
  end

  def insurance_rank
    @insurance_rank ||= insurance_ranks.find { |rank| rank.key == insurance_rank_key }
  end

  def to_query(overrides = {})
    ATTRIBUTES.index_with { |attribute| public_send(attribute) }.merge(overrides)
  end

  private

  def available_locales
    I18n.available_locales.map(&:to_s)
  end
end
