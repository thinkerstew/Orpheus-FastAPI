.PHONY: all build install run

# Simple makefile for GPU version
# if you see nvidia errors: sudo apt remove icaclient && sudo apt purge icaclient

all: install run

install:
	cp .env.example .env

build:
	docker compose -f docker-compose-gpu.yml build

run:
	docker compose -f docker-compose-gpu.yml up -d
	@echo "Waiting for services to start..."
	@while ! nc -z localhost 5005; do sleep 1; done
	@sleep 5
	@echo "Service is ready! Opening Browser..."
	@xdg-open http://localhost:5005

stop:
	docker compose -f docker-compose-gpu.yml stop
