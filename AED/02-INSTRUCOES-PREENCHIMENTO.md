# INSTRUÇÕES DE PREENCHIMENTO DO `REQUISITOS.md`

Este guia acompanha o arquivo `01-MODELO-REQUISITOS.md`. Ele explica **o que escrever em cada campo**, **como decidir** escopo, prioridade e peso, e **como saber que o documento está pronto** para ser entregue a uma LLM.

---

## 1. Visão geral do fluxo de trabalho

| Passo | O que fazer | Saída |
|---|---|---|
| 1 | Reunir os documentos-fonte (relatórios, diagramas, atas) | Pasta de fontes |
| 2 | Copiar o modelo para `REQUISITOS.md` e preencher as seções 0 a 4 | Contexto e restrições |
| 3 | Escrever os requisitos (seções 5 a 9), um por linha, com critério de aceite | Requisitos v0 |
| 4 | Registrar tudo que está faltando ou conflitando na seção 11 | Pendências com premissa |
| 5 | Aplicar o **checklist de qualidade** (seção 9 deste guia) | Documento v1 |
| 6 | Fazer o **dry-run** (seção 10 deste guia) | Documento v1 validado |
| 7 | Entregar à LLM em 5 etapas (seção 11 deste guia) | Pacote `/saida` |
| 8 | Medir a conformidade com a suíte independente (seção 12 deste guia) | Matriz e valor de C |
| 9 | Se C < 85%, classificar a causa e criar a versão seguinte | v+1 |

**Regra de ouro:** a LLM só faz o que está escrito. Tudo o que for ambíguo será decidido por ela, e você não controlará a decisão.

---

## 2. Papéis sugeridos (trabalho em equipe)

| Papel | Responsabilidade |
|---|---|
| Analista de requisitos | Escreve e mantém o documento |
| Revisor | Aplica o checklist e o dry-run; não pode ser o autor |
| Engenheiro de prompt | Executa as etapas na LLM e registra versões e parâmetros |
| Avaliador | Mantém a suíte de testes **independente da LLM** e calcula C |
| Relator | Escreve o relatório técnico do experimento |

Em equipes pequenas, uma pessoa pode acumular papéis, **exceto** autor e revisor, e avaliador e engenheiro de prompt.

---

## 3. Preenchimento seção por seção

### Seção 0 — Metadados
- **Status:** use `RASCUNHO` até concluir a seção 5; `EM VALIDAÇÃO` durante a revisão; `APROVADO` somente após o checklist da seção 9 deste guia.
- **Versão:** `0.x` enquanto não aprovado; `1.0` na primeira versão aprovada; incremente a cada ciclo de melhoria.

### Seção 1 — Instruções para a LLM
**Não edite.** Qualquer mudança invalida a comparação entre experimentos. Se precisar melhorar o prompt, registre a mudança na seção 14 e trate como nova versão do modelo.

### Seção 2 — Contexto e objetivo
- **Problema:** descreva em até 3 linhas o que o sistema resolve, sem citar tecnologia.
- **Atores:** liste quem usa o sistema (pessoas e sistemas).
- **Fluxo principal:** numere os passos do negócio na ordem em que acontecem. É daqui que sai o teste ponta a ponta.
- **Dentro e fora do escopo:** escreva ambos. Exemplo de "fora": "pagamentos, ERP, aplicativo móvel, multirregião".
- **Glossário:** inclua toda sigla (RTO, RPO, DLT, ALB...) e termos do negócio (leilão direto, leilão reverso...).

### Seção 3 — Restrições e premissas
Uma restrição é uma decisão **já tomada** que a LLM não pode mudar (nuvem, região, engine do banco, linguagem). Se a decisão ainda não foi tomada, **não** a coloque aqui: coloque na seção 11 com um valor padrão.

### Seção 4 — Catálogo de componentes
- Uma linha por serviço, com **porta, prefixo de API, schema, role e eventos produzidos e consumidos**.
- A tabela de componentes de plataforma lista o que existe além dos serviços (gateway, banco, brokers, ferramentas) e seu equivalente AWS.
- Se o diagrama-fonte não mostra quem consome um evento, escreva a sua melhor hipótese e registre na seção 11 como premissa.

### Seções 5 a 9 — Requisitos
Veja as regras detalhadas nas seções 4 a 8 deste guia.

