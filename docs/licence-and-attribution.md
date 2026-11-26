# Licence and Attribution Audit

This document records what was inherited, what was changed, and why the current
arrangement satisfies the original licence. It covers the migration of the
project into the repository
[`shreya-0417/SaaS-Product-User-Behaviour-Analytics`](https://github.com/shreya-0417/SaaS-Product-User-Behaviour-Analytics).

## 1. Upstream licence

| Item | Value |
| --- | --- |
| Licence | MIT |
| Copyright line | `Copyright (c) 2026 Supreetha Gurrala` |
| Upstream source | Original "SaaS Growth Intelligence Platform" repository |
| Redistribution permitted | Yes — MIT allows use, copy, modification, merge, publish, distribute, sublicense and sale, conditioned on retaining the copyright notice and permission notice |

## 2. What was preserved

- `LICENSE` is **unchanged**, including the original copyright holder line. MIT
  requires the notice to travel with every copy or substantial portion of the
  software, so it was not rewritten, relicensed or replaced.
- All analytical source code: the synthetic data generator, DuckDB staging and
  mart SQL, the analysis functions, the Streamlit pages, the test suite and the
  Sphinx documentation.
- The dataset design and its stated limitation: the data is synthetic and the
  generator's probabilities are part of the method.
- The upstream author's name in `pyproject.toml` (`authors`) and in
  `docs/conf.py` (`author`, `copyright`).

## 3. What was changed

| Area | Change | Reason |
| --- | --- | --- |
| Project name | "SaaS Growth Intelligence Platform" → "SaaS Product & User Behaviour Analytics" | Portfolio rebranding, requested by the repository owner |
| Readme | Full rewrite with architecture, screenshots, methodology, verified results, limitations | Presentation |
| Dashboard titles | `st.set_page_config` / `st.title` strings updated | Branding consistency |
| Sphinx config | `project`, `html_title` updated; copyright **retained** | Branding consistency |
| `Makefile` | Rewritten to use the active interpreter and `python -m …` invocations | The original resolved tools through a single machine-specific pyenv virtualenv path and did not work on Windows |
| `pyproject.toml` | `requires-python` relaxed to `>=3.11`; unused `Faker` dependency removed; package renamed | Installability on current Python releases; dependency accuracy |
| `.python-version` | pyenv virtualenv name replaced with `3.13.3` | The old value (`saas_env`) referred to one developer's local environment |
| `python/src/analysis.py` | CLI banner and section headers converted from Unicode box-drawing characters to ASCII | The Unicode output raised `UnicodeEncodeError` on Windows cp1252 consoles |
| `docs/executive_summary.rst` | Channel-conversion claim corrected; monetisation drop-off and churn-tier limitation stated | The generated data does not support "referral converts best" |
| Added | Screenshots, architecture diagram, CI workflow, contribution files, changelog | Professional repository presentation |

No analytical logic, KPI definition or mart query was altered. The numerical
results in the README come from running the inherited pipeline unchanged.

## 4. Authorship statement

The analytical implementation and dataset design are the work of the original
author, Vijaya Supreetha Gurrala. This repository is a migration, rebranding and
presentation effort. The Git history of this repository starts at the migration
commit; the upstream repository's commit history was intentionally **not**
copied, so no inherited contribution is presented as newly authored work.
Attribution to the original author is carried in the `LICENSE`, in
`pyproject.toml`, in `docs/conf.py`, and in the Credits section of the README.

## 5. Third-party assets

| Asset | Origin | Licence |
| --- | --- | --- |
| Dashboard screenshots (`screenshots/*.png`) | Captured from this project's own Streamlit app | Same as project (MIT) |
| Architecture diagram (`docs/architecture.mmd`, `docs/architecture.png`) | Authored for this repository, rendered with Mermaid | Same as project (MIT) |
| Data (`data/raw`, `data/processed`, `data/sample`) | Generated locally by `python/src/generate_data.py` | Same as project (MIT); contains no real personal data |
| Python dependencies | PyPI packages | Their own licences (BSD/Apache/MIT); no code vendored |

## 6. Compliance checklist

- [x] Original copyright notice retained verbatim in `LICENSE`.
- [x] MIT conditions satisfied: notice included with copies, no warranty added.
- [x] No upstream notice removed or obscured.
- [x] No claim of independent authorship of inherited implementation.
- [x] Upstream history not copied or republished as original work.
- [x] No secrets, credentials or personal data in the repository.
- [x] Synthetic data provenance documented (generator + seed).
