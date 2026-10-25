## 4. Relatório técnico do experimento

### 4.1 Problema e hipóteses
- **Questão:** um documento `REQUISITOS.md` padronizado permite que uma LLM gere arquitetura AWS, Terraform e PoC com conformidade ≥ 85%?
- **H0:** a conformidade média é < 85% (μ < 0,85).
- **H1:** a conformidade média é ≥ 85% (μ ≥ 0,85).

### 4.2 Variáveis
- **Independente:** versão do modelo (v0 sem estrutura × v1 do modelo da seção 2) e LLM utilizada.
- **Dependente:** conformidade C.
- **Controladas:** mesmos requisitos (documento anexado), mesmo prompt-mestre, temperatura fixa, mesma máquina de teste.

### 4.3 Métricas
- **C** = Σ(peso × nota) / Σ(peso), nos requisitos LOCAL e REDUZIDO.
- **C_terraform:** proporção dos requisitos SOMENTE-AWS cobertos por recursos que passam em `terraform validate` e `plan`.
- **Rastreabilidade:** % de IDs presentes na matriz gerada.
- **Executabilidade:** a PoC sobe com ≤ 3 comandos? (sim/não)
- **Retrabalho:** número de correções manuais necessárias.
- **Regra de nota:** cada requisito recebe nota por **teste automatizado** (1 se passa, 0 se falha, 0,5 se passa parcialmente). Quem avalia não é a LLM que gerou o código.

### 4.4 Método
1. Congelar `REQUISITOS.md` v1 (documento anexado convertido para AWS).
2. Executar **n ≥ 10 gerações independentes** (ex.: 5 por LLM em 2 LLMs), cada uma em sessão limpa.
3. Para cada geração: salvar a saída, rodar `docker compose up`, `terraform fmt/validate/plan` (com credenciais fictícias ou `-refresh=false`), e a suíte de testes.
4. Testes mínimos sugeridos para a PoC, cada um citando o ID verificado:

| Teste | Verifica |
|---|---|
| `GET /health` em cada serviço retorna 200 | RF-17 |
| Swagger acessível em cada API | RF-16 |
| Derrubar `app1`: 0 erros após 30 s pelo endereço único | RFI-02, RFI-03, CA "queda de uma VM" |
| Derrubar 1 broker: produzir e consumir continuam | RFI-07, CA "queda de broker" |
| Evento publicado com `correlationId` aparece nos logs de 2 serviços | RF-14, RF-15 |
| Evento duplicado não gera pedido duplicado | CA idempotência |
| `docker kill` do container: volta sozinho | RFI-16 |
| Segredo versionado: `grep`/gitleaks sem achados | CA credenciais |
| Roles distintas de admin, DDL e DML no Postgres | RFI-09 |

5. Registrar os resultados e comparar com o grupo controle (modelo v0, sem estrutura), se houver tempo.

### 4.5 Análise estatística
- Calcular a média, o desvio-padrão e o IC 95% (t de Student) de C.
- Teste t unilateral de uma amostra contra 0,85 (ou Wilcoxon se a normalidade falhar), com α = 0,05.
- Com n pequeno, reportar também o mínimo e o máximo.

### 4.6 Resultados (a preencher pela equipe)

| Execução | LLM | C (%) | C_terraform (%) | Rastreab. (%) | Sobe com ≤3 cmds | Correções manuais |
|---|---|---|---|---|---|---|
| 1 | | | | | | |
| … | | | | | | |
| 10 | | | | | | |
| **Média ± dp** | | | | | | |
| **IC 95%** | | | | | | |

Registre também a matriz por requisito (ID × nota) e os motivos de cada falha.

### 4.7 Regra de decisão
- **Hipótese H1 aceita** se média de C ≥ 85%, o limite inferior do IC 95% ≥ 85% (ou p < 0,05 no teste unilateral) e nenhum requisito `M` obtiver nota 0 em mais de 20% das execuções.
- Caso contrário, **rejeita-se H1** e se executa o ciclo de melhoria (próximo item).

### 4.8 Ameaças à validade
- Variabilidade estocástica das LLMs (mitigada com n ≥ 10 e temperatura fixa).
- Testes escritos pela própria LLM que gerou a PoC podem ser benevolentes (mitigar com a suíte de testes mantida pela equipe, fora do prompt).
- A PoC local não prova comportamento em escala AWS; RNF de carga só valem para o escopo reduzido.
- Possível viés por a equipe conhecer os requisitos ao ajustar o prompt.

### 4.9 Ciclo de melhoria (se C < 85%)
Para cada requisito com nota < 1, classifique a causa:
1. **Ambiguidade do requisito:** reescrever com valor numérico e critério de aceite.
2. **Prompt insuficiente:** reforçar o bloco 0 (ex.: exigir testes por ID).
3. **Limitação da LLM/tamanho de contexto:** gerar em etapas (primeiro arquitetura, depois Terraform, depois PoC).
4. **Requisito inviável localmente:** reclassificar para `REDUZIDO` ou `SOMENTE-AWS`, com justificativa registrada, e **nunca** apenas para melhorar o número.

Repita o experimento com a versão v+1 e documente o ganho de C.

### 4.10 Conclusão (a escrever após os dados)
Declare se H1 foi aceita, qual foi o ganho entre as iterações e quais mudanças do modelo mais pesaram.

---
