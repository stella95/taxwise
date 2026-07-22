module CalculatorHelper
  def calc_t(key, **options)
    I18n.t(key, scope: :calculator, locale: @calculation.language, **options)
  end

  def money(amount)
    "#{number_with_precision(amount || 0, precision: 2, delimiter: ',')} €"
  end

  def insurance_rank_label(key)
    key == "special" ? calc_t(:category_special) : calc_t(:category_numbered, key: key)
  end

  def bracket_range_label(row)
    lower = number_with_delimiter(row.lower_bound.to_i)
    if row.upper_bound
      "#{lower}–#{number_with_delimiter(row.upper_bound.to_i)} €"
    else
      "#{lower}+ €"
    end
  end

  def calculator_query(overrides)
    { calculation: @calculation.to_query(overrides) }
  end

  def segment_class(active, small: false)
    classes = ["segment"]
    classes << "segment--small" if small
    classes << "is-active" if active
    classes.join(" ")
  end
end
