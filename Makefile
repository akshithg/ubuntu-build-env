.PHONY: up shell down clean

COMPOSE ?= docker compose
SERVICE ?= buildenv

up:
	@mkdir -p src build out
	$(COMPOSE) up -d --build $(SERVICE)

shell:
	@$(COMPOSE) exec $(SERVICE) bash 2>/dev/null || $(COMPOSE) run --rm $(SERVICE) bash

down:
	$(COMPOSE) down

clean:
	rm -rf build out
