.PHONY: help up shell down clean rebuild print-ids

COMPOSE ?= docker compose
SERVICE ?= buildenv

help:
	@echo "Targets:" && \
	 echo "  up        Build and start the container in background" && \
	 echo "  shell     Open a bash shell in the running container (or run a one-off)" && \
	 echo "  down      Stop and remove the container" && \
	 echo "  clean     Remove the container" && \
	 echo "  rebuild   Force rebuild the image without cache" && \
	 echo "  print-ids Show suggested BUILDER_UID/GID from host"

up:
	$(COMPOSE) up -d --build $(SERVICE)

shell:
	@$(COMPOSE) exec $(SERVICE) bash 2>/dev/null || $(COMPOSE) run --rm $(SERVICE) bash

down:
	$(COMPOSE) down

clean:
	$(COMPOSE) down --rmi all

rebuild:
	$(COMPOSE) build --no-cache $(SERVICE)

print-ids:
	@echo BUILDER_UID=$(shell id -u)
	@echo BUILDER_GID=$(shell id -g)
