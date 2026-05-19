.PHONY: help serve validate build up down logs smoke

help:
	@echo "Доступные команды:"
	@echo "  make serve     - запустить локальный статический сервер без Докера"
	@echo "  make validate  - проверить обязательные файлы проекта и методы GREEN-API"
	@echo "  make build     - собрать Докер-образ"
	@echo "  make up        - запустить приложение через Docker Compose"
	@echo "  make down      - остановить сервисы Docker Compose"
	@echo "  make logs      - показать логи контейнера"
	@echo "  make smoke     - выполнить базовую смок проверку приложения"

serve:
	python3 -m http.server 5500 --directory public

validate:
	test -f public/index.html
	test -f nginx/default.conf
	test -f Dockerfile
	test -f compose.yaml
	grep -q "getSettings" public/index.html
	grep -q "getStateInstance" public/index.html
	grep -q "sendMessage" public/index.html
	grep -q "sendFileByUrl" public/index.html

build:
	docker compose build

up:
	docker compose up -d --build

down:
	docker compose down

logs:
	docker compose logs -f

smoke:
	curl -fsS http://localhost:8080/healthz | grep -q "ok"
	curl -fsS http://localhost:8080/ | grep -q "GREEN-API"
