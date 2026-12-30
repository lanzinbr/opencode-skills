---
name: performance-profiler
description: Analisa latencia, consumo de memoria, gargalos de CPU, queries N+1 e bundles com planos orientados a medicao. Use quando o usuario pedir para otimizar velocidade, reduzir RAM/CPU, ajustar queries ou fazer profiling de codigo lento.
---
# performance-profiler
## Resumo
Identifica gargalos reais usando metricas de profiling antes de alterar codigo e aplica otimizacoes direcionadas com comparacao antes/depois.
## Quando Usar
- Diagnostico de endpoints lentos, loops pesados, vazamentos de memoria ou UI travando
- Otimizacao de indices de banco, batching, cache ou limites de concorrencia
- Definicao de SLOs e linhas de base para testes de carga
## Passos
1. Levante metricas base (latencia p50/p95/p99, throughput, pico de memoria) e orcamento alvo.
2. Isole o gargalo dominante antes de mexer em micro-otimizacoes.
3. Aplique melhorias algoritmicas, de query, batching ou cache com regras claras de invalidacao.
4. Limite concorrencia, filas e tamanho de payloads para evitar picos de latencia de cauda.
5. Remeca sob carga equivalente e registre os trade-offs.
## Armadilhas Comuns
- Cachear dados obsoletos sem TTL ou invalidacao gera bugs piores que queries lentas.
- Nunca otimize sem benchmark ou trace reproduzivel.