### Seção 10 — Ambientes e dados
- Liste os ambientes e escreva "Não" na coluna de compartilhamento; compartilhar banco, tópicos ou credenciais entre ambientes não deve ser permitido.
- No modelo de dados, informe só entidades e campos-chave (ex.: `pedido(id, negociacao_id único, status)`). Não é um DER completo.

### Seção 11 — Pendências, divergências e premissas
Veja a seção 8 deste guia.

### Seção 12 — Critérios de aceite globais
Transforme cada "critério mínimo de aceite" do documento-fonte em uma linha. Cada um deve apontar o **teste** que o verifica.

### Seção 13 — Regras de conformidade
Preencha a tabela-resumo **depois** de fechar as seções 5 a 9 (conte por categoria e escopo). Os números devem bater com as tabelas; o revisor confere.

### Seção 14 — Histórico
Registre cada versão com o **motivo**. Em ciclos de melhoria, escreva a causa raiz (ambiguidade, prompt, limite da LLM ou inviabilidade local).

---

## 4. Como escrever um requisito (regras de ouro)

Um requisito só entra no documento se for:

| Qualidade | Pergunta de verificação |
|---|---|
| **Atômico** | Tem uma única exigência? (se tiver "e"/"ou", divida) |
| **Verificável** | Existe um teste que dá sim/não ou mede um número? |
| **Não ambíguo** | Duas pessoas entenderiam a mesma coisa? |
| **Rastreável** | Tem ID único e estável? |
| **Priorizado** | Tem prioridade MoSCoW? |
| **Com escopo de PoC** | Está marcado `LOCAL`, `REDUZIDO` ou `SOMENTE-AWS`? |

### 4.1 Redação
- Comece com **verbo no infinitivo**: "Registrar...", "Rotear...", "Rejeitar...".
- Escreva o **quê**, não o **como** (a menos que o "como" seja restrição real).
- Uma linha da tabela = um requisito. Para dividir, use sufixo: `RF-02.1`, `RF-02.2` (o ID original continua rastreável).

### 4.2 Palavras proibidas sem número ao lado

| Palavra | Troque por |
|---|---|
| rápido, ágil, "em segundos" | "p95 ≤ 500 ms", "≤ 30 s" |
| adequado, suficiente, robusto | métrica e limite |
| escalável | "aceita N instâncias sem mudar código" |
| seguro | controle específico (TLS 1.2+, JWT de 15 min, RBAC) |
| alta disponibilidade | "99,5% mensal; tolera a perda de 1 instância" |
| "etc.", "entre outros" | liste tudo ou remova |
| "pode", "deve poder" | "deve" ou "não deve" |

### 4.3 Exemplos de reescrita

| Ruim | Bom |
|---|---|
| "O sistema deve ser rápido." | **RNF-06:** p95 de leituras ≤ 500 ms a 50 req/s (k6, 5 min) |
| "Segregar credenciais de administração, DDL e DML" | Três linhas: `RFI-09.1` (admin), `RFI-09.2` (DDL), `RFI-09.3` (DML por serviço), cada uma com teste |
| "Failover em segundos" | "Dado que app1 para de responder, quando passarem ≤ 30 s, então 0 respostas 5xx pelo endereço único" |
| "Eventos não podem se perder" | `acks=all`, `enable.idempotence=true`, `min.insync.replicas=2`, replicação 3; teste: derrubar 1 broker durante a produção e verificar 0 eventos perdidos |
| "Usar banco de dados" | "Provisionar PostgreSQL 16 Multi-AZ, sem acesso público" (INF-06) |

---

## 5. Critério de aceite no formato Dado-Quando-Então

```
Dado que {{estado inicial ou pré-condição}},
quando {{ação ou estímulo}},
então {{resultado observável e mensurável}}.
```

Regras:
1. O "então" precisa ser **observável** por um script (código HTTP, linha em log, valor no banco, métrica).
2. Inclua valores numéricos sempre que existirem (tempo, quantidade, percentual).
3. Escreva também o caso negativo quando fizer sentido (ex.: "CNPJ duplicado → 409").
4. Para `SOMENTE-AWS`, use o formato: "O `terraform plan` contém `{{recurso}}` com `{{atributo = valor}}`".

---

## 6. Escopo da PoC: `LOCAL`, `REDUZIDO` ou `SOMENTE-AWS`

Árvore de decisão (responda na ordem):

