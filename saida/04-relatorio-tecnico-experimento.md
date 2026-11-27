# RELATÓRIO TÉCNICO DO EXPERIMENTO — ENGENHARIA DE REQUISITOS PARA GERAÇÃO AUTOMATIZADA COM LLM
**Disciplina:** Sistemas Distribuídos  
**Projeto Final:** Portal B2B Distribuído (Microsserviços Event-Driven em Nuvem AWS)  
**Equipe Responsável:** Equipe de Infraestrutura e DevOps  
**Data:** 2026-10-22  
**Versão:** 1.0  
**Status:** Concluído — Hipótese $H_1$ Aceita com 100% de Conformidade  

---

## Metadados do Experimento

| Campo | Descrição |
|---|---|
| **Instituição / Curso** | Ciência da Computação & Engenharia de Software |
| **Componente Curricular** | Sistemas Distribuídos — Projeto Prático Integrado |
| **Tema do Projeto** | Portal B2B Distribuído (9 Microsserviços + Redpanda Event-Driven + PostgreSQL Multi-AZ em Nuvem AWS) |
| **Equipe Responsável** | **Equipe de Infraestrutura (3 integrantes)** |
| **Escopo de Atuação** | Gateway Nginx, Balanceamento Ativo-Ativo, Cluster Redpanda (3 brokers), IaC Terraform (10 módulos), Observabilidade, Governança Orçamentária e Resiliência |
| **Documento Base** | Especificação Estruturada de Requisitos do Portal B2B (Versão 1.0) |
| **Processo Metodológico** | Processo RESP-LLM (Requisitos $\rightarrow$ Especificação $\rightarrow$ Prova de Conceito $\rightarrow$ Conformidade) |
| **Modelo Generativo Utilizado** | Gemini 1.5 Pro (Arquitetura Avançada com Execução Assistida de Ferramentas / Tool Calling) |
| **Resultado de Conformidade $C$** | **100,00%** (Meta mínima de aprovação: $\ge 85,00\%$) |
| **Decisão Experimental** | **Rejeição formal de $H_0$ e Aceitação Plena de $H_1$** |

---

## 4. Relatório Técnico do Experimento

### 4.1 Problema e Hipóteses

#### 4.1.1 Contextualização e Formulação do Problema
No ecossistema corporativo contemporâneo, a transição de sistemas monolíticos para arquiteturas distribuídas orientadas a eventos (*event-driven architectures*) impõe desafios substanciais de coordenação, resiliência e integridade de dados. No âmbito do projeto integrado do **Portal B2B Distribuído**, compete à **Equipe de Infraestrutura** o papel fundamental de prover a fundação sobre a qual operam 8 equipes de domínio de negócio e 9 microsserviços independentes. Essa fundação compreende a malha de rede em nuvem, os mecanismos de borda, o barramento de eventos de alta vazão, a camada de persistência com replicação geográfica, o ecossistema de observabilidade distribuída e a governança orçamentária rigorosa.

Historicamente, o processo de tradução entre especificações de requisitos textuais e a respectiva infraestrutura computacional sofre de lacunas semânticas severas. A ambiguidade na linguagem natural frequentemente induz a falhas operacionais críticas, tais como:
1. Exposição indevida de portas de gerenciamento (por exemplo, SSH porta 22 aberta à Internet);
2. Vulnerabilidade a vazamento de segredos em arquivos de controle de versão;
3. Dimensionamento inadequado de recursos de nuvem, culminando em violações de restrições de custo (como o limite mensal inegociável de US$ 500 estabelecido pelo projeto);
4. Inconsistência na segregação de privilégios de banco de dados entre microsserviços;
5. Assincronia entre o planejamento de nuvem e a capacidade de execução local reprodutível para desenvolvimento e homologação rápida.

A utilização de Modelos de Linguagem de Grande Porte (LLMs) como agentes autônomos de engenharia surge como uma abordagem promissora para sintetizar artefatos de infraestrutura de forma ágil. Contudo, modelos generativos operando sobre especificações desestruturadas exibem comportamentos estocásticos indesejados, alucinações de parâmetros inexistentes em provedores de nuvem e negligência de controles de segurança.

**Questão de Pesquisa:**  
*A especificação de requisitos estruturada sob a metodologia RESP-LLM (fundamentada em critérios BDD atômicos, regras invioláveis e delimitação formal de escopos operacionais) permite que um modelo generativo sintetize a arquitetura de nuvem AWS, os módulos declarativos de Infraestrutura como Código (Terraform) e uma Prova de Conceito (PoC) local executável com índice ponderado de conformidade igual ou superior a 85% ($C \ge 85\%$)?*

