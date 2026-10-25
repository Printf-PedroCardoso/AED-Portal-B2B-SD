# MODELO DE DOCUMENTO DE REQUISITOS PARA LLM — `REQUISITOS.md`

> **Como usar este arquivo:** copie tudo a partir de "INÍCIO DO MODELO" para um arquivo novo chamado `REQUISITOS.md`, preencha cada campo `{{...}}` seguindo o arquivo `02-INSTRUCOES-PREENCHIMENTO.md`, apague as linhas que começam com `> DICA:` e só então entregue o documento à LLM.
> **Não altere o Bloco 0 (seção 1).** Ele é o prompt-mestre e faz parte do experimento.

---

## ===== INÍCIO DO MODELO =====

# REQUISITOS — {{Nome do Projeto}} — v{{X.Y}}

## 0. Metadados

| Campo | Valor |
|---|---|
| Projeto | {{nome}} |
| Versão | {{0.1, 0.2 ... 1.0}} |
| Data | {{AAAA-MM-DD}} |
| Status | {{RASCUNHO / EM VALIDAÇÃO / APROVADO}} (só `APROVADO` se a seção 11 não tiver pendência bloqueante) |
| Documentos-fonte | {{lista: relatórios, diagramas, atas}} |
| Autor(es) | {{nomes}} |
| Revisor(es) | {{nomes}} |

## 1. INSTRUÇÕES PARA A LLM (NÃO ALTERAR ESTE BLOCO)

<!-- BLOCO0-INICIO -->
**Papel.** Você é arquiteto(a) de nuvem sênior (AWS), especialista em Terraform, microsserviços, Kafka/Redpanda e DevOps, e também professor(a) capaz de explicar para quem nunca usou AWS ou Terraform.

**Tarefa.** Leia TODO este documento e gere, na pasta `/saida`, os artefatos abaixo, **em etapas**. Se a conversa permitir, execute tudo em ordem; se o limite de resposta impedir, pare ao final de cada etapa e aguarde eu escrever `PRÓXIMA ETAPA`.

| Etapa | Artefato | Conteúdo mínimo |
|---|---|---|
| 1 | `01-arquitetura-aws.md` | Visão geral; diagrama Mermaid; decisões (ADR curta com alternativas e justificativa); mapeamento **ID de requisito → recurso AWS**; segurança; observabilidade; recuperação (RTO/RPO e runbook); estimativa de custo mensal com premissas; riscos; lista de premissas assumidas (PA-xx); o que a PoC NÃO prova |
| 2 | `02-terraform/` | Código modular (`network`, `security`, `compute_app`, `compute_msg`, `rds`, `alb`, `secrets`, `observability`, `ecr`, `budgets`), um diretório por ambiente em `envs/`, `variables.tf`, `outputs.tf`, `terraform.tfvars.example`, `backend.tf.example`, scripts `user_data` e `README.md` |
| 3 | `03-guia-iniciante.md` | Passo a passo para quem nunca usou AWS/Terraform: criar conta, MFA, usuário IAM/Identity Center, AWS CLI, instalar Terraform (Windows/macOS/Linux), `init/fmt/validate/plan/apply/destroy`, como conferir se deu certo, custos, como evitar cobranças, 10 erros comuns e solução |
| 4 | `04-poc/` | PoC executável em UMA máquina com Docker Compose: `docker-compose.yml`, `Makefile`, serviços, front-ends, gateway, observabilidade, `scripts/`, `tests/`, `.env.example`, `README-poc.md` |
| 5 | `05-matriz-rastreabilidade.csv` | Colunas: `id,secao,escopo,prioridade,peso,componente_aws,artefato_terraform,artefato_poc,teste` — **uma linha para cada ID das seções 5 a 9 e 12** |

**Requisitos da PoC (Etapa 4).**
1. Deve subir com no máximo 3 comandos: `cp .env.example .env`, `make up`, `make test`.
2. Deve implementar todo requisito de escopo `LOCAL` e uma versão reduzida de todo requisito `REDUZIDO` (a seção 6 define o que "reduzido" significa em cada caso).
3. `make test` roda a suíte e grava, para cada ID, `tests/results/<ID>.json` no formato `{"id":"RF-01","status":"pass|fail|partial","evidencia":"..."}`.
4. `make conformidade` executa `scripts/calc_conformidade.py`, que lê a matriz e os resultados e imprime C (seção 13).
5. `README-poc.md` deve ter: pré-requisitos, comandos, portas, tempo esperado de subida, como interpretar os resultados, como derrubar tudo (`make down`) e solução dos 10 problemas mais prováveis.

