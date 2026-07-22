class Calculation
  include ActiveModel::Model

  MODES = %w[simple full].freeze
  ATTRIBUTES = %i[mode language taxable_income total_gains expenses insurance_rank_key last_years_advance].freeze

  attr_accessor(*ATTRIBUTES)

  validates :mode, inclusion: { in: MODES }
  validates :language, inclusion: { in: -> { I18n.available_locales.map(&:to_s) } }

  def mode
    @mode.presence || "simple"
  end

  def language
    @language.presence || "en"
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
end
