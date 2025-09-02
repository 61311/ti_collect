.PHONY: setup dev lint fmt test clean run

setup:
	python -m venv .venv && . .venv/bin/activate && pip install -U pip && pip install -e .

dev:
	. .venv/bin/activate && pip install -U ruff pytest

lint:
	. .venv/bin/activate && ruff check src tests

fmt:
	. .venv/bin/activate && ruff format src tests

test:
	. .venv/bin/activate && pytest -q

clean:
	rm -rf data/cache/* __pycache__ .pytest_cache .ruff_cache

run:
	. .venv/bin/activate && ti-collect --help
