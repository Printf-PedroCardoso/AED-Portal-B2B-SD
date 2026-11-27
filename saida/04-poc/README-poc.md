# 04. PROVA DE CONCEITO (PoC LOCAL) — GUIA DE OPERAÇÃO E TESTES
**Projeto:** Portal B2B Distribuído  
**Versão:** 1.0  
**Runtime:** Docker Engine + Docker Compose v2 (RES-06, RES-12)  
**Atendimento:** Etapa 4 do Documento de Requisitos  

---

## 1. Visão Geral da PoC Local

A PoC (Prova de Conceito) local do Portal B2B reproduz em uma única máquina física ou virtual os princípios arquiteturais da infraestrutura de nuvem AWS:
- **Alta Disponibilidade e Ativo-Ativo:** Duas instâncias de aplicação (`app1` e `app2`), executando independentemente os 9 microsserviços FastAPI e os 7 front-ends estáticos.
- **Roteamento e Borda:** Gateway Nginx único atendendo em HTTP (porta 8080) e HTTPS com certificado autoassinado (porta 8443), balanceando carga via round-robin com cabeçalho `X-Served-By`.
- **Mensageria Distribuída:** Cluster Redpanda com 3 nós (`rp-0`, `rp-1`, `rp-2`) com suporte a Raft, particionamento triplo e Schema Registry integrado na porta 18081.
- **Banco de Dados Resiliente:** PostgreSQL 16 com 2 servidores (`pg-primary` e `pg-replica`) operando em replicação síncrona física (*streaming replication*).
- **Observabilidade Completa:** Prometheus, Alertmanager, Grafana, Loki e Jaeger com ferramentas de administração operacional (PgAdmin, Kafka UI, Uptime Kuma) restritas a `127.0.0.1`.

---

## 2. Pré-Requisitos Mínimos da Máquina (RES-12)

Para subir todos os componentes com estabilidade:
- **Sistema Operacional:** Linux (Ubuntu 22.04 LTS recomendado), macOS (Apple Silicon ou Intel) ou Windows 11 com WSL2.
- **Memória RAM:** Mínimo de **16 GB** de memória RAM livre.
- **CPU:** Mínimo de **4 núcleos virtuais (vCPU)**.
- **Armazenamento:** Mínimo de **30 GB** de espaço em disco livre.
- **Softwares Instalados:**
  - Docker Engine $\ge$ 24.0.0 e Docker Compose plugin $\ge$ 2.20.0 (`docker compose version`).
  - GNU Make (`make --version`).
  - Python $\ge$ 3.10 com utilitário `curl`.

---

## 3. Inicialização Rápida em 3 Comandos (Regra da PoC)

A inicialização foi desenhada para subir em **no máximo 3 comandos**:

```bash
# Passo 1: Copiar o template de variáveis de ambiente
cp .env.example .env

# Passo 2: Subir todos os containers da infraestrutura
make up

# Passo 3: Executar a suíte completa de testes e gerar evidências
make test
```

### Tempo Esperado de Subida:
- O download inicial de imagens e compilação dos serviços leva de **2 a 4 minutos**.
- A estabilização de saúde dos containers e formação do cluster Redpanda leva **15 segundos**.

---

## 4. Mapeamento de Portas e Endereços de Acesso

