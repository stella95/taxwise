# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# taxwise's required reference data (tax brackets, insurance ranks) lives in db/migrate instead, since it's
# mandatory for the app to function correctly and needs to run automatically via `rails db:migrate` rather than
# depend on someone remembering a separate `rails db:seed` step. Use this file only for genuinely optional data.
