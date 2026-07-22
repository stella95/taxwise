class CalculatorController < ApplicationController
  def index
    @calculation = Calculation.new(calculation_params)
    @result = CalculationResult.new(@calculation)
  end

  private

  def calculation_params
    params.fetch(:calculation, {}).permit(
      :mode, :language, :taxable_income, :total_gains, :expenses, :insurance_rank_key, :last_years_advance
    )
  end
end