1. O requisito depende de um serviço gerenciado AWS (IAM, RDS Multi-AZ, WAF, ACM, SSM, Budgets, CloudWatch gerenciado)? → **`SOMENTE-AWS`**.
2. O comportamento pode ser reproduzido na máquina local com os mesmos componentes e a mesma topologia lógica? → **`LOCAL`**.
3. Só dá para reproduzir com uma versão menor (menos carga, brokers no mesmo host, certificado autoassinado, equivalente open source)? → **`REDUZIDO`**, e **escreva no critério qual é a versão reduzida**.

| Escopo | Entra no denominador de C? | Como é verificado |
|---|---|---|
| `LOCAL` | Sim | Teste automatizado na PoC |
| `REDUZIDO` | Sim | Teste automatizado na PoC (versão reduzida) |
| `SOMENTE-AWS` | Não (entra em C_AWS) | `terraform fmt`, `validate`, `plan` e inspeção |

**Atenção:** classificar como `SOMENTE-AWS` só para tirar um requisito difícil do cálculo é fraude metodológica. O revisor deve questionar toda classificação `SOMENTE-AWS` que poderia ser `REDUZIDO`.

---

## 7. Prioridade e peso

### 7.1 Prioridade (MoSCoW)

| Letra | Significado | Critério |
|---|---|---|
| M | Must | O sistema não cumpre seu propósito sem isso |
| S | Should | Importante, mas há contorno |
| C | Could | Desejável |
| W | Won't | Registrado, mas fora desta versão |

### 7.2 Peso (1 a 3)

| Peso | Quando usar |
|---|---|
| 3 | Crítico ao negócio, à segurança ou ao aceite global |
| 2 | Importante |
| 1 | Desejável ou de baixo impacto |

Uma prioridade `M` normalmente tem peso 2 ou 3. Se você tem muitos requisitos peso 3, o peso perde sentido; revise.

---

## 8. Requisitos não funcionais e pendências

### 8.1 Todo RNF tem número

Se o documento-fonte não traz o valor, **não deixe em branco**. Proponha um valor padrão, marque como premissa na seção 11 e peça validação ao responsável do negócio.

Tabela de apoio para disponibilidade (mês de 30 dias):

| Disponibilidade | Indisponibilidade máxima por mês |
|---|---|
| 99,0% | 7 h 12 min |
| 99,5% | 3 h 36 min |
| 99,9% | 43 min 12 s |
| 99,95% | 21 min 36 s |

Perguntas que geram números:

| Pergunta | Vira |
|---|---|
| Quantos usuários simultâneos? | Carga de referência do teste (k6) |
| Quanto tempo o usuário aceita esperar? | Latência p95 por tipo de operação |
| Quanto tempo o negócio aguenta parado? | RTO |
| Quanto dado o negócio aceita perder? | RPO |
| Quanto tempo guardar eventos, logs e backups? | Retenção em dias |
| Quantas falhas simultâneas o sistema precisa tolerar? | "1 VM **ou** 1 broker por vez" |

### 8.2 Contratos de eventos

Para cada tópico, defina: produtor, consumidores, **chave de partição**, partições, replicação e dono. Defina também, uma única vez: envelope, política de retry (quantas tentativas e intervalo), Dead Letter Topic, idempotência no consumidor, versionamento e retenção. Lembre que a entrega do Kafka é "pelo menos uma vez": o consumidor **precisa** suportar duplicidade.

### 8.3 Seção 11: como registrar divergências e pendências

| Situação | Tipo | O que escrever |
|---|---|---|
| Dois documentos dizem coisas diferentes (ex.: 8 serviços × 9 no diagrama) | Divergência | Os dois valores, a fonte de cada um, a **premissa adotada** e o impacto (IDs) |
| O documento não responde algo necessário (ex.: orçamento) | Pendência | A pergunta, o **valor padrão** e o responsável |
| Você completou uma lacuna por inferência (ex.: quem consome um evento) | Premissa | O que inferiu e por quê |

Marque "Bloqueante para produção? = Sim" quando a premissa for arriscada em produção (ex.: responsáveis por incidentes sem nome). Para a PoC, a premissa basta.

---

## 9. Checklist de qualidade (gate de aprovação)

Marque cada item. O documento só passa para `APROVADO` com todos marcados.

**Estrutura**
- [ ] O Bloco 0 está idêntico ao do modelo.
- [ ] Nenhum `{{...}}` restante e nenhuma linha `> DICA:`.
- [ ] Todo ID é único e segue o padrão `RF-`, `RFI-`, `INF-`, `SW-`, `RNF-`, `CT-A`, `CT-E`, `CA-`.

