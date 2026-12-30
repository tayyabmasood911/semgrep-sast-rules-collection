SHELL := /usr/bin/env bash

.PHONY: help validate lint test semgrep-test clean

help:
	@echo "Available commands:"
	@echo "  make validate      - Validate rule YAML schemas via Python"
	@echo "  make lint          - Run Python and shell syntax checks"
	@echo "  make test          - Execute automated test suite"
	@echo "  make semgrep-test  - Run semgrep --validate and --test (requires semgrep CLI)"
	@echo "  make clean         - Clean temporary Python cache files"

validate:
	python3 scripts/verify_rules.py

lint:
	python3 -m py_compile scripts/verify_rules.py tests/test_validation.py
	bash -n scripts/healthcheck.sh

test:
	python3 -m pytest -v tests/test_validation.py

semgrep-test:
	semgrep --validate --config rules/
	semgrep --test --config rules/python/python-sql-injection.yml tests/samples/python/sql_injection.py
	semgrep --test --config rules/python/python-command-injection.yml tests/samples/python/command_injection.py
	semgrep --test --config rules/python/python-insecure-deserialization.yml tests/samples/python/deserialization.py
	semgrep --test --config rules/go/go-sql-injection.yml tests/samples/go/sql_injection.go
	semgrep --test --config rules/go/go-command-injection.yml tests/samples/go/command_injection.go
	semgrep --test --config rules/go/go-weak-crypto.yml tests/samples/go/weak_crypto.go
	semgrep --test --config rules/docker/ tests/samples/docker/Dockerfile.bad
	semgrep --test --config rules/docker/ tests/samples/docker/Dockerfile.good
	semgrep --test --config rules/terraform/ tests/samples/terraform/main.tf
	semgrep --test --config rules/secrets/jwt-hardcoded-secret.yml tests/samples/secrets/jwt_secret.py

clean:
	find . -type f -name "*.pyc" -delete
	find . -type d -name "__pycache__" -exec rm -rf {} +
