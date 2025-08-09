GUILE_LOAD_PATH := module

.PHONY: all build test fmt lint examples

all: build

build:
	@echo "Compiling modules..."
	@find module -name '*.scm' -print0 | xargs -0 -n1 -I{} guild compile -L module {}

test:
	@echo "Running tests..."
	@GUILE_LOAD_PATH=$(GUILE_LOAD_PATH) guile -L module tests/run.scm

fmt:
	@scripts/format

lint:
	@scripts/lint

examples:
	@GUILE_LOAD_PATH=$(GUILE_LOAD_PATH) guile -L module examples/basic.scm || true

