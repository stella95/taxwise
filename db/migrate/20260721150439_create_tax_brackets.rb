class CreateTaxBrackets < ActiveRecord::Migration[7.1]
  def change
    create_table :tax_brackets do |t|
      t.integer :year, null: false
      t.string :category, null: false, default: "default"
      t.decimal :lower_bound, precision: 12, scale: 2, null: false
      t.decimal :upper_bound, precision: 12, scale: 2
      t.decimal :rate, precision: 5, scale: 4, null: false

      t.timestamps
    end

    add_index :tax_brackets, [:year, :category, :lower_bound], unique: true, name: "index_tax_brackets_on_year_category_lower_bound"
  end
end
