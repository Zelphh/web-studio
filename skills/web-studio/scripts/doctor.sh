#!/usr/bin/env bash
# web-studio doctor: diz quais ferramentas do estúdio estão disponíveis.
# Só lê; não instala nem altera nada. Saída: uma linha por item, OK / FALTA / AVISO.
#
# Uso: doctor.sh [--agent claude|codex|auto]   (padrão: auto)

set -u

agent="auto"
while [ $# -gt 0 ]; do
  case "$1" in
    --agent) agent="${2:-auto}"; shift 2 ;;
    --agent=*) agent="${1#*=}"; shift ;;
    *) shift ;;
  esac
done

if [ "$agent" = "auto" ]; then
  if [ "${CLAUDECODE:-}" = "1" ]; then agent="claude"
  elif env | grep -q '^CODEX_'; then agent="codex"
  else agent="ambos"; fi
fi

ok()   { printf '  OK     %-22s %s\n' "$1" "$2"; }
miss() { printf '  FALTA  %-22s %s\n' "$1" "$2"; }
warn() { printf '  AVISO  %-22s %s\n' "$1" "$2"; }
have() { command -v "$1" >/dev/null 2>&1; }

has_skill() { # nome dir...
  local name="$1"; shift
  for d in "$@"; do [ -f "$d/$name/SKILL.md" ] && return 0; done
  return 1
}

echo "web-studio doctor (agente: $agent)"
echo

# --- Base ---------------------------------------------------------------
if have node; then ok "node" "$(node -v)"; else miss "node" "instale Node 20+"; fi
if [ "${CODEX_SANDBOX_NETWORK_DISABLED:-}" = "1" ]; then
  warn "rede" "desligada no sandbox do Codex: 21st, npm e npx vão falhar ou pedir aprovação"
fi

# --- Claude Code ----------------------------------------------------------
check_claude() {
  echo "Claude Code"
  if ! have claude; then warn "claude" "CLI não encontrada; pulando"; echo; return; fi
  local plugins; plugins="$(claude plugin list 2>/dev/null || true)"
  local skills=("$HOME/.claude/skills" ".claude/skills")

  local p
  for p in hallmark astryx unslop; do
    if printf '%s' "$plugins" | grep -q "$p@" || has_skill "$p" "${skills[@]}"; then
      ok "$p" "instalado"
    else
      miss "$p" "veja references/fallbacks.md (coluna Claude Code)"
    fi
  done
  for p in hairline-create hairline-adopt; do
    if has_skill "$p" "${skills[@]}"; then ok "$p" "instalada"
    else miss "$p" "npx skills add lucasmarkes/hairline --global --agent claude-code"; fi
  done
  for p in impeccable web-animation-design web-design-guidelines ui-ux-pro-max playwright-cli; do
    if has_skill "$p" "${skills[@]}"; then ok "$p" "instalada"
    else miss "$p" "veja as skills de design e validação no README"; fi
  done

  local mcp; mcp="$(claude mcp get 21st 2>/dev/null | grep -i 'status' | sed 's/^ *//' || true)"
  if [ -z "$mcp" ]; then miss "21st (MCP)" "não registrado; veja o README"
  elif printf '%s' "$mcp" | grep -qi 'connected'; then ok "21st (MCP)" "$mcp"
  else warn "21st (MCP)" "$mcp"; fi
  if [ -n "${API_KEY_21ST:-}" ]; then ok "21st (MCP key)" "API_KEY_21ST definida"
  else miss "21st (MCP key)" "crie em https://21st.dev/settings/api-keys e exporte API_KEY_21ST"; fi

  local sl; sl="$(find "$HOME/.claude/plugins" "$HOME/.claude/skills" -path '*hallmark*' -name sloplint.mjs -print -quit 2>/dev/null || true)"
  if [ -n "$sl" ]; then ok "hallmark sloplint" "$sl"
  else warn "hallmark sloplint" "não encontrado; rota A sem lint automático"; fi
  echo
}

# --- Codex ---------------------------------------------------------------
check_codex() {
  echo "Codex"
  if ! have codex && [ ! -d "$HOME/.codex" ]; then warn "codex" "não encontrado; pulando"; echo; return; fi
  local skills=("$HOME/.agents/skills" ".agents/skills" "$HOME/.codex/skills")

  local p
  for p in hallmark astryx unslop hairline-create hairline-adopt impeccable web-animation-design web-design-guidelines ui-ux-pro-max playwright-cli; do
    if has_skill "$p" "${skills[@]}"; then ok "$p" "instalada"
    else miss "$p" "veja references/fallbacks.md (coluna Codex)"; fi
  done

  if grep -qs -E '^\[mcp_servers\.("?21st"?)\]' "$HOME/.codex/config.toml"; then ok "21st (MCP)" "configurado em ~/.codex/config.toml"
  else miss "21st (MCP)" "21st init --client codex --write"; fi

  local sl=""
  for d in "${skills[@]}"; do [ -f "$d/hallmark/scripts/sloplint.mjs" ] && { sl="$d/hallmark/scripts/sloplint.mjs"; break; }; done
  if [ -n "$sl" ]; then ok "hallmark sloplint" "$sl"
  else warn "hallmark sloplint" "não encontrado; rota A sem lint automático"; fi
  echo
}

case "$agent" in
  claude) check_claude ;;
  codex)  check_codex ;;
  *)      check_claude; check_codex ;;
esac

# --- Comandos (servem aos dois agentes) ---------------------------------
echo "Comandos"
if have python3; then ok "python3" "disponível para UI/UX Pro Max"
else miss "python3" "necessário para a busca de UI/UX Pro Max"; fi
if have playwright-cli; then ok "Playwright CLI" "comando disponível"
else miss "Playwright CLI" "npm i -g @playwright/cli"; fi

if have astryx; then ok "astryx" "$(astryx --version 2>/dev/null | tail -1)"
else miss "astryx" "npm i -g @astryxdesign/cli"; fi

if have 21st; then
  who="$(timeout 15 21st whoami 2>&1 | head -1 || true)"
  if printf '%s' "$who" | grep -qi 'not logged'; then
    miss "21st (login)" "rode '21st login' num terminal interativo, sem sudo"
  else
    ok "21st" "$who"
  fi
else
  miss "21st" "npm i -g @21st-dev/cli"
fi

echo
echo "Itens em FALTA: siga references/fallbacks.md. Para instalar tudo: scripts/install.sh do repositório."
