.PHONY: help install format lint typecheck test ci clean

help:
	@echo "Vino Drafter Agent - Development Commands"
	@echo ""
	@echo "  make install      Install deps (uv sync --dev)"
	@echo "  make format       Format code with ruff"
	@echo "  make lint         Lint with ruff"
	@echo "  make typecheck    Type check with mypy"
	@echo "  make test         Run tests with pytest"
	@echo "  make ci           Run full CI locally"
	@echo "  make clean        Remove build artifacts and caches"

install:
	uv sync --dev

format:
	uv run ruff format src tests

lint:
	uv run ruff check src tests

typecheck:
	uv run mypy src tests

test:
	uv run pytest -v --cov=src/vino_drafter --cov-report=term-missing

ci: format-check lint typecheck test
	@echo "✅ Local CI passed"

format-check:
	uv run ruff format --check src tests

clean:
	rm -rf .ruff_cache .mypy_cache .pytest_cache htmlcov .coverage dist build
	find . -type d -name "__pycache__" -exec rm -rf {} + 2>/dev/null || true
	find . -type f -name "*.pyc" -delete
