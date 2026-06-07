.PHONY: install dev-bot dev-panel build db-push db-seed docker-build docker-run help

## Install all dependencies
install:
	pnpm install

## Run the bot + API server (development)
dev-bot:
	pnpm --filter @workspace/api-server run dev

## Run the admin panel (development)
dev-panel:
	pnpm --filter @workspace/admin-panel run dev

## Build everything
build:
	pnpm --filter @workspace/api-server run build
	pnpm --filter @workspace/admin-panel run build

## Push database schema to PostgreSQL
db-push:
	pnpm --filter @workspace/db run push

## Seed default admin user (admin / admin123)
db-seed:
	node lib/db/seed.mjs

## Full setup from scratch
setup: install db-push db-seed
	@echo "✅ Setup complete! Run 'make dev-bot' to start the bot."

## Build Docker image
docker-build:
	docker build -t auto-voice-bot .

## Run Docker container (requires .env file)
docker-run:
	docker run --env-file .env -p 8080:8080 auto-voice-bot

## Show this help
help:
	@grep -E '^##' Makefile | sed 's/## /  /'
