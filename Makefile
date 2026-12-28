.PHONY: setup download-data validate-data figures test docs publish serve clean

PYTHON ?= python3
MKDOCS ?= mkdocs
GMT_BIN ?= gmt

setup:
	@echo "GMT version: $$($(GMT_BIN) --version)"
	@echo "Python: $$($(PYTHON) --version)"
	@echo "MkDocs: $$($(MKDOCS) --version)"

download-data:
	$(PYTHON) data_acquisition/fetch_core_datasets.py

validate-data:
	$(PYTHON) data_processing/normalize_core_datasets.py
	$(PYTHON) data_processing/compute_gnss_strain_and_euler.py

figures:
	bash scripts/run_all_examples.sh

test:
	$(PYTHON) -m pytest -q tests/

docs:
	$(MKDOCS) build --strict

publish:
	bash scripts/push_gmt_farsi.sh --update-pr-and-pages

serve:
	$(MKDOCS) serve -a 127.0.0.1:8000

clean:
	rm -rf site/
