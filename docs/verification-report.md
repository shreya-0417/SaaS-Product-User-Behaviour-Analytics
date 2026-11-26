# Verification Report

Date: 2026-11-26
Environment: Windows 11, Python 3.14.8, fresh `.venv`, packages installed from
`pyproject.toml` extras (`dev`, `streamlit`).

## Pipeline

| Step | Command | Result |
| --- | --- | --- |
| Data generation | `python -m python.src.generate_data` | Pass — `dim_users` 100,000 · `fact_events` 1,453,089 · `fact_experiments` 20,000 · `fact_subscriptions` 100,000 |
| Staging + marts | `python -m python.src.run_sql_models` | Pass — 4 staging views, 4 marts exported (`mart_funnel` 5, `mart_cohort_retention` 1,014, `mart_experiment_results` 2, `mart_product_growth_daily` 546 rows) |
| Analysis report | `python -m python.src.analysis` | Pass — funnel, cohort, A/B and churn sections printed (after the ASCII-output fix for Windows consoles) |
| Dashboard | `streamlit run streamlit_app/app.py` | Pass — HTTP 200 on `http://127.0.0.1:8501`, all four pages render |

## Tests

`python -m pytest` — see the command output recorded alongside the release; the
suite covers the analysis functions and the SQL mart invariants. Tests that
require `data/raw/` skip when the pipeline has not been run.

`ruff check .` — clean.

## Assets

| Asset | Verification |
| --- | --- |
| `screenshots/dashboard-overview.png` | 1440 × 708 — entry page of the running app |
| `screenshots/dashboard-kpis.png` | 1440 × 1707 — executive summary, KPI cards and trends |
| `screenshots/dashboard-analysis.png` | 1440 × 1699 — funnel chart, step rates, channel comparison |
| `screenshots/dashboard-details.png` | 1440 × 1579 — cohort retention heatmap |
| `screenshots/dashboard-experimentation.png` | 1440 × 1171 — A/B test result and confidence intervals |
| `docs/architecture.png` | 1011 × 2602 — rendered from `docs/architecture.mmd`; every node maps to a file in the repository |

Screenshots were captured from the locally running Streamlit app against the
pipeline output described above. No dashboard image is a mock-up or a
hand-drawn reconstruction.

## Results cited in the README

| Claim | Source |
| --- | --- |
| 15.7% signup → paid (15,674 / 100,000) | `mart_funnel` ROLLUP row |
| 72.4% activation, 48.4% invite, 33.3% first project | `mart_funnel` ROLLUP row |
| Step drop-offs 27.6% / 33.2% / 31.2% / 52.9% | `analyze_funnel` output |
| Cohort 86–88% (W0), 64–69% (W1), ~37–39% plateau | `build_cohort_heatmap` output |
| Control 67.27% (n=10,095) vs treatment 70.46% (n=9,905), z=4.868, p≈1.0e-6 | `analyze_experiment` output |
| Channel conversion spread 15.5–15.8% | `mart_funnel` channel rows |
| Mean churn probability 0.163; all users in low tier | `score_churn_risk` output |
| MRR ≈ $1.05M on 2025-06-29 | `mart_product_growth_daily` last row |

## Repository checks

- [x] No secrets or credentials committed; `.env` ignored, `.env.example` contains no values.
- [x] `data/raw` and `data/processed` ignored; sample CSVs committed for inspection.
- [x] All README image paths resolve inside the repository.
- [x] Original `LICENSE` retained unchanged.
- [x] Documentation links (`docs/`, `screenshots/`, `LICENSE`, `CONTRIBUTING.md`) exist.
