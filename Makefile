.DEFAULT_GOAL := help
.PHONY: help doctor setup check backup syntax dataset test
PYTHON ?= .venv/bin/python

help:
	@echo 'Targets: help doctor setup check backup syntax dataset test'
	@echo 'Run make setup once, then make check (syntax test).'
	@echo 'backup saves committed Git history only, outside this checkout.'

doctor:
	@for tool in git python3; do command -v "$$tool" || exit 1; done

setup: doctor
	python3 -m venv .venv
	.venv/bin/python -m pip install pandas scikit-learn joblib

check: syntax test
	git diff --cached --check

backup:
	@set -eu; umask 077; dir=$$(mktemp -d "$$HOME/$$(basename "$$PWD")-backup.XXXXXXXX"); \
	git bundle create "$$dir/history.bundle" HEAD --branches --tags; \
	git bundle verify "$$dir/history.bundle" >/dev/null; \
	echo "Committed history saved to $$dir/history.bundle"

syntax:
	"$(PYTHON)" -m compileall -q src

dataset:
	"$(PYTHON)" -c "import csv; f=open('data/churn.csv', encoding='utf-8-sig'); rows=csv.DictReader(f); assert 'customerID' in rows.fieldnames and {r['Churn'] for r in rows} == {'Yes', 'No'}, 'Check customerID and Churn labels'"

test:
	"$(PYTHON)" -c "import ast,pathlib; tree=ast.parse(pathlib.Path('src/train.py').read_text()); missing={'data/churn.csv', 'models/model.pkl'} - {n.value for n in ast.walk(tree) if isinstance(n,ast.Constant)}; assert not missing, missing"
