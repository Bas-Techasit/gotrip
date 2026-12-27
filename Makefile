# GoTrip — คำสั่งที่ใช้บ่อย (รันจากราก repo)
# พิมพ์ `make` เฉย ๆ เพื่อดูรายการคำสั่ง

COMPOSE := docker compose -f infra/compose.yaml
COMPOSE_STAGING := docker compose -f infra/compose.staging.yaml
BACKEND := backend
VERSION ?= 0.2.0

.DEFAULT_GOAL := help
.PHONY: help env up down logs ps psql dev test reset-db lint-api docs-api lint-code format-code staging staging-down

help: ## แสดงรายการคำสั่ง
	@grep -E '^[a-zA-Z_-]+:.*?## ' $(MAKEFILE_LIST) | awk 'BEGIN {FS = ":.*?## "}; {printf "  \033[36m%-12s\033[0m %s\n", $$1, $$2}'

env: ## สร้าง infra/.env จาก .env.example (ถ้ายังไม่มี)
	@test -f infra/.env || (cp infra/.env.example infra/.env && echo "สร้าง infra/.env แล้ว")

up: env ## เปิด Postgres และ Mailpit แล้วรอจนพร้อม
	$(COMPOSE) up -d --wait
	@echo "พร้อมแล้ว · Mailpit: http://localhost:8025 · ดู port ทั้งหมดใน infra/.env"

down: ## ปิด container (ข้อมูลในฐานข้อมูลยังอยู่)
	$(COMPOSE) down

logs: ## ดู log ของ container แบบต่อเนื่อง
	$(COMPOSE) logs -f

ps: ## ดูสถานะ container
	$(COMPOSE) ps

psql: ## เข้า psql ของฐานข้อมูล dev
	$(COMPOSE) exec postgres sh -c 'psql -U "$$POSTGRES_USER" "$$POSTGRES_DB"'

dev: up ## เปิด container แล้วรัน Backend (http://localhost:8080)
	cd $(BACKEND) && set -a && . ../infra/.env && set +a && ./gradlew bootRun

test: ## รัน test ของ Backend (ต้องเปิด Docker)
	cd $(BACKEND) && ./gradlew test

reset-db: ## ลบข้อมูลในฐานข้อมูล dev ทั้งหมด แล้วเปิดใหม่
	@read -p "ลบข้อมูล dev ทั้งหมด? [y/N] " ans && [ "$$ans" = y ]
	$(COMPOSE) down -v
	$(COMPOSE) up -d --wait

lint-api: ## ตรวจ api/openapi.yaml ด้วย Redocly (ต้องมี Node.js)
	npx --yes @redocly/cli@latest lint

docs-api: ## สร้างหน้าเอกสาร API เป็น build/api-docs.html แล้วเปิดดู
	npx --yes @redocly/cli@latest build-docs gotrip@v1 -o build/api-docs.html
	open build/api-docs.html

lint-code: ## ตรวจ code ของ iOS ด้วย SwiftLint (ต้องติดตั้ง SwiftLint) และ Java code ด้วย Spotless
	swiftlint lint --strict apps/ios
	cd $(BACKEND) && ./gradlew spotlessCheck

format-code: ## จัด format ของ iOS ด้วย SwiftLint และ Java code ด้วย Spotless
	swiftlint lint --fix apps/ios
	cd $(BACKEND) && ./gradlew spotlessApply

staging: ## เปิด staging ตาม VERSION แล้วรอจนพร้อม (เช่น make staging VERSION=0.3.0)
	VERSION=$(VERSION) $(COMPOSE_STAGING) up -d --wait

staging-down: ## ปิด staging (ข้อมูลใน volume ยังอยู่)
	$(COMPOSE_STAGING) down
