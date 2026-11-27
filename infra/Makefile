.PHONY: help install dev build verify docker-up docker-down db-validate db-migrate analytics-test

help:
	@echo "CareOS production targets"
	@echo "  install       Install JavaScript dependencies with npm"
	@echo "  dev           Start local preview on :3000"
	@echo "  build         Build static frontend into dist/"
	@echo "  verify        Run typecheck, DB validation, analytics checks and tests"
	@echo "  docker-up     Start api + frontend + analytics containers"
	@echo "  docker-down   Stop containers"
	@echo "  db-validate   Validate the JSON database"
	@echo "  db-migrate    Export JSON database to PostgreSQL seed SQL"
	@echo "  analytics-test Run Python analytics unit tests"

install:
	npm install

dev:
	npm run dev

build:
	npm run build

verify:
	npm run check

docker-up:
	docker compose -f infra/docker-compose.yml up --build -d

docker-down:
	docker compose -f infra/docker-compose.yml down

db-validate:
	npm run db:validate

db-migrate:
	npm run db:migrate

analytics-test:
	npm run analytics:test