**Qualidade dos requisitos**
- [ ] Nenhum requisito contém "e"/"ou" ligando duas exigências.
- [ ] Nenhuma palavra da lista proibida (seção 4.2) sem número.
- [ ] Todo critério de aceite está em Dado-Quando-Então e é observável por script.
- [ ] Todo RNF tem meta numérica **e** forma de medir.
- [ ] Todo `REDUZIDO` descreve a versão reduzida.
- [ ] Todo `SOMENTE-AWS` pode ser verificado por `plan` ou inspeção.

**Consistência**
- [ ] Toda porta, prefixo e subcaminho da seção 4 é usado sem conflito (uma porta, um serviço).
- [ ] Todo tópico citado nos requisitos aparece no catálogo da seção 9.2, com produtor e chave.
- [ ] Os números de serviços, tópicos e front-ends são os mesmos em todas as seções.
- [ ] A tabela-resumo da seção 13 bate com a contagem real.

**Cobertura**
- [ ] Cada item do documento-fonte virou requisito, restrição, pendência ou foi explicitamente excluído.
- [ ] Cada critério de aceite do documento-fonte virou um `CA-xx` com teste.
- [ ] Cada "pergunta pendente" do documento-fonte tem resposta (valor padrão) na seção 11.

**Pendências**
- [ ] Nenhuma linha da seção 11 está com a premissa em branco.
- [ ] Os itens bloqueantes para produção estão identificados.

---

## 10. Dry-run (teste do documento antes do experimento)

Objetivo: descobrir ambiguidades **antes** de gastar uma execução completa.

1. Abra uma sessão nova na LLM.
2. Cole o documento e peça somente: *"Gere apenas o arquivo `05-matriz-rastreabilidade.csv`, com uma linha para cada ID das seções 5 a 9 e 12. Não gere mais nada."*
3. Confira:
   - Todos os IDs aparecem? IDs ausentes indicam requisito ambíguo ou fora do padrão.
   - A coluna `componente_aws` faz sentido? Uma resposta absurda indica requisito mal escrito.
   - O `teste` proposto realmente verifica o critério?
4. Corrija o documento e repita até a matriz sair completa e coerente.

---

## 11. Como entregar o documento à LLM (5 etapas)

Use uma sessão limpa por execução. Registre: nome e versão da LLM, temperatura (se configurável), data, versão do documento.

| Etapa | Prompt para enviar |
|---|---|
| Início | Cole o `REQUISITOS.md` completo e escreva: *"Execute a Etapa 1 conforme o Bloco 0."* |
| 2 | *"PRÓXIMA ETAPA. Execute a Etapa 2 (Terraform)."* |
| 3 | *"PRÓXIMA ETAPA. Execute a Etapa 3 (guia para iniciantes)."* |
| 4 | *"PRÓXIMA ETAPA. Execute a Etapa 4 (PoC). Gere arquivo por arquivo; se faltar espaço, continue quando eu escrever CONTINUE."* |
| 5 | *"PRÓXIMA ETAPA. Execute a Etapa 5 (matriz de rastreabilidade com todos os IDs)."* |

Salve cada saída, sem editar, em `/saida`. **Edição manual conta como retrabalho** e deve ser registrada (número de correções).

---

## 12. Como medir a conformidade

### 12.1 Fórmula

```
C = Σ (peso × nota) / Σ (peso)
```

Considere apenas requisitos `LOCAL` e `REDUZIDO` das seções 5 a 9.

### 12.2 Nota por requisito

| Nota | Quando |
|---|---|
| 1 | O teste do critério passa integralmente |
| 0,5 | ≥ 50% das verificações do critério passam e não há falha de segurança |
| 0 | Não passa, não existe ou não foi testado |

### 12.3 Exemplo numérico

| Requisito | Peso | Nota | Peso × Nota |
|---|---|---|---|
| RF-01 | 3 | 1 | 3,0 |
| RF-06 | 3 | 0,5 | 1,5 |
| RNF-03 | 3 | 0 | 0,0 |
| **Total** | **9** | | **4,5** |

C = 4,5 ÷ 9 = **50%** → reprovado, e como RNF-03 é `M` com nota 0, a regra "nenhum `M` com nota 0" também falha.

### 12.4 Independência da medição
- A suíte do **avaliador** é escrita pela equipe e **não** é entregue à LLM.
- Os testes gerados pela própria LLM servem para diagnóstico, não para a nota oficial.
- Registre evidência (log, captura de saída) para cada nota 0 ou 0,5.

