class CreateInsuranceRanks < ActiveRecord::Migration[7.1]
  def change
    create_table :insurance_ranks do |t|
      t.integer :year, null: false
      t.string :key, null: false
      t.decimal :monthly_amount, precision: 10, scale: 2, null: false

      t.timestamps
    end

    add_index :insurance_ranks, [:year, :key], unique: true
  end
end
