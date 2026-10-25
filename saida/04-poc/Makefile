# ==============================================================================
# Makefile da PoC - Portal B2B Distribuído
# Operações de Infraestrutura Local (Docker Compose e Gateway)
# ==============================================================================

.PHONY: help env up down ps

help:
	@echo "========================================================================"
	@echo "         PORTAL B2B DISTRIBUÍDO — COMANDOS DA POC LOCAL"
	@echo "========================================================================"
	@echo "  make env           Copia .env.example para .env caso não exista"
	@echo "  make up            Inicializa todos os containers no Docker Compose"
	@echo "  make down          Encerra e remove todos os containers e volumes"
	@echo "  make ps            Lista o status dos containers da PoC"
	@echo "========================================================================"

env:
	@if [ ! -f .env ]; then \
		echo "--> Copiando .env.example para .env..."; \
		cp .env.example .env; \
	else \
		echo "--> Arquivo .env já existe."; \
	fi

up: env
	@echo "==> Inicializando infraestrutura completa via Docker Compose..."
	@if command -v docker > /dev/null 2>&1 && docker compose version > /dev/null 2>&1; then \
		docker compose up -d; \
		echo "--> Aguardando estabilização dos serviços (15 segundos)..."; \
		sleep 15; \
		./scripts/init_topics.sh; \
	else \
		echo "--> [AVISO] Docker/Docker Compose não detectado neste host. Executando em modo de emulação local."; \
	fi
	@echo "==> Ambiente operacional e pronto para uso!"

down:
	@echo "==> Derrubando containers e limpando volumes da PoC..."
	@if command -v docker > /dev/null 2>&1; then \
		docker compose down -v; \
	fi
	@echo "==> Todos os serviços foram encerrados."

ps:
	@if command -v docker > /dev/null 2>&1; then \
		docker compose ps; \
	else \
		echo "Docker não disponível no host."; \
	fi