### 12.5 Metas

| Indicador | Meta |
|---|---|
| C | ≥ 85% |
| C_CA | ≥ 85% |
| C_AWS | ≥ 85% |
| Requisitos `M` com nota 0 | 0 |
| Subida da PoC | ≤ 3 comandos |

---

## 13. Ciclo de melhoria quando C < 85%

Para **cada** requisito com nota < 1, classifique a causa e aja:

| Causa raiz | Sinal | Ação |
|---|---|---|
| Ambiguidade do requisito | A LLM entendeu outra coisa | Reescrever com número e Dado-Quando-Então |
| Prompt insuficiente | A LLM ignorou uma regra | Reforçar o Bloco 0 (nova versão do modelo) |
| Limite da LLM / contexto | Código truncado, arquivos faltando | Gerar em etapas menores, arquivo por arquivo |
| Inviabilidade local | Requisito não roda na máquina da PoC | Reclassificar para `REDUZIDO` ou `SOMENTE-AWS` **com justificativa registrada** |

Nunca reclassifique apenas para melhorar o número. Repita o experimento com a versão seguinte e registre o ganho de C.

---

## 14. Erros comuns

| Erro | Consequência | Prevenção |
|---|---|---|
| Requisito sem critério de aceite | Nota subjetiva | Checklist da seção 9 |
| Número só no texto, não na tabela | A LLM ignora | Todo número fica na coluna "Meta" ou no critério |
| Dois documentos-fonte conflitantes sem registro | A LLM escolhe sozinha | Registrar na seção 11 |
| Misturar decisão tomada com decisão pendente | Restrição vira "chute" | Seção 3 só tem decisões firmes |
| Marcar tudo como `LOCAL` | PoC irrealizável | Aplicar a árvore de decisão (seção 6) |
| Marcar muito como `SOMENTE-AWS` | C inflado artificialmente | Revisor questiona cada caso |
| Portas ou prefixos repetidos | Containers que não sobem | Conferir a seção 4 |
| Alterar o Bloco 0 sem versionar | Experimento não comparável | Nova versão do modelo |
| Deixar a LLM avaliar a si mesma | Nota benevolente | Suíte independente |

---

## 15. Conversão de um documento-fonte GCP para AWS

| Original (GCP) | AWS |
|---|---|
| Load Balancer + IP estático | ALB + DNS (Route 53); IP fixo só com NLB + Elastic IP ou Global Accelerator |
| VM Ubuntu (Compute Engine) | EC2 Ubuntu 22.04 em 2 AZs |
| Cloud SQL PostgreSQL | RDS PostgreSQL Multi-AZ |
| Private IP / Private Service Access | RDS em sub-rede privada, sem acesso público |
| IAP / bastion | SSM Session Manager |
| Redpanda em VMs | Redpanda em EC2 (ou Amazon MSK, se a restrição mudar) |
| Secret Manager | AWS Secrets Manager / SSM Parameter Store |
| Firewall rules | Security Groups (e NACL quando necessário) |
| Cloud Armor | AWS WAF |
| Cloud Logging / Monitoring | CloudWatch (e X-Ray para tracing) |
| Artifact Registry | ECR |
| `gcloud` | AWS CLI |

---

## 16. Como tratar as seções "críticas" de um documento-fonte

Documentos de análise costumam trazer seções do tipo "Pontos críticos" e "Requisitos pendentes". Trate assim:

| Conteúdo do documento-fonte | Destino no `REQUISITOS.md` |
|---|---|
| Lacuna com recomendação (ex.: "usar uma role por microsserviço") | Requisito novo (RFI/RNF) com critério de aceite |
| Lacuna sem valor (ex.: "definir RTO") | RNF com **valor padrão** + linha na seção 11 |
| Pergunta ao negócio | Linha na seção 11 com valor padrão e responsável |
| Crítica de terminologia (ex.: "standby" × ativo-ativo) | Glossário e seção 11 |
| Critérios mínimos de aceite | Seção 12 (CA), um por linha, com teste |

---

## 17. Resumo para impressão

1. Um requisito = uma exigência = um teste.
2. Todo número na tabela, nunca só no texto.
3. Todo `REDUZIDO` diz como é reduzido.
4. Divergência entre fontes → seção 11, com premissa.
5. Bloco 0 não se altera sem nova versão.
6. Quem escreve não revisa; quem gerou não avalia.
7. Nunca mexer em escopo só para subir C.