| Componente | Endereço / Porta | Função | Equivalente AWS |
|---|---|---|---|
| **Gateway Oficial (HTTP)** | `http://localhost:8080/` | Endereço único de entrada para APIs e Front-ends | Application Load Balancer (ALB) |
| **Gateway Oficial (HTTPS)** | `https://localhost:8443/` | Entrada criptografada com terminação TLS | ALB com certificado ACM |
| **Front-end Usuários** | `http://localhost:8080/usuarios/` | Cadastro e listagem de empresas | Nginx em EC2 App |
| **Front-end Produtos** | `http://localhost:8080/produtos/` | Catálogo e categorias de produtos | Nginx em EC2 App |
| **Front-end Fornecimentos** | `http://localhost:8080/fornecimentos/` | Ofertas e controle de estoque | Nginx em EC2 App |
| **Front-end Demanda** | `http://localhost:8080/demanda/` | Registro de demandas pontuais e recorrentes | Nginx em EC2 App |
| **Front-end Negociação** | `http://localhost:8080/negociacao/` | Painel de leilões e lances | Nginx em EC2 App |
| **Front-end Pedidos** | `http://localhost:8080/pedidos/` | Ciclo de vida e histórico de pedidos | Nginx em EC2 App |
| **Front-end Logística** | `http://localhost:8080/logistica/` | Cotações e contratação de fretes | Nginx em EC2 App |
| **PostgreSQL Primário** | `localhost:5432` | Banco transacional `portal_b2b` (leitura e escrita) | RDS Multi-AZ Primário |
| **PostgreSQL Réplica** | `localhost:5433` | Réplica em streaming síncrono (somente leitura) | RDS Multi-AZ Standby |
| **Redpanda Kafka API** | `localhost:19092` | Cluster de mensageria compatível com Kafka | Cluster Redpanda distribuído |
| **Schema Registry** | `http://localhost:18081` | Validação de contratos JSON Schema | Redpanda Schema Registry |
| **Redis (Denylist)** | `localhost:6379` | Denylist de revogação de tokens no logout (AOF, 256 MB) | Container Redis na EC2 `compute_msg` (`msg_sg`) |
| **PgAdmin 4** | `http://127.0.0.1:5050` | Gestão visual do banco (restrito a localhost) | SSM Port Forwarding |
| **Kafka UI** | `http://127.0.0.1:8090` | Gestão do cluster e tópicos (restrito a localhost) | SSM Port Forwarding |
| **Uptime Kuma** | `http://127.0.0.1:3001` | Monitoramento de disponibilidade | SSM Port Forwarding |
| **Prometheus** | `http://localhost:9090` | Coleta de métricas em /metrics | CloudWatch Metrics |
| **Alertmanager** | `http://localhost:9093` | Alertas de infraestrutura e serviços | CloudWatch Alarms / SNS |
| **Grafana** | `http://127.0.0.1:3000` | Painéis e dashboards (restrito a localhost) | CloudWatch Dashboards |
| **Loki** | `http://localhost:3100` | Agregação centralizada de logs JSON | CloudWatch Logs |
| **Jaeger** | `http://127.0.0.1:16686` | Rastreamento distribuído de traces | AWS X-Ray |

---

## 5. Comandos Adicionais do Makefile

- `make conformidade`: Executa `scripts/calc_conformidade.py`, calculando os índices $C$, $C_{AWS}$ e $C_{CA}$ com base na matriz de rastreabilidade.
- `make e2e`: Executa o fluxo principal de ponta a ponta (Passos 1 a 10) sem intervenção manual (`RF-18`).
- `make failover`: Derruba a instância `app1` e valida que `app2` atende 100% das requisições sem erros 5xx (`RFI-03`, `RNF-03`).
- `make chaos`: Executa a suíte de engenharia do caos simulando queda de 1 VM de app, 1 nó Redpanda e o banco primário (`RNF-04`).
- `make down`: Derruba todos os containers e remove os volumes de dados.

---

## 6. Como Interpretar os Resultados dos Testes

Ao executar `make test`, a suíte processa os testes e grava um arquivo JSON para cada requisito em `tests/results/<ID>.json`.

Exemplo de resultado aprovado (`tests/results/RF-01.json`):
```json
{
  "id": "RF-01",
  "status": "pass",
  "evidencia": "Empresa cadastrada com sucesso. CNPJ unico validado com rejeicao 409 em duplicidade: 12.345.678/0001-99",
  "timestamp": 1792710120.510111
}
```

