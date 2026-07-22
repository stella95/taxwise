# This file is auto-generated from the current state of the database. Instead
# of editing this file, please use the migrations feature of Active Record to
# incrementally modify your database, and then regenerate this schema definition.
#
# This file is the source Rails uses to define your schema when running `bin/rails
# db:schema:load`. When creating a new database, `bin/rails db:schema:load` tends to
# be faster and is potentially less error prone than running all of your
# migrations from scratch. Old migrations may fail to apply correctly if those
# migrations use external dependencies or application code.
#
# It's strongly recommended that you check this file into your version control system.

ActiveRecord::Schema[7.1].define(version: 2026_07_21_215852) do
  # These are extensions that must be enabled in order to support this database
  enable_extension "plpgsql"

  create_table "insurance_ranks", force: :cascade do |t|
    t.integer "year", null: false
    t.string "key", null: false
    t.decimal "monthly_amount", precision: 10, scale: 2, null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["year", "key"], name: "index_insurance_ranks_on_year_and_key", unique: true
  end

  create_table "tax_brackets", force: :cascade do |t|
    t.integer "year", null: false
    t.string "category", default: "default", null: false
    t.decimal "lower_bound", precision: 12, scale: 2, null: false
    t.decimal "upper_bound", precision: 12, scale: 2
    t.decimal "rate", precision: 5, scale: 4, null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["year", "category", "lower_bound"], name: "index_tax_brackets_on_year_category_lower_bound", unique: true
  end

end
