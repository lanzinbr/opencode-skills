---
name: docs-and-runbook-writer
description: Escreve READMEs, notas de arquitetura, changelogs, guias de API e runbooks de incidente a partir de codigo real. Use quando o usuario pedir documentacao, guias de onboarding, passos de setup ou runbooks operacionais.
---
# docs-and-runbook-writer
## Resumo
Produz documentacao tecnica objetiva e runbooks operacionais ancorados em comandos reais e modos de falha.
## Quando Usar
- Documentar repositorio, bot, CLI ou fluxo de deploy
- Escrever runbooks de resposta a incidentes com comandos de diagnostico e rollback
- Resumir breaking changes e passos de migracao
## Passos
1. Identifique o leitor (novo contribuidor, operador ou integrador) e o objetivo exato dele.
2. Comece por pre-requisitos, setup e um exemplo minimo funcional.
3. Documente variaveis de configuracao, padroes e comandos seguros nao destrutivos.
4. Adicione secoes de troubleshooting ligadas a assinaturas reais de erro e rollback.
5. Mantenha exemplos sincronizados com as interfaces atuais e remova instrucoes obsoletas.
## Armadilhas Comuns
- Comandos nao verificados destroem confianca rapido; marque placeholders explicitamente.
- Separe visao conceitual de procedimentos operacionais passo a passo.
