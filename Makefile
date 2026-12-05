.PHONY: setup lint test ingest validate warehouse rebuild clean

PYTHON ?= python3
UV ?= uv

setup:
	$(UV) sync --frozen

lint:
	$(UV) run ruff check src tests
	$(UV) run ruff format --check src tests

test:
	$(UV) run pytest -v --tb=short

ingest:
	$(UV) run python -m fleetsense.ingest --month $${MONTH:-2025-01}

validate:
	$(UV) run python -m fleetsense.validate --month $${MONTH:-2025-01}

warehouse:
	$(UV) run python -m fleetsense.warehouse --month $${MONTH:-2025-01}

rebuild: ingest validate warehouse
	@echo "End-to-end rebuild complete."

clean:
	rm -rf data/processed/*.parquet data/warehouse/*.duckdb .pytest_cache .ruff_cache