**Regras invioláveis.**
- **R1.** Não invente requisitos. O que não estiver previsto vira premissa registrada como `PA-xx` na Etapa 1.
- **R2.** Se faltar dado, registre a premissa e continue. Não pare para perguntar.
- **R3.** Nenhum segredo real no código, nos exemplos ou nos logs. Use placeholders e `.env.example`.
- **R4.** O nome de cada teste cita o ID verificado (ex.: `test_RF_17_health`).
- **R5.** Requisitos `SOMENTE-AWS` são cobertos no Terraform e validados por `terraform fmt -check`, `validate` e `plan`. Não os simule na PoC, mas inclua-os na matriz.
- **R6.** Este documento tem precedência sobre suas preferências técnicas. Se discordar, implemente como está escrito e registre a discordância como "Objeção técnica".
- **R7.** Código completo e executável. Proibido `...`, `TODO`, pseudocódigo ou trechos "omitidos por brevidade". Se não couber, divida em etapas.
- **R8.** Versões fixas para imagens e dependências. Proibido `latest`.
- **R9.** Documentação e comentários em português do Brasil. Nomes de rotas, tópicos e eventos exatamente como neste documento.
- **R10.** Ao final de cada etapa, liste os IDs cobertos e os não cobertos (autoverificação informativa).
- **R11.** Não declare conformidade nem atribua nota a si mesmo. A medição é feita por suíte independente.
- **R12.** Segurança por padrão: containers sem root, privilégio mínimo, TLS onde a seção 8 exigir.
<!-- BLOCO0-FIM -->

## 2. Contexto e objetivo

- **Problema que o sistema resolve:** {{até 3 linhas}}
- **Atores / usuários:** {{lista}}
- **Fluxo principal (passo a passo):** {{lista numerada}}
- **Dentro do escopo:** {{lista}}
- **Fora do escopo:** {{lista — tão importante quanto a anterior}}
- **Glossário:** {{termo — definição}}

> DICA: o campo "Fora do escopo" é o que mais impede a LLM de inventar requisitos.

## 3. Restrições e premissas

| ID | Restrição / premissa | Valor |
|---|---|---|
| RES-01 | Nuvem alvo | {{AWS}} |
| RES-02 | Região | {{ex.: sa-east-1}} |
| RES-03 | Orçamento mensal máximo | {{US$ ...}} |
| RES-04 | Ambientes | {{local, integracao, hml, prod}} |
| RES-05 | Sistema operacional dos servidores | {{...}} |
| RES-06 | Runtime | {{Docker Compose / ECS / EKS}} |
| RES-07 | Mensageria | {{Redpanda / MSK}} |
| RES-08 | Banco de dados | {{engine, versão, topologia}} |
| RES-09 | Linguagens e frameworks | {{...}} |
| RES-10 | IaC | {{Terraform versão, provider, backend}} |
| RES-11 | Dimensionamento inicial | {{tipo de instância}} |
| RES-12 | Máquina mínima para a PoC | {{RAM, vCPU, disco}} |
| RES-13 | Segredos | {{política}} |
| RES-14 | Idioma | {{pt-BR}} |

## 4. Catálogo de componentes e serviços

### 4.1 Serviços de domínio

| Serviço | Domínio | Porta | Prefixo da API | Schema / role | Front-end (subcaminho) | Produz | Consome |
|---|---|---|---|---|---|---|---|
| {{nome}}-service | {{...}} | {{...}} | `/api/v1/{{...}}` | {{schema}} / `svc_{{...}}` | `/{{...}}/` | {{tópicos}} | {{tópicos}} |

### 4.2 Componentes de plataforma

| Componente | Função | Porta (PoC) | Equivalente AWS |
|---|---|---|---|
| {{...}} | {{...}} | {{...}} | {{...}} |

## 5. Requisitos funcionais (RF)