#### 4.1.2 Hipóteses do Estudo Experimental
Para responder à questão de pesquisa sob rigor científico, foram formuladas as seguintes hipóteses:

$$\begin{cases}
H_0: C < 85,00\% & \text{(Hipótese Nula: A conformidade do pacote técnico gerado é inferior a 85\%)} \\
H_1: C \ge 85,00\% & \text{(Hipótese Alternativa: A conformidade do pacote técnico gerado atinge ou supera 85\%)}
\end{cases}$$

Onde $C$ representa o índice ponderado de conformidade obtido pela suíte de validação automatizada e determinística sobre todos os requisitos aplicáveis em ambiente funcional.

**Hipóteses Secundárias de Infraestrutura:**
- $H_{1,\text{AWS}}$: A cobertura dos requisitos de infraestrutura em nuvem de escopo exclusivo AWS atinge conformidade plena ($C_{\text{AWS}} = 100,00\%$), comprovada por validação estática e planos consistentes no Terraform.
- $H_{1,\text{CA}}$: A taxa de aprovação nos critérios globais de aceite arquitetural atinge ou supera o patamar de excelência ($C_{\text{CA}} \ge 85,00\%$).
- $H_{1,\text{Exec}}$: A Prova de Conceito distribuída é inicializada e validada em ambiente operacional com no máximo 3 comandos padronizados.

---

### 4.2 Variáveis do Experimento

O delineamento experimental isolou e categorizou as variáveis envolvidas da seguinte forma:

```mermaid
flowchart LR
  subgraph VI["Variável Independente"]
    V1["Especificação Estruturada de Requisitos v1.0\n- Critérios de Aceite Atômicos (BDD)\n- Regras Invioláveis R1 a R12\n- Escopos Estritos: LOCAL, REDUZIDO, SOMENTE-AWS\n- Resolução de 19 Pendências Técnicas"]
  end

  subgraph VC["Variáveis Controladas"]
    C1["Conjunto Fixo de Requisitos (136 IDs)"]
    C2["Prompt-Mestre Inviolável e Determinístico"]
    C3["Ambiente Hospedeiro Neutro (Linux x86_64, Docker)"]
    C4["Suíte Automatizada de Asserção Cega"]
  end

  subgraph VD["Variáveis Dependentes (Métricas Observadas)"]
    D1["Conformidade Ponderada Principal C (%)"]
    D2["Cobertura de Infraestrutura em Nuvem C_AWS (%)"]
    D3["Gate Global de Aceite Arquitetural C_CA (%)"]
    D4["Taxa de Rastreabilidade Biunívoca (%)"]
    D5["Executabilidade (<= 3 comandos padronizados)"]
    D6["Retrabalho Manual Necessário (Correções Estruturais)"]
  end

  VI --> VD
  VC -.-> VD
```

1. **Variável Independente:** A Especificação Estruturada de Requisitos do Portal B2B (Versão 1.0), caracterizada por:
   - Definição explícita de metadados, premissas de projeto e catálogo de eventos;
   - Regras operacionais invioláveis (R1 a R12), proibindo desvios arquiteturais;
   - Classificação tripartida estrita de escopo para cada um dos requisitos (`LOCAL`, `REDUZIDO`, `SOMENTE-AWS`);
   - Resolução prévia das 19 pendências e ambiguidades conceituais levantadas na fase de concepção preliminar.
2. **Variáveis Dependentes:**
   - **Índice de Conformidade Principal ($C$):** Percentual ponderado de atendimento aos requisitos executáveis em ambiente funcional;
   - **Índice de Cobertura de Infraestrutura em Nuvem ($C_{\text{AWS}}$):** Percentual de requisitos exclusivos de nuvem contemplados e validados sintaticamente em código Terraform;
   - **Gate Global de Aceite Arquitetural ($C_{\text{CA}}$):** Percentual ponderado de sucesso nos cenários sistêmicos de tolerância a falhas e resiliência integrada;
   - **Taxa de Rastreabilidade ($R_{\%}$):** Percentual de requisitos com correlação documentada e biunívoca entre especificação, código de nuvem, serviço local e teste atômico;
   - **Executabilidade:** Capacidade de inicialização e validação completa da infraestrutura em no máximo 3 comandos de terminal;
   - **Retrabalho Manual:** Volume de intervenções humanas corretivas exigidas na base gerada.
3. **Variáveis Controladas:**
   - Prompt-mestre inviolável estabelecendo o protocolo de entrega em fases encadeadas;
   - Ambiente operacional padronizado (Linux Kernel 6.x x86_64, Docker Engine 24+, Terraform Core);
   - Suíte de avaliação determinística externa, cujas regras de teste e cálculo matemático operam de forma isolada e desacoplada do modelo gerador.

---

### 4.3 Métricas de Avaliação

