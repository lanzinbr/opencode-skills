#!/bin/sh
# opencode-skills installer for Linux, macOS, WSL and Git Bash.
#
# Uso:
#   curl -fsSL https://raw.githubusercontent.com/lanzinbr/opencode-skills/main/install.sh | bash
#   curl -fsSL https://raw.githubusercontent.com/lanzinbr/opencode-skills/main/install.sh | bash -s -- --agent claude
#
# Opcoes: --dest PASTA | --agent opencode|claude|copilot|codex|agents | --force
set -eu

ZIP_URL_DEFAULT="https://github.com/lanzinbr/opencode-skills/releases/latest/download/opencode-skills.zip"
ZIP_URL="${OPENCODE_SKILLS_ZIP_URL:-$ZIP_URL_DEFAULT}"
AGENT="opencode"
DEST=""
FORCE=0
WORKDIR=""

usage() {
  cat <<'EOF'
opencode-skills installer

Uso:
  install.sh [--agent NOME] [--dest PASTA] [--force]

Opcoes:
  --agent NOME   opencode (padrao), claude, copilot, codex ou agents
                 codex e agents usam ~/.agents/skills
  --dest PASTA   pasta de destino (sobrescreve o preset do agente)
  --force        sobrescreve as skills que ja existem no destino
  -h, --help     mostra esta ajuda

Exemplos:
  curl -fsSL https://raw.githubusercontent.com/lanzinbr/opencode-skills/main/install.sh | bash
  curl -fsSL https://raw.githubusercontent.com/lanzinbr/opencode-skills/main/install.sh | bash -s -- --agent claude
EOF
}

cleanup() {
  if [ -n "${WORKDIR:-}" ] && [ -d "$WORKDIR" ]; then
    rm -rf "$WORKDIR"
  fi
}

download() {
  url="$1"
  out="$2"
  if command -v curl >/dev/null 2>&1; then
    if curl -fsSL --retry 3 --connect-timeout 20 -o "$out" "$url"; then
      return 0
    fi
  fi
  if command -v wget >/dev/null 2>&1; then
    if wget -q -O "$out" "$url"; then
      return 0
    fi
  fi
  return 1
}

extract_zip() {
  zipfile="$1"
  destdir="$2"

  if command -v unzip >/dev/null 2>&1; then
    if unzip -q -o "$zipfile" -d "$destdir" >/dev/null 2>&1; then
      return 0
    fi
  fi
  if command -v tar >/dev/null 2>&1; then
    if tar -xf "$zipfile" -C "$destdir" >/dev/null 2>&1; then
      return 0
    fi
  fi
  if command -v tar.exe >/dev/null 2>&1; then
    if tar.exe -xf "$zipfile" -C "$destdir" >/dev/null 2>&1; then
      return 0
    fi
  fi
  if command -v python3 >/dev/null 2>&1; then
    if python3 -m zipfile -e "$zipfile" "$destdir" >/dev/null 2>&1; then
      return 0
    fi
  fi
  if command -v python >/dev/null 2>&1; then
    if python -m zipfile -e "$zipfile" "$destdir" >/dev/null 2>&1; then
      return 0
    fi
  fi
  return 1
}

while [ "$#" -gt 0 ]; do
  case "$1" in
    --dest)
      if [ "$#" -lt 2 ]; then
        printf 'erro: --dest exige um caminho\n' >&2
        exit 2
      fi
      DEST="$2"
      shift 2
      ;;
    --dest=*)
      DEST="${1#--dest=}"
      shift
      ;;
    --agent)
      if [ "$#" -lt 2 ]; then
        printf 'erro: --agent exige um valor\n' >&2
        exit 2
      fi
      AGENT="$2"
      shift 2
      ;;
    --agent=*)
      AGENT="${1#--agent=}"
      shift
      ;;
    --force|-f)
      FORCE=1
      shift
      ;;
    --url)
      if [ "$#" -lt 2 ]; then
        printf 'erro: --url exige um valor\n' >&2
        exit 2
      fi
      ZIP_URL="$2"
      shift 2
      ;;
    --url=*)
      ZIP_URL="${1#--url=}"
      shift
      ;;
    -h|--help)
      usage
      exit 0
      ;;
    *)
      printf 'erro: opcao desconhecida: %s\n' "$1" >&2
      usage >&2
      exit 2
      ;;
  esac
