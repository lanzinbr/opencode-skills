---
name: architecture-blueprint
description: Projeta arquiteturas de sistemas, fronteiras de servico, fluxos de dados, trade-offs e planos de migracao. Use quando o usuario perguntar como estruturar um projeto, escolher stack, escalar sistemas ou refatorar monolitos.
---
# architecture-blueprint
## Resumo
Produz arquiteturas pragmaticas com fronteiras explicitas, modos de falha e matriz de trade-offs.
## Quando Usar
- Iniciar um novo repositorio, API, bot ou pipeline de automacao
- Avaliar trade-offs entre filas, bancos, caches ou alvos de deploy
- Planejar refatoracoes ou migracoes sem downtime
## Passos
1. Esclareca requisitos funcionais, orcamento de latencia/throughput e restricoes operacionais.
2. Desenhe fronteiras de componentes e propriedade de dados (caminhos sincronos vs. assincronos).
3. Documente 2-3 opcoes viaveis com pros, contras e custo operacional; escolha um padrao.
4. Mapeie modos de falha, backpressure, idempotencia e caminhos de rollback.
5. Defina marcos e criterios de aceite para a fase 1.
## Armadilhas Comuns
- Evite microsservicos distribuidos quando um monolito modular resolve a escala com clareza.
- Torne efeitos colaterais idempotentes onde existirem retries ou webhooks.
