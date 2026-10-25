## 1. Processo: RESP-LLM (Requisitos → Especificação → PoC → Conformidade)

O processo tem 7 fases, em ciclos iterativos, e o artefato central é o documento `REQUISITOS.md` (seção 2).

| Fase | Atividade | Técnica | Saída |
|---|---|---|---|
| 1. Elicitação | Levantar necessidades, restrições e metas | Entrevistas, análise do documento-base, perguntas pendentes | Lista bruta |
| 2. Análise | Classificar (RF, RFI, RNF, restrição), remover ambiguidades, detectar lacunas | Checklist de qualidade (item abaixo) | Requisitos candidatos |
| 3. Especificação | Preencher o modelo com ID, prioridade, critério de aceite e método de verificação | Modelo do item 2 | `REQUISITOS.md` v0 |
| 4. Validação humana | Revisão por pares e checagem de rastreabilidade | Inspeção, "dry-run" de prompt | v1 aprovada |
| 5. Geração por LLM | A LLM gera (a) arquitetura AWS, (b) Terraform, (c) guia para iniciantes, (d) PoC local | Prompt-mestre (bloco 0 do modelo) | Pacote `/saida` |
| 6. Verificação | Executar a PoC e os testes automatizados contra cada critério de aceite | Script de conformidade | Matriz de conformidade |
| 7. Retrospectiva | Se C < 85%, classificar a causa: *defeito do requisito* ou *defeito da geração*; corrigir o artefato ou o prompt e repetir | Análise de causa raiz | v+1 do modelo |

**Checklist de qualidade da Fase 2.** Um requisito só entra se for:
- **atômico**, com uma única exigência;
- **verificável**, com teste binário ou métrica numérica;
- **não ambíguo**, sem termos como "rápido", "em segundos" ou "adequado" sem valor associado;
- **rastreável**, com ID único;
- **priorizado** (MoSCoW);
- **com escopo de PoC declarado** (`LOCAL`, `REDUZIDO` ou `SOMENTE-AWS`).
