---
name: multi-agent-swarm
description: Orquestra um fluxo multi-agente de 10 papeis em um projeto decompondo tarefas, definindo contratos de handoff, rodando checks e consolidando saidas. Use quando o usuario pedir multiplos agentes, enxame, delegacao de esquadrao ou execucao paralela em projeto.
---
# multi-agent-swarm
## Resumo
Coordena ate 10 papeis especializados em um projeto com propriedade clara, schemas e sintese sem conflito.
## Quando Usar
- Planejar ou executar builds complexos (UI, backend, dados, testes, seguranca, docs)
- Rodar revisoes multidisciplinares antes do release
- Gerar blueprint de prompts/orquestracao para runners externos
## Passos
1. Atribua os 10 papeis: Orquestrador, Spec de Produto, Arquiteto, UI Designer, Dev Front, Dev Back, QA/Bordas, Seguranca, Performance e Docs/Release.
2. Defina entradas, saidas e propriedade de arquivos/modulos para cada papel sem sobreposicao.
3. Execute trilhas independentes primeiro (spec, tokens, schemas, matriz de testes) e depois integracao.
4. Rode auditoria de conflitos e contratos entre papeis antes de aceitar mudancas.
5. Entregue resumo consolidado com decisoes, riscos abertos e proximos passos.
## Armadilhas Comuns
- Em um unico chat, a separacao de papeis e simulada em sequencia; para workers reais em paralelo, exporte os contratos para fila ou runner externo.
- Nunca permita que dois papeis alterem a mesma interface sem schema compartilhado.
