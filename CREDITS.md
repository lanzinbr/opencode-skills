# Créditos

Este repositório empacota 506 skills no formato Agent Skills (`skills/<nome>/SKILL.md`). As pastas foram copiadas sem alteração de conteúdo; os créditos e licenças de cada uma valem como descrito abaixo.

## github/awesome-copilot

- Repositório: <https://github.com/github/awesome-copilot>
- Licença: MIT (Copyright GitHub, Inc.), texto completo preservado em [`LICENSES/awesome-copilot-MIT.txt`](LICENSES/awesome-copilot-MIT.txt)
- Consulta: 30/12/2026, commit `ea868734db309b254d2aad21a2e6bc04b71f2304` (branch `main`)
- **487 das 506 skills** têm o mesmo nome de pasta que a pasta `skills/` do awesome-copilot nessa data.
- O nome em comum não garante conteúdo idêntico byte a byte: a cópia local pode ter sido editada, resumida ou adaptada em relação ao upstream. Para a versão oficial atual de cada skill, consulte o repositório upstream.
- Créditos aos autores e contribuidores do awesome-copilot.

## Skills locais (19)

Estas pastas não existiam na pasta `skills/` do awesome-copilot na data da consulta e fazem parte do acervo local empacotado aqui:

- `api-contract-designer`
- `architecture-blueprint`
- `bot-app-ux-engineer`
- `bug-hunter-triage`
- `clean-3d-art-director`
- `design-system-architect`
- `docs-and-runbook-writer`
- `multi-agent-swarm`
- `performance-profiler`
- `prompt-eval-engineer`
- `rea-analysis-optimization`
- `rea-artifact-format`
- `rea-bug-fix`
- `rea-changelog-update`
- `rea-ci-tests-audit`
- `rea-tool-design`
- `reverse-engineer-anything`
- `security-hardening-audit`
- `test-strategy-engineer`

Algumas delas podem ter sido derivadas de ideias ou trechos de skills do awesome-copilot; quando houver arquivo de licença próprio na pasta, ele vale.

## Licenças individuais preservadas

Estas skills trazem arquivos `LICENSE`, `LICENSE.txt` ou `NOTICE` próprios dentro da pasta, copiados junto com o restante do conteúdo:

- `agent-architecture/LICENSE.txt`
- `anti-ui-slop/LICENSE`
- `anti-ui-slop/NOTICE`
- `appinsights-instrumentation/LICENSE.txt`
- `azure-resource-visualizer/LICENSE.txt`
- `azure-role-selector/LICENSE.txt`
- `lightweight-charts-react-components/LICENSE`
- `logicapps-custom-code-net10-migration/LICENSE`
- `quality-playbook/LICENSE.txt`
- `resemble-detect/LICENSE`
- `scout-issue/LICENSE`
- `web-performance-investigation/LICENSE`
- `winmd-api-search/LICENSE.txt`

Quando a licença da pasta divergir da MIT, a licença da pasta prevalece para aquela skill.

## Licença do empacotamento e escopo

O `LICENSE` da raiz traz o texto MIT padrão (Copyright (c) 2026 opencode-skills contributors) e cobre apenas o empacotamento deste repositório: `README.md`, instaladores (`install.ps1`, `install.sh`), `CREDITS.md` e a organização do catálogo.

Cada skill em `skills/` mantém a licença que já vem na própria pasta (arquivos `LICENSE`, `LICENSE.txt` ou `NOTICE`, listados acima) e essas licenças prevalecem sobre a MIT do empacotamento para as respectivas skills. As skills originadas do github/awesome-copilot estão sob a licença MIT do upstream, reproduzida em `LICENSES/awesome-copilot-MIT.txt`; a nota de escopo que antes ficava no topo do `LICENSE` foi movida para esta seção para o GitHub detectar o `LICENSE` raiz como MIT.

## Nota sobre o fixture `.env`

`skills/foundry-agentic-loop/evals/fixtures/rapid-locked/.env` é um fixture didático de avaliação, com valores fictícios (IDs zerados e `localhost`). Não contém segredo real e foi mantido porque a skill o usa como exemplo.
