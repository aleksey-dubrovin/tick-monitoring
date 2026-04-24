PHONY: help up down restart logs clean backup restore status

# Colors
GREEN := \033[0;32m
RED := \033[0;31m
NC := \033[0m

help: ## Show this help message
	@echo 'Usage: make [target]'
	@echo ''
	@echo 'Available targets:'
	@grep -E '^[a-zA-Z_-]+:.*?## .*$$' $(MAKEFILE_LIST) | sort | awk 'BEGIN {FS = ":.*?## "}; {printf "  $(GREEN)%-15s$(NC) %s\n", $$1, $$2}'

up: ## Start all services
	@echo "$(GREEN)Starting TICK stack...$(NC)"
	docker compose up -d
	@echo "$(GREEN)TICK stack started!$(NC)"
	@echo "Chronograf available at: http://localhost:8888"

down: ## Stop all services
	@echo "$(RED)Stopping TICK stack...$(NC)"
	docker compose down
	@echo "$(GREEN)TICK stack stopped$(NC)"

restart: down up ## Restart all services

logs: ## Show logs from all services
	docker compose logs -f --tail=50

clean: down ## Remove containers, networks, and volumes
	@echo "$(RED)Removing all containers and volumes...$(NC)"
	docker compose down -v
	@echo "$(GREEN)Cleanup complete$(NC)"

status: ## Show service status
	docker compose ps

backup: ## Backup InfluxDB data
	@echo "$(GREEN)Creating backup...$(NC)"
	./scripts/backup.sh

restore: ## Restore InfluxDB data
	@echo "$(GREEN)Restoring backup...$(NC)"
	./scripts/restore.sh

init: ## Initialize directories and permissions
	@echo "$(GREEN)Creating directories...$(NC)"
	mkdir -p influxdb/data influxdb/config
	mkdir -p chronograf/data chronograf/config
	mkdir -p kapacitor/data kapacitor/config
	mkdir -p telegraf
	@echo "$(GREEN)Setting permissions...$(NC)"
	chmod 755 influxdb/data chronograf/data kapacitor/data
	@echo "$(GREEN)Done!$(NC)"

reload: restart logs ## Restart and show logs