Legenda: **Prio** = M (Must) / S (Should) / C (Could) / W (Won't). **Escopo PoC** = `LOCAL` / `REDUZIDO` / `SOMENTE-AWS`. **Método** = T (Teste) / I (Inspeção) / A (Análise). **Peso** = 1 a 3.

| ID | Requisito | Prio | Escopo PoC | Critério de aceite (Dado/Quando/Então) | Método | Peso |
|---|---|---|---|---|---|---|
| RF-01 | {{Verbo no infinitivo + objeto}} | M | LOCAL | Dado {{...}}, quando {{...}}, então {{resultado observável}} | T | 3 |

## 6. Requisitos de infraestrutura e plataforma

### 6.1 Infraestrutura funcional (RFI)

| ID | Requisito | Prio | Escopo PoC | Critério de aceite | Método | Peso |
|---|---|---|---|---|---|---|
| RFI-01 | {{...}} | M | REDUZIDO | {{...}} | T | 3 |

> DICA: para todo requisito `REDUZIDO`, escreva no critério **qual é a versão reduzida** (ex.: "3 brokers no mesmo host").

### 6.2 Infraestrutura em nuvem (INF) — somente validável por Terraform

| ID | Requisito | Prio | Escopo PoC | Critério de aceite (verificável por `terraform plan`/inspeção) | Método | Peso |
|---|---|---|---|---|---|---|
| INF-01 | {{...}} | M | SOMENTE-AWS | O plano contém {{recurso}} com {{atributo = valor}} | I | 3 |

## 7. Requisitos de software (SW)

| ID | Requisito | Prio | Escopo PoC | Critério de aceite | Método | Peso |
|---|---|---|---|---|---|---|
| SW-01 | {{...}} | M | LOCAL | {{...}} | I | 2 |

## 8. Requisitos não funcionais (RNF) — SEMPRE com número

| ID | Categoria | Requisito (métrica) | Meta | Medição | Prio | Escopo PoC | Peso |
|---|---|---|---|---|---|---|---|
| RNF-01 | Disponibilidade | {{métrica}} | {{valor + unidade}} | {{como medir}} | M | {{...}} | 3 |

Categorias esperadas: Disponibilidade, Desempenho, Escalabilidade, Segurança, Observabilidade, Recuperação, Mensageria.

## 9. Contratos

### 9.1 API REST (CT-A)

| ID | Requisito | Prio | Escopo PoC | Critério de aceite | Método | Peso |
|---|---|---|---|---|---|---|
| CT-A01 | {{...}} | M | LOCAL | {{...}} | T | 2 |

### 9.2 Eventos (CT-E)

**Envelope obrigatório:**

```json
{
  "eventId": "uuid",
  "eventType": "{{nome_do_topico}}",
  "eventVersion": "1.0",
  "timestamp": "ISO-8601",
  "source": "{{servico-produtor}}",
  "correlationId": "uuid",
  "aggregateId": "{{id da entidade}}",
  "payload": {}
}
```

| ID | Requisito | Prio | Escopo PoC | Critério de aceite | Método | Peso |
|---|---|---|---|---|---|---|
| CT-E01 | {{...}} | M | LOCAL | {{...}} | T | 3 |

**Catálogo de tópicos:**

| Tópico | Produtor | Consumidores | Chave de partição | Partições | Replicação |
|---|---|---|---|---|---|
| {{...}} | {{...}} | {{...}} | {{...}} | {{n}} | {{n}} |

## 10. Ambientes e modelo de dados

### 10.1 Ambientes

| Ambiente | Finalidade | Características | Compartilha recursos com outro ambiente? |
|---|---|---|---|
| {{...}} | {{...}} | {{...}} | Não |

### 10.2 Entidades principais por serviço

| Serviço / schema | Entidades e campos-chave |
|---|---|
| {{...}} | {{...}} |

## 11. Pendências, divergências e premissas

| ID | Tipo (Pendência / Divergência / Premissa) | Descrição | Premissa adotada (valor padrão) | Impacto (IDs) | Responsável | Bloqueante p/ produção? | Status |
|---|---|---|---|---|---|---|---|
| D-01 | {{...}} | {{...}} | {{...}} | {{...}} | {{...}} | {{Sim/Não}} | {{Aberta/Premissa adotada/Resolvida}} |

> DICA: nenhuma linha pode ficar com "Premissa adotada" em branco. A LLM só consegue prosseguir se houver um valor padrão.

## 12. Critérios de aceite globais (CA)

| ID | Critério global | Escopo PoC | Teste que verifica | Peso |
|---|---|---|---|---|
| CA-01 | {{...}} | {{...}} | {{...}} | 3 |

## 13. Regras de conformidade

- **Nota por requisito** (atribuída por teste automatizado independente): `1` = atendido e testado; `0,5` = parcial (≥ 50% das verificações do critério passam e nenhuma falha de segurança); `0` = não atendido.
- **C (conformidade principal)** = Σ(peso × nota) ÷ Σ(peso), sobre os requisitos `LOCAL` e `REDUZIDO` das seções 5 a 9.
- **C_AWS (cobertura Terraform)** = proporção dos requisitos `SOMENTE-AWS` cobertos por recurso que passa em `terraform validate` e `plan`.
- **C_CA (gate de aceite)** = proporção ponderada dos critérios globais da seção 12.
- **Aprovação do experimento:** C ≥ 85% **e** C_CA ≥ 85% **e** nenhum requisito de prioridade `M` com nota 0.
- **Proibido** reclassificar escopo ou apagar requisito apenas para elevar C. Toda reclassificação exige justificativa registrada na seção 14.

| Categoria | Total | LOCAL | REDUZIDO | SOMENTE-AWS |
|---|---|---|---|---|
| {{preencher após fechar as seções 5–9}} | | | | |

## 14. Histórico de versões

| Versão | Data | Autor | Mudança | Motivo (ex.: causa raiz de C < 85%) |
|---|---|---|---|---|
| {{0.1}} | {{...}} | {{...}} | Criação | — |

## ===== FIM DO MODELO =====