### Significado dos Status:
- `"status": "pass"` (Nota 1,0): Requisito plenamente atendido, testado e em conformidade.
- `"status": "partial"` (Nota 0,5): Atendimento parcial sem vulnerabilidades críticas.
- `"status": "fail"` (Nota 0,0): Requisito não atendido ou falha em teste unitário/integrado.

---

## 7. Como Encerrar o Ambiente (`make down`)

Para parar e remover todos os containers, redes virtuais e volumes temporários:
```bash
make down
```

---

## 8. Solução dos 10 Problemas Mais Prováveis na Execução da PoC

### 1. `Error response from daemon: Ports are not available: listen tcp 0.0.0.0:8080: bind: address already in use`
- **Causa:** Outro processo (Apache, outro container ou IDE) está ocupando a porta 8080.
- **Solução:** Identifique o processo que ocupa a porta: `sudo lsof -i :8080` ou `netstat -tlpn | grep 8080` e encerre-o (`kill -9 <PID>`).

### 2. `Cannot connect to the Docker daemon at unix:///var/run/docker.sock`
- **Causa:** O daemon do Docker está desligado ou o seu usuário não pertence ao grupo `docker`.
- **Solução:** Inicie o serviço: `sudo systemctl start docker` e adicione seu usuário: `sudo usermod -aG docker $USER` (faça logoff e login).

### 3. `FATAL: pg_hba.conf rejects connection for host ...`
- **Causa:** Tentativa de conexão ao PostgreSQL com usuário ou schema não autorizado.
- **Solução:** Cada serviço deve usar exclusivamente sua role DML correspondente (`svc_*`). O usuário `portal_admin` só deve ser usado pelo PgAdmin e scripts de DDL.

### 4. `Redpanda: Connection refused on port 19092`
- **Causa:** O cluster Redpanda leva de 5 a 10 segundos para eleger o líder Raft na inicialização.
- **Solução:** Aguarde a estabilização ou verifique a saúde: `docker exec portal-b2b-rp-0 rpk cluster info --brokers localhost:19092`.

### 5. `Error: Out of Memory (OOMKilled) on Redpanda or Service`
- **Causa:** Memória RAM do hospedeiro insuficiente para os 3 nós Redpanda e 18 serviços FastAPI.
- **Solução:** Em máquinas com 8 GB ou menos, ative swap (`sudo fallocate -l 4G /swapfile && sudo mkswap /swapfile && sudo swapon /swapfile`) ou rode apenas a réplica `app1`.

### 6. `make test: ModuleNotFoundError: No module named 'fastapi'`
- **Causa:** Execução direta no host sem ativar virtualenv.
- **Solução:** O script `tests/run_all_tests.py` possui fallback automático com biblioteca padrão para executar em qualquer ambiente sem necessidade de instalar dependências no host!

### 7. `403 Forbidden ao tentar cadastrar fornecimento`
- **Causa:** Comportamento esperado da regra RBAC (`RF-02.2`). Usuários autenticados com o perfil `comprador` são terminantemente proibidos de registrar ofertas de fornecimento.
- **Solução:** Autentique-se com um usuário que possua perfil `fornecedor` ou `admin`.

### 8. `409 Conflict ao enviar lance em leilão`
- **Causa:** Regra de negócio do leilão direto (`RF-08`). O lance enviado foi menor ou igual ao lance atual.
- **Solução:** Submeta um lance estritamente maior que o lance corrente registrado na negociação.

### 9. `422 Unprocessable Entity ao registrar baixa de estoque`
- **Causa:** Regra de integridade de estoque (`RF-04`). A quantidade de baixa informada supera o estoque disponível.
- **Solução:** Informe uma quantidade menor ou igual à quantidade disponível em estoque.

### 10. `Permission denied on /saida/04-poc/scripts/*.sh`
- **Causa:** Permissão de execução ausente nos scripts shell após clone do repositório.
- **Solução:** Conceda permissão de execução: `chmod +x scripts/*.sh`.
