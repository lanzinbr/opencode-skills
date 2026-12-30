# opencode-skills

Catálogo com **506 skills** no formato aberto Agent Skills (`SKILL.md` + frontmatter YAML) para usar em agentes de código: OpenCode, Claude Code, GitHub Copilot CLI, Codex e qualquer outro que leia `~/.agents/skills`.

As skills vêm do projeto [github/awesome-copilot](https://github.com/github/awesome-copilot) (MIT) e de um conjunto local. São 506 pastas, 1.678 arquivos, cerca de 19 MB descompactadas e 7 MB no zip da release.

- Repositório: <https://github.com/lanzinbr/opencode-skills>
- Última release: <https://github.com/lanzinbr/opencode-skills/releases/latest>
- Zip direto: <https://github.com/lanzinbr/opencode-skills/releases/latest/download/opencode-skills.zip>
- Checksums: <https://github.com/lanzinbr/opencode-skills/releases/latest/download/SHA256SUMS>

## Instalação em 1 linha

O instalador baixa o zip da última release, extrai e copia as skills para a pasta do agente. Não precisa de git, admin nem clonar nada. O padrão é OpenCode (`~/.config/opencode/skills`).

**Windows (PowerShell 5.1 ou superior):**

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -Command "irm https://raw.githubusercontent.com/lanzinbr/opencode-skills/main/install.ps1 | iex"
```

**Linux / macOS (bash):**

```bash
curl -fsSL https://raw.githubusercontent.com/lanzinbr/opencode-skills/main/install.sh | bash
```

Por padrão, skills que já existem no destino **não** são sobrescritas. O instalador mostra quantas foram instaladas, atualizadas e ignoradas, e pode ser rodado de novo sem problema.

### Outro agente, outra pasta ou sobrescrever

Windows (PowerShell), trocando o agente:

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -Command "& ([scriptblock]::Create((irm https://raw.githubusercontent.com/lanzinbr/opencode-skills/main/install.ps1))) -Agent claude"
```

Linux / macOS (bash), trocando o agente:

```bash
curl -fsSL https://raw.githubusercontent.com/lanzinbr/opencode-skills/main/install.sh | bash -s -- --agent claude
```

Para sobrescrever skills existentes, acrescente `-Force` (PowerShell) ou `--force` (bash). Para escolher a pasta manualmente, use `-Dest 'C:\minha\pasta'` ou `--dest ~/minha/pasta` (tem precedência sobre o agente).

## Destinos por agente

| Agente | `-Agent` / `--agent` | Linux / macOS | Windows |
| --- | --- | --- | --- |
| OpenCode | `opencode` (padrão) | `~/.config/opencode/skills` | `%USERPROFILE%\.config\opencode\skills` |
| Claude Code | `claude` | `~/.claude/skills` | `%USERPROFILE%\.claude\skills` |
| GitHub Copilot CLI | `copilot` | `~/.copilot/skills` | `%USERPROFILE%\.copilot\skills` |
| Codex (OpenAI) | `codex` | `~/.agents/skills` | `%USERPROFILE%\.agents\skills` |
| Universal | `agents` | `~/.agents/skills` | `%USERPROFILE%\.agents\skills` |

Notas:

- `~/.agents/skills` é lido por OpenCode, Copilot CLI e Codex ao mesmo tempo; é a opção `agents` para instalar uma vez só.
- No Codex, `~/.agents/skills` é o caminho pessoal canônico atual; `~/.codex/skills` é legado.
- O OpenCode também lê `~/.claude/skills` e `~/.agents/skills` como compatibilidade, então uma instalação para `claude`, `copilot` ou `agents` já aparece nele.

## Prompt pronto para enviar à outra IA

Copie o bloco abaixo e mande para a IA que vai instalar:

```text
Baixe e instale as skills deste repositório: https://github.com/lanzinbr/opencode-skills

No Windows (PowerShell 5.1+), rode:
powershell -NoProfile -ExecutionPolicy Bypass -Command "irm https://raw.githubusercontent.com/lanzinbr/opencode-skills/main/install.ps1 | iex"

No Linux/macOS (bash), rode:
curl -fsSL https://raw.githubusercontent.com/lanzinbr/opencode-skills/main/install.sh | bash

O padrão instala em ~/.config/opencode/skills (OpenCode). Para outro agente, use -Agent (PowerShell) ou --agent (bash) com opencode, claude, copilot, codex ou agents. Se preferir, baixe o zip https://github.com/lanzinbr/opencode-skills/releases/latest/download/opencode-skills.zip, extraia e copie o CONTEÚDO de skills/ (as 506 subpastas, não a pasta skills em si) para dentro da pasta de skills do agente (ex.: ~/.claude/skills, ~/.copilot/skills, ~/.agents/skills). Não sobrescreva skills existentes sem me avisar.
```

## Instalação manual (sem rodar script)

1. Baixe o zip: <https://github.com/lanzinbr/opencode-skills/releases/latest/download/opencode-skills.zip>
2. Extraia. Dentro dele está a pasta `skills/` com as 506 pastas de skills (mais `README.md`, `LICENSE`, `CREDITS.md` e `LICENSES/`).
3. Crie a pasta de destino do seu agente (veja a tabela acima) e copie o conteúdo de `skills/` (as 506 subpastas, não a pasta `skills` em si) para dentro dela.

O resultado correto é `<destino>/<nome-da-skill>/SKILL.md`. Se ficar `<destino>/skills/<nome-da-skill>/SKILL.md`, você copiou a pasta `skills` em vez do conteúdo dela; mova as subpastas um nível acima.

Windows (PowerShell):

```powershell
$zip = "$env:TEMP\opencode-skills.zip"
$tmp = "$env:TEMP\opencode-skills-extract"
$dest = "$env:USERPROFILE\.config\opencode\skills"
Invoke-WebRequest -Uri "https://github.com/lanzinbr/opencode-skills/releases/latest/download/opencode-skills.zip" -OutFile $zip -UseBasicParsing
Expand-Archive -LiteralPath $zip -DestinationPath $tmp -Force
New-Item -ItemType Directory -Force -Path $dest | Out-Null
Copy-Item "$tmp\skills\*" $dest -Recurse -Force
```

Linux / macOS:

```bash
tmp="$(mktemp -d)"
curl -fsSL -o "$tmp/opencode-skills.zip" https://github.com/lanzinbr/opencode-skills/releases/latest/download/opencode-skills.zip
unzip -q "$tmp/opencode-skills.zip" -d "$tmp/extract"
mkdir -p ~/.config/opencode/skills
cp -R "$tmp/extract/skills/." ~/.config/opencode/skills/
```

Para conferir o zip antes de usar, compare o SHA-256 com o arquivo `SHA256SUMS` da release.

## Opções dos instaladores

| PowerShell (`install.ps1`) | bash (`install.sh`) | Efeito |
| --- | --- | --- |
| `-Agent <nome>` | `--agent <nome>` | Escolhe o destino: `opencode`, `claude`, `copilot`, `codex`, `agents` |
| `-Dest <pasta>` | `--dest <pasta>` | Define a pasta de destino (ignora o preset do agente) |
| `-Force` | `--force` | Substitui a pasta inteira das skills que já existem no destino |
| — | `--help` | Mostra a ajuda do `install.sh` |

Comportamento nos dois instaladores:

- Sem `Force`, só entram skills novas; as que já existem são ignoradas e contadas no resumo.
- Com `Force`, a pasta de cada skill do pacote é removida e copiada de novo (arquivos antigos não sobram).
- O resumo mostra: skills no pacote, novas, atualizadas e ignoradas.
- Código de saída `0` só quando tudo deu certo; erro de download, extração ou cópia retorna código diferente de zero.
- O PowerShell baixa com `Invoke-WebRequest` (fallback `curl.exe` e `WebClient`) e extrai com `.NET ZipFile` (fallback `Expand-Archive` e `tar.exe`).
- O bash baixa com `curl` (fallback `wget`) e extrai com `unzip`, `tar`/`tar.exe` ou `python3 -m zipfile` (fallback `python`).

## Estrutura do repositório

```text
opencode-skills/
├── skills/                  # 506 pastas de skill (cada uma com SKILL.md)
│   ├── 3d-printing/
│   │   ├── SKILL.md
│   │   └── scripts/check-gcode.py
│   ├── qdrant-scaling/
│   │   ├── SKILL.md
│   │   └── scaling-data-volume/   # sub-skills referenciadas pelo SKILL.md
│   │       └── horizontal-scaling/SKILL.md
│   └── ...
├── install.ps1              # instalador Windows (PowerShell 5.1+)
├── install.sh               # instalador Linux/macOS/WSL/Git Bash (sh)
├── README.md
├── CREDITS.md               # origem, créditos, licenças individuais e escopo
├── LICENSE                  # MIT do empacotamento (texto padrão)
├── LICENSES/
│   └── awesome-copilot-MIT.txt   # MIT do github/awesome-copilot (upstream)
├── SHA256SUMS               # hash do zip da release
├── .gitattributes
└── .gitignore
```

O zip da release contém `skills/`, `README.md`, `LICENSE`, `CREDITS.md` e `LICENSES/awesome-copilot-MIT.txt`.

## Como funciona a descoberta

Cada agente varre a pasta de skills e trata **cada subpasta de primeiro nível** como uma skill independente. A pasta precisa ter um `SKILL.md` com frontmatter YAML:

```markdown
---
name: nome-da-skill
description: O que a skill faz e quando usar.
---

Instruções em Markdown...
```

O agente usa `name` e `description` para decidir quando carregar a skill e só lê o corpo do `SKILL.md` na hora de usar. Os arquivos e scripts de apoio (`scripts/`, `references/`, `assets/` etc.) ficam dentro da pasta da skill e são referenciados pelo próprio `SKILL.md`; subpastas com outro `SKILL.md` (como as de `qdrant-*`) fazem parte da skill principal e não são carregadas como skills separadas. A pasta `skills/` deste repositório não inclui a subpasta `skills/` extra que existe na origem; as 506 pastas ficam todas no primeiro nível.

Formas de chamar: o OpenCode carrega automaticamente pelo `description`; no Claude Code e no Copilot CLI dá para invocar com `/nome-da-skill`; no Codex use `/skills` ou `$nome-da-skill`.

## Atualizar, reinstalar e remover

- **Atualizar:** rode o instalador de novo. Sem `Force`, ele só acrescenta skills novas; com `Force`, todas as 506 são regravadas com a versão da última release.
- **Conferir o que veio:** o resumo do instalador mostra o total e quantas foram instaladas, atualizadas ou ignoradas.
- **Remover uma skill:** apague a pasta dela no destino (ex.: `~/.config/opencode/skills/nome-da-skill`). As 506 pastas estão listadas em `skills/` neste repositório.
- **Remover tudo:** apague a pasta de destino inteira, se você não tiver skills próprias nela. Comandos `/skills` variam por agente: no Claude Code, `/skills` lista e alterna a visibilidade das skills (não apaga arquivos); no GitHub Copilot CLI, `/skills` gerencia as skills, incluindo `/skills remove`. Na dúvida, remover é apagar a pasta da skill no destino.

## Licença e créditos

- O empacotamento deste repositório (README, instaladores, `CREDITS.md` e organização do catálogo) é licenciado em MIT, veja [LICENSE](LICENSE). O escopo está detalhado em [CREDITS.md](CREDITS.md).
- Cada skill em `skills/` mantém a licença que já vem na própria pasta (arquivos `LICENSE`, `LICENSE.txt` ou `NOTICE`). Essas licenças prevalecem sobre a MIT do empacotamento.
- A maior parte das skills vem do [github/awesome-copilot](https://github.com/github/awesome-copilot), sob licença MIT (Copyright GitHub, Inc.), com o texto completo em [LICENSES/awesome-copilot-MIT.txt](LICENSES/awesome-copilot-MIT.txt). Detalhes de origem, data da consulta e as 19 skills locais estão em [CREDITS.md](CREDITS.md).

## Segurança

Skills são instruções e arquivos executáveis em potencial. Leia o `SKILL.md` (e scripts referenciados) antes de rodar algo que você não conheça. O instalador não executa nenhuma skill: só baixa o zip, extrai e copia pastas.