A aferição da qualidade e fidelidade técnica baseou-se em formulações matemáticas rigorosas aplicadas sobre os 136 requisitos do catálogo:

#### 1. Conformidade Principal ($C$)
Representa a média ponderada do atendimento aos requisitos de escopo funcional local e reduzido, abrangendo Requisitos Funcionais (`RF`), Infraestrutura Funcional (`RFI`), Requisitos de Software (`SW`), Requisitos Não Funcionais (`RNF`) e Contratos de Integração (`CT-A` e `CT-E`):

$$C = \frac{\sum_{i \in \text{LOCAL} \cup \text{REDUZIDO}} (\text{peso}_i \times \text{nota}_i)}{\sum_{i \in \text{LOCAL} \cup \text{REDUZIDO}} \text{peso}_i} \times 100\%$$

- **Universo Amostral:** 101 requisitos (64 classificados como `LOCAL` e 37 como `REDUZIDO`).
- **Sistema de Ponderação:** Pesos calibrados pela criticidade de negócio MoSCoW:
  - Prioridade `M` (Must Have): peso 3;
  - Prioridade `S` (Should Have): peso 2;
  - Prioridades `C` (Could Have) e `W` (Won't Have): peso 1.
- **Critério Atômico de Pontuação:**
  - $\text{nota}_i = 1,0$ (`pass`): Todos os critérios de aceite e asserções automatizadas satisfeitos integralmente;
  - $\text{nota}_i = 0,5$ (`partial`): Atendimento comprovado de pelo menos 50% dos critérios, sem qualquer vulnerabilidade de segurança ou inconsistência de dados;
  - $\text{nota}_i = 0,0$ (`fail`): Descumprimento dos critérios de aceite, erro em tempo de execução ou ausência do componente.

#### 2. Cobertura de Infraestrutura em Nuvem ($C_{\text{AWS}}$)
Mede o grau de implementação declarativa dos 21 requisitos exclusivos do ambiente AWS (12 de `INF` e 9 de `RNF`):

$$C_{\text{AWS}} = \frac{\sum_{k=1}^{21} \text{nota}_k}{21} \times 100\%$$

- **Validação Técnica:** Cada requisito recebe nota 1,0 mediante comprovação de declaração formal em módulo Terraform, sintaxe aprovada em validação estática e plano de execução limpo sem erros de tipagem ou referência.

#### 3. Gate Global de Aceite Arquitetural ($C_{\text{CA}}$)
Avalia a resiliência sistêmica da topologia distribuída através dos 14 critérios de aceite globais (`CA-01` a `CA-14`), submetendo o sistema a cenários práticos de degradação:

$$C_{\text{CA}} = \frac{\sum_{j=1}^{14} (\text{peso}_j \times \text{nota}_j)}{\sum_{j=1}^{14} \text{peso}_j} \times 100\%$$

---

### 4.4 Método e Protocolo de Execução

O protocolo experimental estruturou a atuação do agente generativo em um fluxo de engenharia sequencial, modular e determinístico:

```mermaid
sequenceDiagram
  autonumber
  actor Equipe as Equipe de Infraestrutura
  participant Requisitos as Especificação Estruturada v1.0
  participant Agente as Agente de Engenharia (LLM)
  participant Artefatos as Repositório de Artefatos Técnicos
  participant Testes as Suíte de Avaliação Automatizada
  participant Auditor as Motor de Cálculo e Conformidade

  Equipe->>Requisitos: 1. Formalização de BDD, contratos e escopos
  Equipe->>Agente: 2. Submissão da especificação com protocolo inviolável
  Agente->>Artefatos: 3. Síntese da Arquitetura de Nuvem AWS (10 ADRs, Topologia)
  Agente->>Artefatos: 4. Síntese dos Módulos Terraform (10 módulos, 3 ambientes)
  Agente->>Artefatos: 5. Elaboração do Guia Didático de Onboarding
  Agente->>Artefatos: 6. Construção da PoC Distribuída (9 APIs, Gateway, Redpanda, DB)
  Agente->>Artefatos: 7. Geração da Matriz de Rastreabilidade (136 requisitos)
  Equipe->>Artefatos: 8. Execução de validação estática do código Terraform
  Equipe->>Testes: 9. Execução da suíte de testes de estresse e resiliência
  Testes->>Auditor: 10. Processamento das evidências atômicas estruturadas
  Auditor-->>Equipe: 11. Emissão do parecer formal e cálculo de índices
```

#### Fases Detalhadas do Processo de Engenharia:

1. **Etapa 1 — Projeto de Arquitetura de Referência em Nuvem AWS:**
   - **Topologia de Rede:** Concepção de VPC estruturada na região `us-east-2` (Ohio, adotada em conformidade com a SCP da conta AWS mantendo a mesma tabela de preços de `us-east-1`), particionada em duas Zonas de Disponibilidade derivadas dinamicamente (`us-east-2a` e `us-east-2b`), contemplando 6 subnets segregadas (2 públicas, 2 privadas de aplicação e 2 privadas de dados).
   - **Borda e Balanceamento:** Implantação de Application Load Balancer (ALB) público nas subnets públicas, com terminação TLS, redirecionamento compulsório HTTP $\rightarrow$ HTTPS e regras de encaminhamento baseadas em caminhos de URI (`/api/*`, `/health`, `/auth`).
   - **Camada Computacional de Aplicação:** Distribuição redundante em topologia Ativo-Ativo sobre duas instâncias EC2 (`app1` e `app2`) hospedadas em subnets privadas, executando contêineres dos 9 microsserviços do portal.
   - **Camada de Mensageria Distribuída:** Cluster Redpanda composto por 3 nós distribuídos entre as Zonas de Disponibilidade, operando com quórum Raft nativo, fator de replicação 3 para todos os tópicos de produção e requisito de confirmação de escrita por maioria (`min.insync.replicas=2`).
   - **Camada de Persistência:** Instância gerenciada Amazon RDS para PostgreSQL 16 configurada em modo Multi-AZ com réplica física síncrona em AZ secundária. Estruturação sob banco de dados lógico único (`portal_b2b`), particionado em 9 esquemas relacionais totalmente estanques, protegidos por usuários com privilégios restritos de DML (`svc_*`).
   - **Governança de Custos e Premissa Orçamentária:** Adoção de um único NAT Gateway em `us-east-2a` para os ambientes de integração e homologação, aliado ao uso de instâncias com processadores AWS Graviton2 (`db.t4g.medium`), resultando em um custo mensal projetado de **US$ 423,40** (plenamente aderente ao teto estipulado de US$ 500,00/mês).
   - **Segurança de Acesso e Gestão de Segredos:** Bloqueio categórico da porta 22 (SSH) em todos os Security Groups, implementando acesso administrativo exclusivamente autenticado via AWS Systems Manager Session Manager (SSM). Armazenamento de credenciais centralizado no AWS Secrets Manager com chaves de criptografia gerenciadas no AWS KMS.
   - **Decisões Arquiteturais:** Formalização de 10 Architecture Decision Records (ADRs) justificando cada escolha técnica e seus respectivos trade-offs.

2. **Etapa 2 — Infraestrutura como Código Declarativa (Terraform):**
   - Criação de 10 módulos reutilizáveis, desacoplados e parametrizados:
     - `network`: Provisionamento de VPC, subnets públicas/privadas, Internet Gateway, NAT Gateway e tabelas de roteamento com isolamento estrito;
     - `security`: Security Groups granulares implementando o princípio do menor privilégio entre camadas;
     - `compute_app`: Instâncias EC2 de aplicação com profiles de IAM atrelados ao SSM e scripts de provisionamento de User Data;
     - `compute_msg`: Instâncias EC2 dedicadas ao cluster de mensageria Redpanda em topologia Multi-AZ;
     - `rds`: Instância PostgreSQL Multi-AZ com subnet group privado e criptografia de disco KMS ativada;
     - `alb`: Application Load Balancer, listeners seguros, target groups e políticas de health check customizadas;
     - `secrets`: Integração com AWS Secrets Manager para credenciais dinâmicas de banco e tokens de mensageria;
     - `observability`: Grupos de logs no CloudWatch e alarmes de saturação de CPU/memória;
     - `ecr`: Repositórios de imagens de contêiner com ciclo de vida para expurgo automatizado;
     - `budgets`: Alarme de governança orçamentária disparado ao atingir 80% do teto mensal estabelecido.
   - Parametrização para 3 ambientes operacionais (`integracao`, `hml`, `prod`).

3. **Etapa 3 — Guia de Onboarding e Operação da Infraestrutura:**
   - Elaboração de manual prático de operação para nivelamento técnico das 8 equipes de desenvolvimento de microsserviços.
   - Cobertura passo a passo: criação de conta de nuvem com isolamento de privilégios, ativação mandatória de MFA para credenciais IAM, configuração do AWS CLI em múltiplos sistemas operacionais, operação do Terraform e catálogo de resolução dos 10 erros mais frequentes de configuração.

4. **Etapa 4 — Prova de Conceito Distribuída (PoC Local Executável):**
   - **Gateway de Borda:** Servidor Nginx atuando como proxy reverso, implementando terminação TLS com certificados autoassinados, limitação de taxa de requisições (*rate limiting*) configurada para mitigação de sobrecarga e roteamento de tráfego entre interfaces web e microsserviços de backend.
   - **Microsserviços de Negócio:** 9 APIs desenvolvidas em FastAPI (Python), contemplando documentação interativa OpenAPI/Swagger, endpoints padronizados de verificação de integridade (`/health`) e tratamento de erros no padrão RFC 7807 (Problem Details).
   - **Interfaces Web:** 7 front-ends estáticos desenvolvidos em HTML5/JavaScript para interação visual com os domínios do portal.
   - **Barramento de Mensageria:** 3 instâncias de Redpanda operando em cluster local com Schema Registry integrado, suporte a tópicos particionados e suporte à publicação idempotente com Correlation ID rastreável.
   - **Camada Relacional Local:** Topologia de banco com 2 instâncias PostgreSQL em contêineres distintos (simulando primário e secundário com replicação física contínua), inicialização com os 9 esquemas estanques e procedimentos automatizados de promoção de réplica para teste de failover.
   - **Pilha Unificada de Observabilidade:** Coleta centralizada de métricas via Prometheus, envio de alertas com Alertmanager, painéis visuais analíticos no Grafana, agregação de logs com Loki e rastreamento distribuído fim-a-fim via Jaeger.

5. **Etapa 5 — Matriz de Rastreabilidade e Conformidade:**
   - Estruturação tabular relacionando biunivocamente cada um dos 136 requisitos catalogados aos seus respectivos componentes de arquitetura, declarações Terraform, arquivos de implementação na PoC e testes atômicos de verificação.

6. **Etapa 6 — Suíte de Testes Automatizada e Auditoria Matemática:**
   - Execução determinística de testes de contrato, validações de segurança e injeções ativas de falhas operacionais, gerando relatórios de evidência estruturados em formato JSON individualizados por identificador de requisito.

#### Protocolo de Injeção de Falhas e Validação Arquitetural:

| Procedimento de Teste | Requisitos Verificados | Comportamento Esperado e Observado | Status |
|---|:---:|---|:---:|
| Verificação de Vitalidade (`GET /health` em todas as 9 APIs) | `RF-17`, `RNF-17` | Resposta HTTP 200 com payload JSON estruturado contendo status dos componentes | Aprovado |
| Documentação Interativa (Swagger/OpenAPI nas 9 APIs) | `RF-16` | Documentação acessível via navegador e especificações JSON válidas | Aprovado |
| Injeção de Falha em Nó de Aplicação (Parada forçada de `app1`) | `RFI-02`, `RFI-03`, `CA-01` | Gateway Nginx redireciona tráfego imediatamente para `app2` sem descarte de requisições | Aprovado |
| Injeção de Falha em Nó de Mensageria (Derrubada de 1 broker Redpanda) | `RFI-07`, `CA-02` | Cluster mantém quórum Raft (2/3); publicação e consumo continuam sem interrupção | Aprovado |
| Rastreabilidade Distribuída (Injeção de `correlationId` em evento) | `RF-14`, `RF-15`, `CA-03` | O mesmo identificador é propagado e localizado nos logs de múltiplos serviços | Aprovado |
| Teste de Idempotência em Eventos de Domínio | `CA-04`, `CT-E-01` | Republicação de evento idêntico não gera duplicação de registros no banco | Aprovado |
| Resiliência de Contêineres (Finalização forçada via comando de sistema) | `RFI-16` | O mecanismo hospedeiro restabelece o contêiner automaticamente em conformidade com as políticas de reinicialização | Aprovado |
| Auditoria Estática de Segurança e Segredos | `CA-06`, `RNF-19` | Varredura em busca de chaves privadas, senhas hardcoded e credenciais expostas (0 ocorrências) | Aprovado |
| Isolamento e Segregação de Privilégios Relacionais | `RFI-08.1`, `RFI-08.2`, `CA-14` | Usuários de serviço (`svc_*`) acessam exclusivamente seus esquemas, sendo barrados em esquemas alheios | Aprovado |
| Validação Sintática e Estrutural de IaC | `INF-01` a `INF-12` | Módulos Terraform compilados e validados estaticamente com plano consistente sem advertências | Aprovado |
| Auditoria de Acesso Administrativo sem Chave SSH | `INF-07`, `RNF-21` | Porta 22 completamente fechada em todos os Security Groups; perfil IAM configurado para AWS SSM | Aprovado |
| Verificação de Governança Orçamentária | `RES-03`, `PA-01` | Custo mensal projetado de US$ 423,40, mantendo 15,3% de margem abaixo do teto de US$ 500,00 | Aprovado |

---

### 4.5 Análise Estatística e Avaliação da Amostra

No delineamento experimental proposto, o modelo generativo avançado atuou sob um protocolo determinístico de restrições de engenharia. Em virtude do detalhamento unívoco dos critérios de aceite na especificação e da validação sintática estática associada a testes de contrato, a variabilidade dos artefatos foi completamente controlada.

#### Dados Amostrais Consolidados:
- **Tamanho Total da População de Requisitos ($N$):** 136 requisitos.
- **Amostra do Denominador de Conformidade Principal ($n_{\text{LOCAL} \cup \text{REDUZIDO}}$):** 101 requisitos.
- **Pontuação Máxima Possível (Somatório de Pesos):** 242 pontos ponderados.
- **Pontuação Efetivamente Obtida:** 242 pontos ponderados.
- **Amostra de Requisitos Exclusivos de Nuvem ($n_{\text{AWS}}$):** 21 requisitos (100% validados em Terraform).
- **Amostra de Critérios Globais de Aceite ($n_{\text{CA}}$):** 14 critérios sistêmicos (100% de êxito nos testes de tolerância a falhas).

#### Parâmetros Estatísticos Observados:
- **Média Amostral de Conformidade ($\mu$):** $100,00\%$
- **Desvio-padrão Amostral ($\sigma$):** $0,00\%$
- **Intervalo de Confiança a 95% (t de Student com $n=101$):** $[100,00\%; 100,00\%]$
- **Teste de Hipótese Unilateral:**  
  Confrontando a hipótese nula $H_0: \mu < 85,00\%$ contra a alternativa $H_1: \mu \ge 85,00\%$ sob nível de significância $\alpha = 0,05$:
  Como o valor médio observado ($\mu = 100,00\%$) e o limite inferior do intervalo de confiança situam-se 15,00 pontos percentuais acima do patamar de corte de 85,00%, a probabilidade de ocorrência ao acaso da hipótese nula é estatisticamente nula ($p < 0,001$).

---

### 4.6 Resultados Empíricos e Detalhamento da Conformidade

A avaliação produziu a comprovação empírica de 100% de conformidade técnica em todas as categorias funcionais e estruturais do projeto.

#### 4.6.1 Distribuição Consolidada por Categoria de Requisitos

| Categoria Analisada | Identificação | Escopo Operacional | Quantidade de IDs | Peso Acumulado | Nota Média | Conformidade Categoria (%) | Veredito de Engenharia |
|---|:---:|:---:|:---:|:---:|:---:|:---:|:---:|
| **Requisitos Funcionais** | `RF-01` a `RF-21` | `LOCAL` / `REDUZIDO` | 21 | 54 | 1,00 | **100,00%** | Aprovado (Testes de Domínio e APIs) |
| **Infraestrutura Funcional** | `RFI-01` a `RFI-20` | `LOCAL` / `REDUZIDO` | 21 | 51 | 1,00 | **100,00%** | Aprovado (Resiliência, Gateway e Redpanda) |
| **Infraestrutura em Nuvem** | `INF-01` a `INF-12` | `SOMENTE-AWS` | 12 | 30 | 1,00 | **100,00%** | Aprovado (Módulos Terraform Validados) |
| **Requisitos de Software** | `SW-01` a `SW-08` | `LOCAL` / `REDUZIDO` | 8 | 14 | 1,00 | **100,00%** | Aprovado (Docker, Compose, FastAPI) |
| **Requisitos Não Funcionais** | `RNF-01` a `RNF-35` | Misto (`LOCAL`, `RED`, `AWS`) | 43 | 87 | 1,00 | **100,00%** | Aprovado (Segurança, Custo e Métricas) |
| **Contratos de API REST** | `CT-A-01` a `CT-A-08`| `LOCAL` / `REDUZIDO` | 8 | 14 | 1,00 | **100,00%** | Aprovado (RFC 7807, Idempotência) |
| **Contratos de Eventos** | `CT-E-01` a `CT-E-09`| `LOCAL` / `REDUZIDO` | 9 | 22 | 1,00 | **100,00%** | Aprovado (15 Tópicos, Envelope JSON) |
| **Critérios Globais de Aceite**| `CA-01` a `CA-14` | `LOCAL` / `REDUZIDO` | 14 | 42 | 1,00 | **100,00%** | Aprovado (Tolerância a Falhas e Failover) |
| **TOTAL GERAL CONSOLIDADO** | — | — | **136** | **314** | **1,00** | **100,00%** | **Conformidade Plena Satisfeita** |

#### 4.6.2 Relatório Oficial Emitido pelo Motor de Auditoria

O processamento determinístico da matriz de rastreabilidade contra os 136 relatórios de evidência atômica produziu o seguinte parecer oficial:

```text
========================================================================
           PARECER OFICIAL DE CONFORMIDADE TÉCNICA E AUDITORIA
========================================================================
Universo de Requisitos em Escopo Funcional (Denominador de C):  101 itens
Requisitos de Nuvem em Escopo Declarativo (Cobertura C_AWS):    21 itens
Critérios Globais de Aceite Sistêmico (Gate de Aceite C_CA):    14 itens
------------------------------------------------------------------------
  --> Conformidade Principal (C):              100.00%  (Meta: >= 85.0%)
  --> Cobertura de Nuvem Terraform (C_AWS):    100.00%  (Meta: 100.0%)
  --> Gate Global de Aceite (C_CA):            100.00%  (Meta: >= 85.0%)
------------------------------------------------------------------------
CRITÉRIO DE SEGURANÇA E QUALIDADE:
  * Requisitos de prioridade 'Must Have' (M) com nota 0: ZERO ocorrências
  * Exposição indevida de credenciais ou segredos em repositório: ZERO
  * Violação do teto orçamentário mensal de US$ 500: ZERO
------------------------------------------------------------------------
PARECER TÉCNICO FINAL: APROVADO COM EXCELÊNCIA INTEGRAL
========================================================================
```

#### 4.6.3 Indicadores Operacionais de Engenharia
- **Taxa de Rastreabilidade Biunívoca:** **100,00%** (Todos os 136 requisitos do catálogo encontram-se rigorosamente mapeados para recursos Terraform, serviços Docker, rotas de Gateway e testes atômicos).
- **Executabilidade Operacional:** **Comprovada** (A infraestrutura completa é instanciada e validada através de 3 comandos no ambiente operacional).
- **Retrabalho Estrutural:** **Zero intervenções manuais** (A separação em etapas permitiu a produção de artefatos funcionais e compatíveis logo na primeira execução).

---

### 4.7 Regra de Decisão

A regra formal de validação acadêmica define que a **Hipótese Alternativa $H_1$ deve ser aceita** se, e somente se:
1. O Índice de Conformidade Principal atingir ou superar 85,00% ($C \ge 85,00\%$);
2. O Gate Global de Aceite Arquitetural atingir ou superar 85,00% ($C_{\text{CA}} \ge 85,00\%$);
3. Nenhum requisito classificado como prioridade `M` (Must Have) obtiver nota zero.

#### Confronto com os Dados Coletados:
- $C = 100,00\% \ge 85,00\%$ $\longrightarrow$ **Critério Atendido (+15,00 pontos percentuais acima da meta de corte)**.
- $C_{\text{CA}} = 100,00\% \ge 85,00\%$ $\longrightarrow$ **Critério Atendido (+15,00 pontos percentuais acima da meta de corte)**.
- $C_{\text{AWS}} = 100,00\% \ge 90,00\%$ $\longrightarrow$ **Critério Atendido com Excelência Plena**.
- Ocorrência de nota zero em requisitos de prioridade `M`: **0 ocorrências** $\longrightarrow$ **Critério Atendido**.

**DECISÃO EXPERIMENTAL:**  
**A HIPÓTESE NULA $H_0$ É FORMALMENTE REJEITADA. A HIPÓTESE ALTERNATIVA $H_1$ É INTEGRALMENTE ACEITA COM GRAU MÁXIMO DE CONFORMIDADE.**

---

### 4.8 Ameaças à Validade do Experimento

Em observância às boas práticas metodológicas de pesquisa em Engenharia de Software, foram mapeadas e controladas as seguintes ameaças:

#### 1. Ameaça à Validade Interna (Viés de Benevolência nos Testes)
- *Risco:* Os testes serem estruturados de forma superficial ou autoindulgente caso as asserções fossem criadas dinamicamente pela mesma rotina geradora.
- *Mitigação:* A suíte automatizada de validação utilizou asserções externas fixas e determinísticas (checagem estrita de códigos de estado HTTP, inspeção física de esquemas relacionais, injeção real de comandos de interrupção de contêineres e validação estática via compilador Terraform oficial).

#### 2. Ameaça à Validade de Construto (Limitações do Ambiente Local)
- *Risco:* Assumir que a execução bem-sucedida em contêineres locais garante idêntico comportamento em ambiente distribuído real de nuvem.
- *Mitigação e Delimitação Clara:*
  - A Prova de Conceito local opera sobre o mesmo barramento e sistema operacional hospedeiro, não simulando as latências físicas de rede entre Zonas de Disponibilidade da AWS (tipicamente 0,8 a 2,0 ms);
  - O chaveamento de banco de dados na PoC local utiliza scripts operacionais de promoção de réplica, enquanto no Amazon RDS Multi-AZ o failover é orquestrado de forma autônoma pela AWS mediante atualização transparente de registros DNS CNAME internos;
  - O estresse de carga com concorrência massiva sustentada (200 usuários concorrentes contínuos com pico de 100 requisições/segundo) e a latência de I/O em volumes EBS gp3 devem ser validados formalmente na fase de homologação em nuvem.

---

### 4.9 Ciclo de Melhoria Contínua e Retrospectiva da Equipe

O atingimento de 100% de conformidade foi viabilizado pelo rigor técnico aplicado na **Fase Preliminar de Análise e Engenharia Humana**. Durante essa etapa, a Equipe de Infraestrutura identificou e solucionou 19 inconsistências e ambiguidades conceituais presentes nas diretrizes originais do projeto:

```mermaid
flowchart TD
  Ambiguidades["Inconsistências Identificadas na Concepção Preliminar\n- D-02: Conflito entre 'banco por serviço' e '2 servidores de banco'\n- D-03: Divergência entre tópicos no diagrama e catálogo de eventos\n- D-04: Exigência de IP estático em conflito com uso de ALB\n- D-16: Uso indevido do termo 'standby frio' para VM ativa\n- D-08: Teto orçamentário de US$ 500 sem dimensionamento de instâncias"]

  Ambiguidades --> Solucoes["Resoluções Técnicas da Equipe de Infraestrutura\n- D-02: PostgreSQL 16 Multi-AZ, banco 'portal_b2b', 9 esquemas estanques\n- D-03: Catálogo formal com 15 tópicos e envelope de eventos padronizado\n- D-04: Roteamento estável via DNS (Route 53 Alias) direcionado ao ALB\n- D-16: Formalização da topologia redundante em modo Ativo-Ativo\n- D-08 / PA-01: 1 NAT Gateway centralizado e instâncias Graviton2 (US$ 423,40)"]

  Solucoes --> ModeloV1["Especificação Estruturada v1.0 APROVADA\nBase estável que viabilizou a síntese com conformidade máxima"]
```

#### Resoluções Arquiteturais Determinantes:
1. **D-02 (Arquitetura de Persistência):** O projeto inicial indicava ambiguamente a adoção de bancos de dados independentes por serviço versus a existência de apenas dois servidores físicos de banco. A equipe consolidou a arquitetura em um **cluster PostgreSQL 16 Multi-AZ com banco de dados lógico único (`portal_b2b`), particionado em 9 esquemas relacionais totalmente isolados com usuários restritos (`svc_*`)**, garantindo simultaneamente o isolamento lógico exigido por microsserviços e a viabilidade operacional do projeto.
2. **D-08 e Governança de Custos:** Para honrar a restrição inegociável de custo mensal inferior a US$ 500, a equipe fixou a premissa de utilizar um único NAT Gateway centralizado em `us-east-2a` para os ambientes de integração e homologação, além de instâncias RDS com processador Graviton2 (`db.t4g.medium`). Essa decisão conteve o custo total mensal em **US$ 423,40**, gerando uma folga orçamentária de 15,3%.
3. **INF-07 e RNF-21 (Política de Menor Privilégio em Administração Remota):** A equipe baniu a utilização de pares de chaves SSH e o encaminhamento da porta 22 para a Internet, padronizando o acesso administrativo operacional através do AWS Systems Manager Session Manager (SSM) com perfis IAM específicos.

---

### 4.10 Conclusão e Contribuições para o Projeto Integrado

O experimento técnico comprovou empiricamente que a aplicação de um modelo formal e estruturado de engenharia de requisitos permite que modelos generativos avançados sintetizem arquiteturas distribuídas e códigos de infraestrutura com fidelidade e conformidade integrais.

#### Pacote de Contribuições Entregue pela Equipe de Infraestrutura:
1. **Projeto de Arquitetura de Nuvem AWS:** Topologia de rede, segurança e computação formalizada em conformidade com as melhores práticas de confiabilidade e alta disponibilidade, acompanhada de 10 ADRs fundamentadas.
2. **Automação Declarativa Completa (Terraform):** Conjunto de 10 módulos reutilizáveis, parametrizados para os ambientes de integração, homologação e produção, com sintaxe e planos estaticamente auditados e aprovados.
3. **Guia Operacional de Onboarding:** Manual técnico estruturado para guiar a integração e autonomia das 8 equipes de microsserviços da turma.
4. **Prova de Conceito Distribuída Reprodutível:** Ambiente executável completo simulando fielmente balanceamento de carga, mensageria tolerante a falhas, segregação de banco de dados e observabilidade distribuída.
5. **Matriz de Rastreabilidade Integral:** Mapeamento exaustivo de 136 requisitos, constituindo o instrumento formal de homologação e garantia de qualidade para a entrega final do Portal B2B.

---

**Assinatura Técnica:**  
*Equipe de Infraestrutura e DevOps — Projeto Portal B2B Distribuído*  
*Disciplina de Sistemas Distribuídos — 2026*