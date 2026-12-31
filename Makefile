PYTHON ?= python
SPHINXBUILD ?= $(PYTHON) -m sphinx
DOCS_SRC := doc/sphinxdocs/source
DOCS_OUT := doc/sphinxdocs/build/html

.PHONY: all docs links linkcheck check clean help package test

all: docs check

docs:
	$(SPHINXBUILD) -q -b html $(DOCS_SRC) $(DOCS_OUT)
	$(PYTHON) -c "open('$(DOCS_OUT)/.nojekyll', 'w').close()"

links linkcheck:
	$(SPHINXBUILD) -q -b linkcheck $(DOCS_SRC) doc/sphinxdocs/build/linkcheck

check: docs
	@test -s $(DOCS_OUT)/index.html || (echo "Missing built docs index"; exit 1)
	@echo "Docs check passed."

# The Python package and the test suite still use Python 2 syntax
# (print statements, old except syntax, basestring, etc.). They need a
# Python 3 port before they can build or run on the current toolchain.
package:
	@echo "Blocked: fwrap is Python 2-only; package build needs a Python 3 port." >&2
	@exit 1

test:
	@echo "Blocked: fwrap tests use Python 2 syntax; a Python 3 port is needed." >&2
	@exit 1

clean:
	rm -rf doc/sphinxdocs/build dist build *.egg-info .pytest_cache

help:
	@echo "make all / make docs  - build Sphinx HTML docs"
	@echo "make check            - build docs and verify output"
	@echo "make links            - run Sphinx linkcheck"
	@echo "make clean            - remove docs/build output"
	@echo "package and test are blocked until fwrap is ported to Python 3"
