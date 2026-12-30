---
name: test-strategy-engineer
description: Projeta suites de testes unitarios, integracao, contrato e E2E com fixtures e mocks. Use quando o usuario pedir cobertura de testes, casos de borda, planos de QA, correcao de testes flaky ou regressao.
---
# test-strategy-engineer
## Resumo
Monta planos de teste deterministicos e suites automatizadas focadas em caminhos criticos e modos de falha.
## Quando Usar
- Adicionar testes antes ou depois de refatoracao ou bug fix
- Diagnosticar testes flaky, problemas de tempo ou mocks frageis
- Definir gates de release e prioridades de cobertura
## Passos
1. Liste jornadas criticas, invariantes e fronteiras com dependencias externas.
2. Equilibre testes unitarios rapidos para logica com testes de integracao focados em I/O e contratos.
3. Desenhe fixtures para cenarios vazios, malformados, limites, concorrencia e retry.
4. Remova nao determinismo de tempo/rede com relogios explicitos, stubs e estado isolado.
5. Reporte lacunas de cobertura e os proximos testes de maior valor.
## Armadilhas Comuns
- Mockar tudo pode esconder incompatibilidades reais de serializacao ou schema.
- Mantenha assercoes focadas no comportamento observavel, nao em detalhes internos privados.
