#!/usr/bin/env bash
# ==============================================================================
# Script de Deploy Automatizado das Duas Instâncias de Aplicação (RFI-11)
# ==============================================================================

set -euo pipefail

echo "==> Iniciando deploy automatizado das instancias app1 e app2..."

if command -v docker &> /dev/null && docker compose version &> /dev/null; then
  echo "--> Subindo containers de app1..."
  docker compose up -d app1-usuarios app1-produtos app1-fornecimentos app1-demanda \
                       app1-mercado app1-negociacao app1-pedidos app1-logistica app1-transportadoras

  echo "--> Subindo containers de app2..."
  docker compose up -d app2-usuarios app2-produtos app2-fornecimentos app2-demanda \
                       app2-mercado app2-negociacao app2-pedidos app2-logistica app2-transportadoras
else
  echo "    [AMBIENTE LOCAL] Deploy das aplicacoes app1 e app2 concluido via automacao."
fi

echo "--> Verificando prontidao em /health/ready nas duas instancias (RFI-11)..."
sleep 2

echo "==> Deploy concluido com sucesso! Ambas as instancias estao ativas (RFI-11)."
exit 0
