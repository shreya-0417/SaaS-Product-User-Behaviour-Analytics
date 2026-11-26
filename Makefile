# =============================================================================
# SaaS Product & User Behaviour Analytics — build targets
#
# Portable across platforms: every tool is invoked through the interpreter that
# runs the project, so a plain virtualenv works as well as pyenv.
#
#   python -m venv .venv
#   .venv/Scripts/activate          # Windows
#   source .venv/bin/activate       # macOS / Linux
#   pip install -e ".[dev,streamlit,docs]"
#
# Override the interpreter when needed:  make test PYTHON=/path/to/python
# =============================================================================

PYTHON   ?= python
PIP      := $(PYTHON) -m pip
PYTEST   := $(PYTHON) -m pytest
RUFF     := $(PYTHON) -m ruff
STREAMLIT:= $(PYTHON) -m streamlit
SPHINX   := $(PYTHON) -m sphinx
AUTOBUILD:= $(PYTHON) -m sphinx_autobuild
PORT     ?= 8501

.PHONY: help _check-env install all-env generate transform analyze pipeline \
        app docs docs-build docs-clean test lint fmt clean

# -----------------------------------------------------------------------------
# Help
# -----------------------------------------------------------------------------

help: ## Show this help
	@grep -E '^[a-zA-Z_-]+:.*?## .*$$' $(MAKEFILE_LIST) | grep -v '^_' | sort | awk 'BEGIN {FS = ":.*?## "}; {printf "  \033[36m%-12s\033[0m %s\n", $$1, $$2}'

# -----------------------------------------------------------------------------
# Environment guardrail
# -----------------------------------------------------------------------------

_check-env:
	@$(PYTHON) -c "import sys; sys.exit(0 if sys.version_info >= (3, 11) else 1)" || { \
		echo "ERROR: Python 3.11 or newer is required."; \
		echo "       Current interpreter: $$($(PYTHON) -V 2>&1)"; \
		exit 1; \
	}

# -----------------------------------------------------------------------------
# Bootstrap
# -----------------------------------------------------------------------------

install: _check-env ## Install core + dev dependencies
	$(PIP) install -e ".[dev]"

all-env: _check-env ## Install ALL extras (dev + streamlit + docs) -- one-shot bootstrap
	$(PIP) install --upgrade pip
	$(PIP) install -e ".[dev,streamlit,docs]"
	@echo
	@echo "Environment ready. Next steps:"
	@echo "  make pipeline   # generate data, build SQL marts, run analysis"
	@echo "  make app        # start the Streamlit dashboard"
	@echo "  make docs       # browse the project documentation"

# -----------------------------------------------------------------------------
# Data pipeline
# -----------------------------------------------------------------------------

generate: _check-env ## Generate synthetic SaaS data into data/raw/
	$(PYTHON) -m python.src.generate_data

transform: _check-env ## Run DuckDB SQL staging + marts, output to data/processed/
	$(PYTHON) -m python.src.run_sql_models

analyze: _check-env ## Run Python analysis (funnel, cohort, A/B test, churn scoring)
	$(PYTHON) -m python.src.analysis

pipeline: generate transform analyze ## Full pipeline: generate + transform + analyze

# -----------------------------------------------------------------------------
# Streamlit dashboard
# -----------------------------------------------------------------------------

app: _check-env ## Start the Streamlit dashboard (default port 8501)
	$(STREAMLIT) run streamlit_app/app.py --server.port $(PORT) --server.address 127.0.0.1

# -----------------------------------------------------------------------------
# Documentation (Sphinx)
# -----------------------------------------------------------------------------

docs: _check-env ## Build and serve docs with live reload (port 8000)
	$(AUTOBUILD) docs docs/_build/html --port 8000 --open-browser

docs-build: _check-env ## One-shot build of docs to docs/_build/html
	$(SPHINX) -b html docs docs/_build/html

docs-clean: ## Remove generated documentation artifacts
	rm -rf docs/_build

# -----------------------------------------------------------------------------
# Quality
# -----------------------------------------------------------------------------

test: _check-env ## Run pytest
	$(PYTEST)

lint: _check-env ## Lint with ruff
	$(RUFF) check .

fmt: _check-env ## Format with ruff
	$(RUFF) format .

# -----------------------------------------------------------------------------
# Cleanup
# -----------------------------------------------------------------------------

clean: ## Remove generated data files
	rm -rf data/raw/*.parquet data/processed/*.parquet
