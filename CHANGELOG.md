# Changelog

All notable changes to this repository are documented here.
The format follows [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and the project follows [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [0.2.0] — 2026-11-26

Repository migration, rebranding and presentation release.

### Changed
- Rebranded the project as **SaaS Product & User Behaviour Analytics** across the
  README, dashboard titles, Sphinx documentation and package metadata.
- Rewrote `README.md` with an overview, architecture diagram, documentation
  screenshots, dataset attribution, methodology notes and verified results.
- Made the `Makefile` platform-portable (plain virtualenv instead of a pyenv-only
  interpreter path) and added a `PORT` override for the dashboard.
- Relaxed `requires-python` from `>=3.13,<3.14` to `>=3.11` so the project
  installs on current Python releases; `ruff` target raised to `py311`.
- Replaced the machine-specific `.python-version` virtualenv name with a version
  pin (`3.13.3`).
- Documented installation with a virtualenv as the primary path.

### Added
- `screenshots/` with captures of the running Streamlit dashboard.
- `docs/architecture.mmd` (editable Mermaid source) and `docs/architecture.png`.
- `CONTRIBUTING.md`, `CODE_OF_CONDUCT.md`, `CHANGELOG.md`, `.env.example`.
- GitHub Actions workflow running the pipeline and test suite.
- `.github/ISSUE_TEMPLATE` and pull request template.

### Removed
- Unused `Faker` dependency (never imported by the codebase).
- Duplicated quick-start instructions superseded by the new README.

## [0.1.0] — 2026-05-07

Initial implementation.

### Added
- Synthetic data generator for users, events, subscriptions and experiment
  assignments (100,000 users, ~1.4M events, seed 42).
- DuckDB staging views and four analytical marts: funnel, cohort retention,
  experiment results, daily product growth.
- Python analysis layer: funnel reshape, cohort heatmap, two-proportion z-test,
  logistic-regression churn scoring.
- Four-page Streamlit dashboard (executive summary, funnel, cohorts,
  experimentation).
- Sphinx documentation: business problem, data dictionary, metric dictionary,
  executive summary.
- pytest suite covering analysis functions and SQL mart invariants.
