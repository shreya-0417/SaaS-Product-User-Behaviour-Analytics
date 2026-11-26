<div align="center">

# SaaS Product & User Behaviour Analytics

**Activation, retention, churn and experimentation intelligence for a B2B SaaS product — modelled in SQL, analysed in Python, delivered as an interactive dashboard.**

[![CI](https://github.com/shreya-0417/SaaS-Product-User-Behaviour-Analytics/actions/workflows/ci.yml/badge.svg)](https://github.com/shreya-0417/SaaS-Product-User-Behaviour-Analytics/actions/workflows/ci.yml)
[![Python](https://img.shields.io/badge/Python-3.11%2B-3776AB?logo=python&logoColor=white)](https://www.python.org/)
[![pandas](https://img.shields.io/badge/pandas-2.2%2B-150458?logo=pandas&logoColor=white)](https://pandas.pydata.org/)
[![DuckDB](https://img.shields.io/badge/DuckDB-SQL%20models-FFF000?logo=duckdb&logoColor=black)](https://duckdb.org/)
[![Streamlit](https://img.shields.io/badge/Streamlit-dashboard-FF4B4B?logo=streamlit&logoColor=white)](https://streamlit.io/)
[![Plotly](https://img.shields.io/badge/Plotly-visuals-3F4F75?logo=plotly&logoColor=white)](https://plotly.com/python/)
[![scikit-learn](https://img.shields.io/badge/scikit--learn-churn%20model-F7931E?logo=scikitlearn&logoColor=white)](https://scikit-learn.org/)
[![License: MIT](https://img.shields.io/badge/License-MIT-2EA44F.svg)](LICENSE)

<img src="screenshots/dashboard-overview.png" alt="SaaS Product & User Behaviour Analytics dashboard entry point" width="900">

</div>

---

## Table of Contents

1. [Project Overview](#1-project-overview)
2. [Problem Statement](#2-problem-statement)
3. [Project Objectives](#3-project-objectives)
4. [Features and Capabilities](#4-features-and-capabilities)
5. [Technology Stack](#5-technology-stack)
6. [Architecture](#6-architecture)
7. [Dashboard Screenshots](#7-dashboard-screenshots)
8. [Dataset](#8-dataset)
9. [Data Processing Methodology](#9-data-processing-methodology)
10. [Exploratory Data Analysis](#10-exploratory-data-analysis)
11. [SQL Analysis](#11-sql-analysis)
12. [Python Implementation](#12-python-implementation)
13. [Statistical Methods](#13-statistical-methods)
14. [Dashboard Functionality](#14-dashboard-functionality)
15. [Key Findings](#15-key-findings)
16. [Installation](#16-installation)
17. [Execution](#17-execution)
18. [Repository Structure](#18-repository-structure)
19. [Dependencies](#19-dependencies)
20. [Testing](#20-testing)
21. [Limitations](#21-limitations)
22. [Future Enhancements](#22-future-enhancements)
23. [Credits and Acknowledgements](#23-credits-and-acknowledgements)
24. [Licence](#24-licence)

---

## 1. Project Overview

This project is an end-to-end product analytics stack for a fictional B2B SaaS company. It takes raw product telemetry — signups, onboarding events, subscription records and A/B test assignments — and turns it into the metrics a growth or product team actually argues about: activation, funnel drop-off, cohort retention, churn risk and experiment lift.

The workload is deliberately modelled the way a warehouse team would build it:

- **A raw layer** of four Parquet tables (100,000 users, 1,453,089 events, 100,000 subscription records, 20,000 experiment assignments).
- **A SQL layer** in DuckDB with staging views that clean and type the raw data, and four analytical marts that answer one business question each.
- **A Python layer** that reshapes the marts, runs a two-proportion z-test on the experiment, and scores churn risk with logistic regression.
- **A Streamlit dashboard** with four pages — executive summary, funnel, cohorts, experimentation — rendering Plotly visuals from the mart exports.

Everything runs locally with a single command and no external services. Results in this README are generated from the committed pipeline at seed `42`; every number is reproduced by `make pipeline`.

## 2. Problem Statement

The company has strong top-of-funnel signup volume but weak paid conversion and rising churn among early-stage accounts. Leadership cannot answer basic growth questions from the raw event stream:

- Which users activate, and where in onboarding do they fall out?
- Which behaviours precede paid conversion?
- Did the redesigned onboarding flow actually improve activation, or did it just look better?
- Which paying accounts are drifting toward cancellation?

Without a modelled data layer, every answer requires a bespoke query, the funnel definition drifts between reports, and experiment results are eyeballed rather than tested.

## 3. Project Objectives

| # | Objective | Delivered by |
| --- | --- | --- |
| 1 | Establish one reproducible pipeline from raw events to analytical marts | `python/src/run_sql_models.py` + `sql/` |
| 2 | Fix a single definition for each growth KPI | `docs/metric_dictionary.rst` |
| 3 | Quantify funnel drop-off at every onboarding step, overall and by channel | `mart_funnel` |
| 4 | Measure retention over time by signup cohort | `mart_cohort_retention` |
| 5 | Test the onboarding experiment statistically, with intervals and a p-value | `mart_experiment_results` + `analyze_experiment` |
| 6 | Score churn risk per paying account | `score_churn_risk` |
| 7 | Give non-technical stakeholders a self-serve dashboard | `streamlit_app/` |

## 4. Features and Capabilities

- **Reproducible synthetic data generator** — seeded NumPy generator that simulates a correlated funnel, so subscriptions, events and experiment assignments tell one consistent story instead of four unrelated random tables.
- **Dimensional modelling in SQL** — staging views plus four marts, including a `ROLLUP` funnel, a weekly cohort retention matrix, per-variant experiment activation, and a daily KPI spine.
- **Funnel analysis with segment filter** — five-step funnel with step rates and drop-off, filterable by acquisition channel.
- **Cohort retention heatmap** — 20 weekly cohorts × 13 weeks, with cohort sizes and retention colouring.
- **Rigorous A/B test** — two-proportion z-test, absolute and relative lift, 95% confidence intervals, and an explicit significance banner.
- **Churn scoring** — logistic regression over recency and engagement-depth features, with per-account churn probability.
- **Interactive dashboard** — four pages with cached loaders, KPI cards, trend lines and MRR tracking.
- **Documentation and tests** — Sphinx docs for the business problem, data dictionary, metric dictionary and executive summary, plus pytest coverage of the analysis functions and SQL mart invariants.

## 5. Technology Stack

| Layer | Tool | Role in this project |
| --- | --- | --- |
| Language | Python 3.11+ | Pipeline, analysis, dashboard |
| Data generation | NumPy | Seeded synthetic users, events, subscriptions, experiments |
| Dataframes / I/O | pandas, PyArrow | Transformations and Parquet reads/writes |
| Analytical SQL | DuckDB | Staging views and mart tables over Parquet, in-process |
| Statistics | statsmodels | Two-proportion z-test (`proportions_ztest`) |
| Machine learning | scikit-learn | StandardScaler + LogisticRegression for churn |
| Dashboard | Streamlit | Multi-page app |
| Visualisation | Plotly | Funnel, line, area, heatmap, bar-with-error-bars |
| Documentation | Sphinx + Furo | `docs/` reStructuredText site |
| Quality | pytest, ruff | Tests and linting |
| Build | hatchling, Makefile | Packaging and task shortcuts |

## 6. Architecture

<img src="docs/architecture.png" alt="Architecture: synthetic data, Parquet raw layer, DuckDB staging and marts, Python analysis, Streamlit dashboard, business insights" width="760">

The editable source of this diagram lives in [`docs/architecture.mmd`](docs/architecture.mmd). Every component shown exists in the repository:

- **Source** — `python/src/generate_data.py` writes four Parquet tables into `data/raw/`.
- **Staging** — `sql/staging/*.sql` create DuckDB views that trim, lower-case and cast the raw columns.
- **Marts** — `sql/marts/*.sql` create four tables, exported to `data/processed/*.parquet` by `run_sql_models.py`.
- **Analysis** — `python/src/analysis.py` reshapes the marts and adds the experiment test and churn model; `metrics.py` holds reusable formatting and rate helpers.
- **Presentation** — four Streamlit pages read the mart exports through cached loaders.

## 7. Dashboard Screenshots

All screenshots are captures of the dashboard running locally against the pipeline output described below — none are mock-ups.

**Executive summary** — KPI cards with day-over-day deltas, 30-day KPI trends, MRR area chart and churn risk counts.

<img src="screenshots/dashboard-kpis.png" alt="Executive summary page: activation rate, trial to paid, D30 retention, churn rate, MRR, KPI trends, churn risk distribution" width="900">

**Funnel analysis** — five-step conversion funnel, step-by-step rates and channel comparison.

<img src="screenshots/dashboard-analysis.png" alt="Funnel analysis page with conversion funnel and channel comparison" width="900">

**Cohort retention** — weekly retention heatmap with a cohort-count slider and cohort size table.

<img src="screenshots/dashboard-details.png" alt="Cohort retention heatmap for the first 20 weekly cohorts" width="900">

**Experimentation** — significance banner, control vs treatment activation, confidence intervals and full results table.

<img src="screenshots/dashboard-experimentation.png" alt="Experimentation page showing significant activation lift for onboarding_v2" width="900">

## 8. Dataset

**Source.** No external dataset is used. `python/src/generate_data.py` generates all records locally with `numpy.random.default_rng(42)`, so runs are reproducible byte-for-byte on the analytical outputs.

**Coverage.** Signups span 2024-01-01 to 2025-06-29 (546 daily rows in the growth mart).

| Table | Rows | Grain | Purpose |
| --- | --- | --- | --- |
| `dim_users` | 100,000 | one row per user | signup date, company size, industry, acquisition channel, plan |
| `fact_events` | 1,453,089 | one row per event | funnel steps, feature usage, device, session |
| `fact_subscriptions` | 100,000 | one row per user | trial start, paid start, cancel date, MRR |
| `fact_experiments` | 20,000 | one row per assignment | experiment name, variant, assignment timestamp |

**How the data is built to be realistic.** Users are pushed through the funnel step by step (`signup → workspace_created → invite_sent → first_project`) with fixed step probabilities, so activations are monotone by construction. Subscriptions are derived *from* funnel progress: only users who reached `first_project` can become paid, which keeps conversion and funnel metrics consistent. The `onboarding_v2` treatment group gets extra `workspace_created` events so the experiment carries a known lift instead of noise.

**Attribution.** All data is synthetic and contains no real people or companies. The generator, its seed and its probabilities are the full provenance — there is no upstream data licence to carry.

Small previews of each table are committed in [`data/sample/`](data/sample) for inspection without running the generator.

## 9. Data Processing Methodology

```
generate_data.py  →  data/raw/*.parquet        (Parquet, one file per table)
run_sql_models.py →  staging views             (clean, trim, cast, filter nulls)
                  →  mart tables               (aggregate, join, window)
                  →  data/processed/*.parquet  (exports consumed by analysis + app)
analysis.py       →  funnel table, cohort matrix, experiment stats, churn scores
streamlit_app     →  cached reads of the mart exports
```

1. **Generation.** Correlated simulation with a fixed seed; each table is written to Parquet and a 100-row CSV sample.
2. **Registration.** `run_sql_models.py` loads each Parquet file into an in-memory DuckDB table (`raw_*`).
3. **Staging.** One view per source table normalises strings with `LOWER(TRIM(...))`, casts timestamps and dates, filters null keys, and derives `subscription_status` from the date fields.
4. **Mart construction.** Marts are built in a fixed order because each depends only on staging views.
5. **Export.** Each mart is written with `COPY ... TO ... (FORMAT PARQUET)` into `data/processed/`, which is the contract between the warehouse layer and everything downstream.
6. **Analysis.** `analysis.py` consumes only the exports (plus the raw files for churn features), so the dashboard never re-implements business logic.

## 10. Exploratory Data Analysis

The exploratory views are the dashboard pages and the `analysis.py` CLI report, both of which run off the marts rather than ad-hoc notebooks:

- **Distribution of signups over time** — `mart_product_growth_daily` carries a daily date spine with new signups, activations, new paid, churned users and cumulative MRR, so gaps in signup volume are visible rather than hidden by sparse joins.
- **Funnel shape** — activation collapses from 100,000 signups to 15,674 paid users; the step table in the funnel page shows where.
- **Cohort shape over time** — retention settles rather than decays to zero: week 0 sits at 86–88%, week 1 at 64–69%, and from week 2 onward the curve plateaus around 37–39%.
- **Segment behaviour** — `mart_funnel` keeps a per-channel row alongside the `ROLLUP` total, so channel comparison is a slice, not a separate query.
- **Engagement depth** — churn features are built from events per user: days since last event, total events, distinct event types.

Run `.venv/Scripts/python -m python.src.analysis` (or `make analyze`) to print the funnel table, the first cohorts, the experiment result and the churn distribution to the terminal.

## 11. SQL Analysis

**Staging (`sql/staging/`).** Four views: `stg_users`, `stg_events`, `stg_subscriptions`, `stg_experiments`. Each normalises text, casts date/timestamp columns, drops rows with null keys, and — for subscriptions — derives a single `subscription_status` (`active`, `churned`, `trial`, `free`) so downstream models never re-derive that logic.

**Marts (`sql/marts/`).**

| Mart | Technique | Question answered |
| --- | --- | --- |
| `mart_funnel` | `MAX(CASE WHEN ...)` flag per step, `GROUP BY ROLLUP(acquisition_channel)` | How many users reach each step, overall *and* by channel, in one pass? |
| `mart_cohort_retention` | `DATE_TRUNC('week', ...)`, `DATEDIFF('week', ...)`, self-join to cohort sizes | What share of each signup cohort is still active *n* weeks later? |
| `mart_experiment_results` | Correlated `EXISTS` with a 7-day activation window | What is activation per variant, measured after assignment? |
| `mart_product_growth_daily` | `GENERATE_SERIES` date spine + five left-joined daily aggregates | What do activation, conversion, D30 retention, churn and MRR look like per day? |

Two modelling details worth calling out:

- The funnel uses `ROLLUP` so the grand total and the per-channel breakdown come from one query — no drift between "all users" and "sum of channels".
- The experiment mart counts activation only when `workspace_created` occurs between `assigned_ts` and `assigned_ts + INTERVAL 7 DAY`, which prevents pre-assignment activity from inflating the treatment rate.

## 12. Python Implementation

| Module | Responsibility |
| --- | --- |
| `python/src/generate_data.py` | Seeded generator for the four raw tables; enforces funnel monotonicity and subscription/funnel consistency |
| `python/src/run_sql_models.py` | Registers Parquet into DuckDB, executes staging then mart SQL in dependency order, exports marts to Parquet |
| `python/src/analysis.py` | `analyze_funnel`, `build_cohort_heatmap`, `analyze_experiment`, `score_churn_risk`; also a CLI report |
| `python/src/metrics.py` | `safe_rate`, `format_pct`, `format_currency`, `compute_rolling_avg` |
| `streamlit_app/app.py` | Dashboard entry point and page index |
| `streamlit_app/pages/*.py` | One file per dashboard page |
| `streamlit_app/utils/data_loader.py` | `@st.cache_data` loaders for the mart exports and churn scores |

`analyze_funnel` reads the `ROLLUP` row to build a step table with conversion rate, step rate and drop-off. `build_cohort_heatmap` pivots the long cohort mart into a cohort × week matrix labelled `W0…W12`. `analyze_experiment` extracts the control and treatment rows and returns a single-row result with rates, lifts, z-statistic, p-value and a significance flag. `score_churn_risk` builds event recency and depth features per user, labels churn from `cancel_date`, scales the features and fits a logistic regression.

## 13. Statistical Methods

**Two-proportion z-test (experiment).** Activation is compared between variants with `statsmodels.stats.proportion.proportions_ztest`, testing H₀: *p_treatment = p_control* at α = 0.05. The dashboard additionally reports a 95% confidence interval half-width for each variant's proportion, `1.96 × √(p(1−p)/n)`, and plots it as error bars.

**Churn model.** Logistic regression (`LogisticRegression(random_state=42, max_iter=500)`) on three standardised features — `days_since_last_event`, `total_events`, `distinct_events` — fitted on paid users with `is_churned` from `cancel_date`. Output is a per-user probability, binned into `low` (< 0.30), `medium` (0.30–0.60) and `high` (> 0.60) risk tiers.

**Rate handling.** All rate helpers guard against zero denominators (`safe_rate`, `NULLIF` in SQL), so empty days produce nulls rather than infinities or crashes.

## 14. Dashboard Functionality

| Page | Contents | Controls |
| --- | --- | --- |
| Entry point | Project description and page index | — |
| Executive Summary | Five KPI cards with deltas, 30-day multi-KPI trend, MRR area chart, churn risk counters | — |
| Funnel Analysis | Plotly funnel with value + percent-of-initial labels, step metrics with step rate and drop-off, channel comparison bar chart | Acquisition channel selector |
| Cohort Retention | Retention heatmap (percent labels, Blues scale), cohort size table | Number-of-cohorts slider (5 – 78) |
| Experimentation | Significance banner, control/treatment/lift metrics, bar chart with 95% CI error bars, full results table | — |

Data is read through `@st.cache_data` loaders, so switching pages does not re-read Parquet. The dashboard starts with `make app` on `127.0.0.1:8501`.

## 15. Key Findings

All figures below are from a full `make pipeline` run at seed `42`.

| Finding | Result |
| --- | --- |
| Overall signup → paid conversion | **15.7%** — 15,674 of 100,000 signups |
| Largest drop-off | **project → paid: 52.9% drop-off** (33,264 → 15,674). The onboarding steps themselves are healthier: 27.6%, 33.2% and 31.2% drop-off |
| Activation (workspace created) | 72,426 users (72.4% of signups) |
| Invite → project | 68.8% step rate — the onboarding step that most needs product work after monetisation |
| Cohort retention shape | 86–88% in week 0, 64–69% in week 1, then a plateau of ~37–39% from week 2 onward |
| Onboarding experiment | Control **67.3%** (n = 10,095) vs treatment **70.5%** (n = 9,905); absolute lift **+3.19pp**, relative **+4.74%**, z = 4.868, **p ≈ 1.0 × 10⁻⁶** → statistically significant |
| Conversion by channel | Flat across channels: paid_search 15.8%, referral 15.7%, organic 15.6%, partner 15.5% — channel is *not* a meaningful conversion lever in this dataset |
| Churn risk | Mean predicted churn probability 0.163 for paid users; 2,559 subscriptions have a cancellation date |
| End-of-window MRR | ~$1.05M on 2025-06-29 |

The flat channel result is worth stating plainly: an earlier prose summary claimed referral converted best, but the modelled data does not support it, and the documentation in `docs/executive_summary.rst` has been corrected to match the output.

## 16. Installation

**Requirements.** Python 3.11 or newer (developed and verified on 3.13 and 3.14), plus `make` if you want the shortcuts. No database server, no API keys, no cloud account.

```bash
git clone https://github.com/shreya-0417/SaaS-Product-User-Behaviour-Analytics.git
cd SaaS-Product-User-Behaviour-Analytics

python -m venv .venv
source .venv/bin/activate        # macOS / Linux
.venv\Scripts\activate           # Windows
```

Install dependencies — pick the profile you need:

```bash
pip install -e .                    # core pipeline only
pip install -e ".[dev]"             # + pytest, ruff, mypy
pip install -e ".[streamlit]"       # + dashboard
pip install -e ".[dev,streamlit,docs]"   # everything
```

The `Makefile` uses whatever interpreter is active, so the same targets work inside a virtualenv or a pyenv environment. Override with `make test PYTHON=/path/to/python` if needed.

## 17. Execution

Run the whole pipeline, then the dashboard:

```bash
make pipeline     # generate data → build SQL marts → run analysis report
make app          # http://127.0.0.1:8501
```

Or step by step, with or without `make`:

```bash
python -m python.src.generate_data    # writes data/raw/*.parquet   (~3 min)
python -m python.src.run_sql_models   # writes data/processed/*.parquet
python -m python.src.analysis         # prints funnel, cohorts, A/B test, churn tiers
python -m streamlit run streamlit_app/app.py --server.port 8501
```

Other targets:

| Command | Effect |
| --- | --- |
| `make test` | Run the pytest suite |
| `make lint` / `make fmt` | `ruff check .` / `ruff format .` |
| `make docs` | Live-reloading Sphinx docs on port 8000 |
| `make docs-build` | One-shot HTML build into `docs/_build/html` |
| `make clean` | Delete generated Parquet files |
| `make help` | List all targets |

`make app` binds to `127.0.0.1` by default; pass `PORT=8502` to change the port. Generated data lives in `data/raw/` and `data/processed/`, both ignored by Git — regenerate them on any machine rather than committing them.

## 18. Repository Structure

```
SaaS-Product-User-Behaviour-Analytics/
├── README.md                    # this document
├── LICENSE                      # MIT
├── CONTRIBUTING.md              # how to contribute
├── CODE_OF_CONDUCT.md
├── CHANGELOG.md
├── Makefile                     # portable task runner
├── pyproject.toml               # dependencies, ruff, pytest config
├── .python-version              # documented Python version
├── .env.example                 # optional local overrides (no secrets needed)
│
├── data/
│   ├── raw/                     # generated Parquet (gitignored)
│   ├── processed/               # mart exports (gitignored)
│   └── sample/                  # 100-row CSV previews of each raw table
│
├── sql/
│   ├── staging/                 # stg_users, stg_events, stg_subscriptions, stg_experiments
│   └── marts/                   # mart_funnel, mart_cohort_retention,
│                                # mart_experiment_results, mart_product_growth_daily
│
├── python/
│   └── src/
│       ├── generate_data.py     # seeded synthetic data generator
│       ├── run_sql_models.py    # DuckDB runner + Parquet export
│       ├── analysis.py          # funnel, cohort, A/B test, churn scoring, CLI
│       └── metrics.py           # KPI helpers
│
├── streamlit_app/
│   ├── app.py                   # entry point
│   ├── pages/                   # 01_executive_summary, 02_funnel, 03_cohorts, 04_experimentation
│   └── utils/data_loader.py     # cached loaders
│
├── screenshots/                 # dashboard captures used in this README
├── docs/                        # Sphinx site + architecture source and render
├── tests/                       # analysis + SQL pipeline tests
└── .github/                     # CI workflow, issue and PR templates
```

## 19. Dependencies

Core (`pyproject.toml` → `dependencies`):

| Package | Constraint | Used for |
| --- | --- | --- |
| pandas | ≥ 2.2 | Dataframes throughout |
| numpy | ≥ 2.0 | Generator randomness, array maths |
| duckdb | ≥ 1.0 | SQL engine over Parquet |
| pyarrow | ≥ 16.0 | Parquet engine |
| statsmodels | ≥ 0.14 | Two-proportion z-test |
| scikit-learn | ≥ 1.5 | Scaling + logistic regression |

Optional extras: `streamlit` + `plotly` (dashboard), `pytest` + `pytest-cov` + `ruff` + `mypy` (dev), `sphinx` + `furo` + `myst-parser` + `sphinx-copybutton` + `sphinx-autobuild` (docs).

Verified locally on Python 3.14 with pandas 3.1, NumPy 2.5, DuckDB 2.0, PyArrow 26.0, statsmodels 0.15, scikit-learn 1.9, Streamlit 1.67 and Plotly 7.2.

## 20. Testing

```bash
make test        # or: python -m pytest
```

- `tests/test_analysis.py` — unit tests for `analyze_funnel`, `build_cohort_heatmap` and `analyze_experiment` against small in-memory fixtures (monotonicity, drop-off/step-rate complement, significance behaviour on equal rates).
- `tests/test_sql_pipeline.py` — integration tests that build the real staging views and marts in DuckDB and assert invariants: a single `ROLLUP` row, funnel counts monotonically decreasing, retention rates within [0, 1], exactly two experiment variants, non-negative MRR, ordered dates.
- `tests/test_generate_data.py`, `tests/test_metrics.py` — generator helpers and KPI helpers.

Tests that need generated data skip themselves with an explanatory message when `data/raw/` is empty. CI (`.github/workflows/ci.yml`) runs generation, the SQL build, the analysis report, `ruff check` and `pytest` on Python 3.11 and 3.13.

## 21. Limitations

- **Synthetic data.** Every number describes a simulation, not a real company. The generator's own probabilities (72% workspace creation, 67% invite, 69% first project) shape the results, so this is a demonstration of method and engineering, not market insight.
- **Churn tiers collapse.** With the current generator, predicted churn probabilities cluster around 0.16, so all paid users fall in the `low` tier and the dashboard shows 0 medium / 0 high. The pipeline and model are correct; the synthetic churn signal is simply too weak to populate the upper bins. The bins would need recalibration (or a real, imbalanced churn dataset) before the tiering is decision-useful.
- **Channel conversion is flat.** Because channel assignment is independent of funnel progression in the generator, conversion differences between channels are noise (~±0.2pp). Do not read the channel bar chart as a strategic finding.
- **Single experiment, one metric.** The A/B analysis covers `onboarding_v2` with activation as its only metric; there is no multiple-testing correction because there is only one test.
- **No incremental/warehouse deployment.** DuckDB runs in-process and marts are re-exported every run. There is no orchestration, scheduling, incremental logic, or data-quality framework.
- **Churn model is unvalidated.** It is fitted and scored on the same rows, with no train/test split, cross-validation or calibration, so its probabilities are illustrative only.
- **Dashboard is read-only and local.** No authentication, no persistence, no user-level access control; it is a local analysis tool, not a hosted product.

## 22. Future Enhancements

- Validate the churn model properly: time-based train/test split, ROC-AUC / precision-recall, calibration curve, and recalibrated risk thresholds that actually separate tiers.
- Add a revenue-side mart (expansion, contraction, net revenue retention) alongside the current MRR rollup.
- Introduce funnel step timings (time-to-activate) and segment the funnel by company size and industry, not only channel.
- Add multiple experiments with a shared analysis surface and correction for multiple comparisons.
- Move the marts to dbt (or SQLMesh) with tests and incremental models, keeping DuckDB as the local engine.
- Add data-quality checks (uniqueness, referential integrity, freshness) as pipeline assertions.
- Package the dashboard for deployment (Streamlit Community Cloud or a container) with read-only access.

## 23. Credits and Acknowledgements

- **Original implementation and dataset design:** Vijaya Supreetha Gurrala — the pipeline, marts, analysis functions, tests and Sphinx documentation in this repository are the original author's work, preserved here.
- **This repository** is a migration and re-presentation of that work: it rebranded the project, rewrote this README, added dashboard screenshots, the architecture diagram, CI and contribution/issue templates, made the build portable across platforms, and corrected the channel-conversion claim in the docs. It does not claim independent authorship of the analytical implementation.
- **Built with** DuckDB, pandas, NumPy, statsmodels, scikit-learn, Streamlit, Plotly, Sphinx and Furo.

## 24. Licence

Released under the [MIT License](LICENSE). The upstream copyright notice — `Copyright (c) 2026 Supreetha Gurrala` — is retained unchanged, as MIT requires, and the same terms apply to this rebranded repository.

- [Licence and attribution audit](docs/licence-and-attribution.md) — what was inherited, what changed, and why the notice was preserved.
- [Verification report](docs/verification-report.md) — how the results and screenshots in this README were produced and checked.
