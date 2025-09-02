.PHONY: setup lint fmt test clean run

setup:
	python -m venv .venv && . .venv/bin/activate && pip install -U pip && pip install -e .

lint:
	ruff check src tests

fmt:
	ruff format src tests

test:
	pytest -q

clean:
	rm -rf data/cache/* __pycache__ .pytest_cache

run:
	python -m cti_harvester.cli --help
