---
name: api-contract-designer
description: Projeta contratos REST, RPC, webhooks ou eventos com versionamento, validacao, idempotencia e envelopes de erro. Use quando o usuario pedir para desenhar endpoints, payloads, rate limits, headers de auth ou specs de integracao.
---
# api-contract-designer
## Resumo
Especifica contratos de API ambiguos, regras de validacao, paginacao, codigos de erro e evolucao retrocompativel.
## Quando Usar
- Criar novas rotas, comandos/webhooks de bot ou payloads entre servicos
- Padronizar respostas de erro, status HTTP e semantica de retry
- Revisar breaking changes antes de versionar
## Passos
1. Defina recursos, acoes, requisitos de auth e chaves de idempotencia para chamadas mutaveis.
2. Especifique schemas de requisicao/resposta, campos obrigatorios, tipos e limites.
3. Padronize envelopes de erro (codigo, mensagem, flag de retry, correlation ID).
4. Documente rate limits, cursores de paginacao e politica de depreciacao/versionamento.
5. Inclua exemplos concretos de sucesso, falha de validacao e conflito.
## Armadilhas Comuns
- Retorne 4xx para erros do cliente e reserve 5xx para falhas internas do servidor.
- Evite remover campos silenciosamente ao evoluir schemas; documente mudancas aditivas.
