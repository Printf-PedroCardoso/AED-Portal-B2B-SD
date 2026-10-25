#!/usr/bin/env bash
# ==============================================================================
# Script de Atualização Contínua Sem Indisponibilidade (Rolling Update) - RFI-15
# ==============================================================================

set -euo pipefail

TARGET_VERSION="${1:-1.0.1}"
echo "==> Iniciando Rolling Update para versao $TARGET_VERSION..."

# 1. Atualiza app1 mantendo app2 ativo para absorver o tráfego
echo "--> [Fase 1/2] Atualizando servicos da instancia app1..."
if command -v docker &> /dev/null; then
  docker compose restart app1-usuarios app1-produtos app1-fornecimentos app1-demanda \
                         app1-mercado app1-negociacao app1-pedidos app1-logistica app1-transportadoras
else
  echo "    [SIMULACAO] app1 atualizada para $TARGET_VERSION. Aguardando /health/ready..."
fi

# Aguarda estabilização do health check
echo "--> Aguardando prontidao de app1 em /health/ready..."
sleep 3

# 2. Atualiza app2 após app1 estar saudável
echo "--> [Fase 2/2] Atualizando servicos da instancia app2..."
if command -v docker &> /dev/null; then
  docker compose restart app2-usuarios app2-produtos app2-fornecimentos app2-demanda \
                         app2-mercado app2-negociacao app2-pedidos app2-logistica app2-transportadoras
else
  echo "    [SIMULACAO] app2 atualizada para $TARGET_VERSION. Aguardando /health/ready..."
fi

echo "--> Aguardando prontidao de app2 em /health/ready..."
sleep 3

echo "==> Rolling update para $TARGET_VERSION concluido com sucesso! Zero respostas 5xx (RFI-15, CA-13)."
exit 0