done

case "$AGENT" in
  opencode|claude|copilot|codex|agents) ;;
  *)
    printf 'erro: agente invalido: %s (use opencode, claude, copilot, codex ou agents)\n' "$AGENT" >&2
    exit 2
    ;;
esac

if [ -z "${HOME:-}" ]; then
  printf 'erro: variavel HOME nao definida\n' >&2
  exit 1
fi

if [ -n "$DEST" ]; then
  case "$DEST" in
    "~/"*) DEST="$HOME/${DEST#\~/}" ;;
    "~") DEST="$HOME" ;;
  esac
else
  case "$AGENT" in
    opencode) DEST="$HOME/.config/opencode/skills" ;;
    claude) DEST="$HOME/.claude/skills" ;;
    copilot) DEST="$HOME/.copilot/skills" ;;
    codex|agents) DEST="$HOME/.agents/skills" ;;
  esac
fi

if [ -e "$DEST" ] && [ ! -d "$DEST" ]; then
  printf 'erro: o destino existe e nao e uma pasta: %s\n' "$DEST" >&2
  exit 1
fi

trap cleanup 0
trap 'cleanup; exit 130' INT
trap 'cleanup; exit 143' TERM

if command -v mktemp >/dev/null 2>&1; then
  WORKDIR="$(mktemp -d "${TMPDIR:-/tmp}/opencode-skills.XXXXXX")"
else
  WORKDIR="${TMPDIR:-/tmp}/opencode-skills.$$"
  mkdir -p "$WORKDIR"
fi

ZIPFILE="$WORKDIR/opencode-skills.zip"
EXTRACTDIR="$WORKDIR/extract"
mkdir -p "$EXTRACTDIR"

printf 'opencode-skills installer\n'
printf '  Origem:  %s\n' "$ZIP_URL"
printf '  Destino: %s\n' "$DEST"
printf 'Baixando o zip da release...\n'

if ! download "$ZIP_URL" "$ZIPFILE"; then
  printf 'erro: falha ao baixar %s (verifique a conexao e se curl ou wget estao instalados)\n' "$ZIP_URL" >&2
  exit 1
fi
if [ ! -s "$ZIPFILE" ]; then
  printf 'erro: o zip baixado esta vazio\n' >&2
  exit 1
fi

printf 'Extraindo...\n'
if ! extract_zip "$ZIPFILE" "$EXTRACTDIR"; then
  printf 'erro: nao foi possivel extrair o zip (instale unzip, tar ou python3)\n' >&2
  exit 1
fi

SRCDIR="$EXTRACTDIR/skills"
if [ ! -d "$SRCDIR" ]; then
  printf 'erro: o zip baixado nao contem a pasta skills/\n' >&2
  exit 1
fi

mkdir -p "$DEST"

added=0
updated=0
skipped=0
total=0

for src in "$SRCDIR"/*; do
  [ -d "$src" ] || continue
  [ -f "$src/SKILL.md" ] || continue
  name=$(basename "$src")
  total=$((total + 1))
  target="$DEST/$name"
  if [ -e "$target" ]; then
    if [ "$FORCE" -eq 1 ]; then
      rm -rf "$target"
      if ! cp -R "$src" "$target"; then
        printf 'erro: falha ao copiar %s\n' "$name" >&2
        exit 1
      fi
      updated=$((updated + 1))
    else
      skipped=$((skipped + 1))
    fi
  else
    if ! cp -R "$src" "$target"; then
      printf 'erro: falha ao copiar %s\n' "$name" >&2
      exit 1
    fi
    added=$((added + 1))
  fi
done

if [ "$total" -eq 0 ]; then
  printf 'erro: nenhuma skill (pasta com SKILL.md) foi encontrada no zip\n' >&2
  exit 1
fi

printf '\nResumo:\n'
printf '  Destino:          %s\n' "$DEST"
printf '  Skills no pacote: %s\n' "$total"
printf '  Novas:            %s\n' "$added"
printf '  Atualizadas:      %s\n' "$updated"
printf '  Ignoradas:        %s\n' "$skipped"
if [ "$skipped" -gt 0 ] && [ "$FORCE" -eq 0 ]; then
  printf '  Dica: use --force para sobrescrever as skills que ja existem.\n'
fi
printf 'Concluido.\n'
exit 0
