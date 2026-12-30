---
name: bug-hunter-triage
description: Diagnostica bugs de forma sistematica isolando passos de reproducao, causa raiz, casos de borda, regressao e correcoes minimas. Use quando o usuario relatar erros, crashes, stack traces, race conditions, bots quebrados ou comportamento inesperado.
---
# bug-hunter-triage
## Resumo
Faz triagem de defeitos do sintoma ate a causa raiz verificada, com patches minimos e planos de teste seguros contra regressao.
## Quando Usar
- Investigar excecoes, timeouts, falhas silenciosas ou corrupcao de estado
- Revisar diffs ou pull requests em busca de regressao antes do merge
- Montar checklist de reproducao e verificacao para um bug reportado
## Passos
1. Capture sintomas exatos, entradas, ambiente e comportamento esperado vs. real.
2. Reproduza a falha no menor escopo possivel antes de editar codigo.
3. Separe causa raiz de sintomas secundarios e liste hipoteses plausiveis.
4. Aplique a menor correcao que resolve a causa raiz sem alterar contratos nao relacionados.
5. Adicione ou descreva testes unitarios, de integracao e de borda para provar a correcao.
## Armadilhas Comuns
- Nao silencie excecoes com blocos try/except amplos apenas para limpar logs.
- Sempre valide entradas nulas/vazias, retries e condicoes de contorno.
