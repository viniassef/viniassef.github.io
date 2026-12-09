PYTHON ?= python3
HOST ?= 127.0.0.1
PORT ?= 8000

.PHONY: help serve

help: ## Show this help
	@awk 'BEGIN {FS = ":.*##"; print "Usage: make <target>"; print ""; print "Targets:"} /^[a-z-]+:.*##/ {printf "  %-8s %s\n", $$1, $$2}' $(MAKEFILE_LIST)

serve: ## Serve the site locally
	$(PYTHON) -m http.server $(PORT) --bind $(HOST)
