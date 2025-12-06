# Makefile

.PHONY: setup

up:
	docker compose up

build:
	docker compose build
	
setup:
	if [ ! -f .env ]; then cp .env.local .env; fi
	if [ ! -f ./src/.env ]; then cp ./src/.env.local ./src/.env; fi
	docker compose up --build
