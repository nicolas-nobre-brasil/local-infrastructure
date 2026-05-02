#
# --- Constants and helper variables ---
#

COMPOSE=docker compose --env-file .env -f Docker/docker-compose.yaml

show-url:
	@if [ "$(SERVICE)" = "pgadmin" ]; then echo "http://localhost:5050"; fi
	@if [ "$(SERVICE)" = "mongo-express" ]; then echo "http://localhost:8081"; fi
	@if [ "$(SERVICE)" = "minio" ]; then echo "http://localhost:9001"; fi
	@if [ "$(SERVICE)" = "redis-ui" ]; then echo "http://localhost:8082"; fi
	@if [ "$(SERVICE)" = "rabbitmq" ]; then echo "http://localhost:15672"; fi

check-env:
	@if [ ! -f .env ]; then \
		echo ".env file not found. Please create it from .env.example"; \
		exit 1; \
	fi
	

# 
# --- Help ---
# 

help:
	@echo "Available commands:"
	@echo ""
	@echo "make up                - Start all services. Example: make up"
	@echo "make down              - Stop all services. Example: make down"
	@echo "make status            - Show container status and health. Example: make status"
	@echo "make logs              - Show logs for all services. Example: make logs"
	@echo "make up <service>      - Start a specific service. Example: make up postgres"
	@echo "make restart <service> - Restart a specific service. Example: make restart redis"
	@echo "make down <service>    - Stop a specific service. Example: make down minio"
	@echo "make clean             - Stop all services and remove volumes. Example: make clean"
	@echo ""


# 
# --- Core ---
# 

up: check-env
	@echo "Starting all services..."
	@$(COMPOSE) up -d
	@echo "All services started."
	@echo ""
	@echo "Available UIs:"
	@echo "pgAdmin:      http://localhost:5050"
	@echo "Mongo UI:     http://localhost:8081"
	@echo "MinIO:        http://localhost:9001"
	@echo "Redis UI:     http://localhost:8082"
	@echo "RabbitMQ UI:  http://localhost:15672"
	@echo ""

down: check-env
	@echo "Stopping all services..."
	@$(COMPOSE) down
	@echo "All services stopped."

status: check-env
	@echo "Container status:"
	@$(COMPOSE) ps

logs: check-env
	@$(COMPOSE) logs -f

clean: check-env
	@echo "Stopping and removing all services and volumes..."
	@$(COMPOSE) down -v
	@echo "Cleanup completed."


# 
# --- Dynamic service commands ---
# 

up-%: check-env
	@echo "Starting service: $*"
	@$(COMPOSE) up -d $*
	@echo "Service started: $*"
	@$(MAKE) show-url SERVICE=$*

restart-%: check-env
	@echo "Restarting service: $*"
	@$(COMPOSE) restart $*
	@echo "Service restarted: $*"

down-%: check-env
	@echo "Stopping service: $*"
	@$(COMPOSE) stop $*
	@echo "Service stopped: $*"
