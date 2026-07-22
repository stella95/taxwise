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

  def segment_style(active, small: false)
    base = small ? "padding:8px 14px;" : "flex:1;padding:10px 22px;"
    base + "border-radius:999px;border:none;font-family:'Sora',sans-serif;font-weight:700;" \
      "font-size:14px;cursor:pointer;text-decoration:none;display:inline-flex;align-items:center;" \
      "justify-content:center;text-align:center;" +
      (active ? "background:linear-gradient(135deg, oklch(0.55 0.16 292), oklch(0.5 0.15 260));color:white;"
              : "background:transparent;color:oklch(0.72 0.03 285);")
  end

  def label_style
    "font-size:13px;color:oklch(0.72 0.03 285);font-weight:600;"
  end

  def input_style
    "width:100%;background:oklch(0.19 0.03 285);border:1px solid oklch(0.35 0.05 285);border-radius:12px;" \
      "padding:14px 32px 14px 16px;font-size:18px;color:white;font-family:'Sora',sans-serif;font-weight:600;"
  end

  def select_style
    "background:oklch(0.19 0.03 285);border:1px solid oklch(0.35 0.05 285);border-radius:12px;padding:14px 16px;" \
      "font-size:15px;color:white;font-family:'Manrope',sans-serif;font-weight:600;width:100%;"
  end

  def euro_span_style
    "position:absolute;right:16px;top:50%;transform:translateY(-50%);color:oklch(0.6 0.03 285);" \
      "font-size:18px;font-family:'Sora',sans-serif;font-weight:600;pointer-events:none;"
  end

  def card_style
    "background:oklch(0.22 0.035 285);border:1px solid oklch(0.3 0.045 285);border-radius:20px;" \
      "padding:28px;display:flex;flex-direction:column;gap:16px;"
  end
end
