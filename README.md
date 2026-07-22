# taxwise

A Greek self-employed income tax calculator — estimates 2026 income tax, ΕΦΚΑ insurance contributions, and the following year's tax advance payment (προκαταβολή φόρου), in English or Greek.

Built with Ruby on Rails, with [Claude Code](https://claude.com/claude-code) as a pair-programming assistant.

## Working with AI

This was my first project built with AI assistance. It isn't "AI writes it, I accept it" — it was continuous back-and-forth: pushing back on suggestions, rejecting patterns that didn't fit, catching bugs, and questioning choices until they were actually justified.

## What it does

Self-employed taxpayers in Greece pay income tax on a progressive bracket scale, plus a mandatory ΕΦΚΑ insurance contribution, plus an advance payment toward next year's tax. taxwise walks through that whole calculation:

- **Simple mode** — already know your taxable income? Enter it directly.
- **Full mode** — enter total gains, expenses, and your insurance category, and the app derives taxable income for you (gains − expenses − annual insurance contribution).
- Either way, it shows the marginal bracket breakdown, the total tax owed, and the resulting advance payment for next year (55% of this year's tax, minus what you already paid in advance last year).
- Available in English and Greek.

Tax brackets and insurance contribution amounts are real 2026 figures for the default case (age 30+, no dependents). Age-based and family/children-based rate variants exist in Greek tax law but aren't implemented yet — see [Known limitations](#known-limitations).

## Tech stack

- Ruby 3.0.6 / Rails 7.1.6
- PostgreSQL
- Minitest (no RSpec/FactoryBot — kept to what Rails ships with)
- No JavaScript-driven interactivity — a plain server-rendered form with a Calculate button, full page reload on submit
- No authentication — a public, stateless calculator; nothing is persisted per-user

## Architecture

```
CalculatorController        →  builds a Calculation from params, renders
Calculation                 →  plain ActiveModel object holding one request's raw inputs (not persisted)
CalculationResult           →  service: derives taxable income, taxes, advance payment from a Calculation
TaxBracketCalculator        →  service: marginal bracket math given a taxable income and a set of brackets
TaxBracket / InsuranceRank  →  the only persisted models — real, year-scoped reference data
```

The controller stays minimal by design: all business logic lives in `Calculation` (data) and the service objects (math), not in the controller or view. Tax brackets and insurance amounts are seeded via a migration (not `db/seeds.rb`), since they're required for the app to function correctly, not optional sample data — a migration runs automatically with every `rails db:migrate`, in every environment.

Money is calculated using `BigDecimal` throughout, not `Float`, to avoid floating-point rounding errors in tax math.

## Setup

```bash
git clone <this repo>
cd taxwise
bundle install
bin/rails db:create db:migrate   # creates the database and runs migrations, which seed the tax brackets/insurance ranks
bin/rails server
```

Note: use `db:create db:migrate`, not `db:setup` — `db:setup` reconstructs tables from the schema snapshot and skips running each migration's `up` method, which is where the tax bracket/insurance rank data actually gets inserted (see [Architecture](#architecture)).

Visit `http://localhost:3000`.

## Running tests

```bash
bin/rails test
```

## Known limitations

- Only the default tax bracket/insurance category (age 30+, no dependents) is implemented. Greek tax law has additional variants — reduced or 0% rates for taxpayers 30 and under, and further reductions based on number of children — that aren't built yet.
- No persistence or history — every calculation is transient, recomputed fresh from whatever's currently in the form. Intentional for now; would need authentication to make a saved-calculation feature meaningful.
- Reference data (tax brackets, insurance amounts, the advance payment rate) is only seeded for 2026. A new year requires a new migration.
