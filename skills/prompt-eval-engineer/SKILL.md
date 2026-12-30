---
name: prompt-eval-engineer
description: Cria, versiona e avalia prompts, schemas de ferramentas e instrucoes de agentes usando rubricas e casos de regressao. Use quando o usuario pedir para melhorar prompts, reduzir alucinacoes, testar tool calling ou fazer benchmark de agentes.
---
# prompt-eval-engineer
## Resumo
Transforma prompts soltos em especificacoes estruturadas e testaveis com schemas de saida claros e suites de falha.
## Quando Usar
- Corrigir formatacao inconsistente, over-triggering ou chamadas de ferramenta perdidas
- Montar conjuntos de teste dourados e rubricas para fluxos com LLM
- Comprimir instrucoes de sistema sem perder precisao
## Passos
1. Separe restricoes de sistema, instrucoes da tarefa, exemplos e dados de entrada.
2. Defina schemas de saida exatos e comportamento de recusa/fallback para entradas ambiguas.
3. Crie casos variados cobrindo caminho feliz, bordas, frases adversariais e armadilhas de formato.
4. Avalie saidas com criterios objetivos e categorias de erro, nao apenas impressao.
5. Itere uma mudanca por vez e mantenha apenas edicoes que elevem a taxa de aprovacao.
## Armadilhas Comuns
- Regras contraditorias em prompts causam obediencia aleatoria; resolva conflitos explicitamente.
- Exemplos few-shot longos demais sufocam o contexto da tarefa e aumentam a latencia.
