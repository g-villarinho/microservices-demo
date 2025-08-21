# Makefile para Microservices
# Comandos para gerenciar os containers dos serviços

.PHONY: help up down up-orders up-invoices down-orders down-invoices logs-orders logs-invoices clean

# Comando padrão - mostra ajuda
help:
	@echo "Comandos disponíveis:"
	@echo "  up          - Inicia todos os serviços"
	@echo "  down        - Para todos os serviços"
	@echo "  up-orders   - Inicia apenas o serviço orders-api"
	@echo "  up-invoices - Inicia apenas o serviço invoices-api"
	@echo "  down-orders - Para apenas o serviço orders-api"
	@echo "  down-invoices - Para apenas o serviço invoices-api"
	@echo "  logs-orders - Mostra logs do serviço orders-api"
	@echo "  logs-invoices - Mostra logs do serviço invoices-api"
	@echo "  clean       - Remove todos os containers, volumes e imagens"
	@echo "  status      - Mostra status de todos os serviços"

# Inicia todos os serviços
up:
	cd orders-api && docker-compose up -d
	cd invoices-api && docker-compose up -d

# Para todos os serviços
down:
	cd orders-api && docker-compose down
	cd invoices-api && docker-compose down

# Inicia apenas o serviço orders-api
up-orders:
	cd orders-api && docker-compose up -d

# Inicia apenas o serviço invoices-api
up-invoices:
	cd invoices-api && docker-compose up -d

# Para apenas o serviço orders-api
down-orders:
	cd orders-api && docker-compose down

# Para apenas o serviço invoices-api
down-invoices:
	cd invoices-api && docker-compose down

# Mostra logs do serviço orders-api
logs-orders:
	cd orders-api && docker-compose logs -f

# Mostra logs do serviço invoices-api
logs-invoices:
	cd invoices-api && docker-compose logs -f

# Mostra status de todos os serviços
status:
	cd orders-api && docker-compose ps
	cd invoices-api && docker-compose ps

# Limpa todos os containers, volumes e imagens
clean:
	cd orders-api && docker-compose down -v --rmi all
	cd invoices-api && docker-compose down -v --rmi all
	docker system prune -f 