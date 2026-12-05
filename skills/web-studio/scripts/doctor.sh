#!/usr/bin/env bash
# web-studio doctor: diz quais ferramentas do estúdio estão disponíveis.
# Só lê; não instala nem altera nada. Saída: uma linha por item, OK / FALTA / AVISO.

set -u

ok()   { printf '  OK     %-22s %s\n' "$1" "$2"; }
miss() { printf '  FALTA  %-22s %s\n' "$1" "$2"; }
warn() { printf '  AVISO  %-22s %s\n' "$1" "$2"; }

have() { command -v "$1" >/dev/null 2>&1; }

echo "web-studio doctor"
echo

# --- Base ---------------------------------------------------------------
if have node; then ok "node" "$(node -v)"; else miss "node" "instale Node 20+"; fi

# --- Plugins do Claude Code ----------------------------------------------
plugins=""
if have claude; then
  plugins="$(claude plugin list 2>/dev/null || true)"
else
  warn "claude" "CLI não encontrada; não dá para checar plugins"
fi

check_plugin() { # nome-exibido padrão comando-de-instalação
  if printf '%s' "$plugins" | grep -q "$2"; then ok "$1" "plugin instalado"
  else miss "$1" "$3"; fi
}
if [ -n "$plugins" ]; then
  check_plugin "hallmark (plugin)" "hallmark@" "claude plugin marketplace add Nutlope/hallmark && claude plugin install hallmark@hallmark"
  check_plugin "astryx (plugin)"   "astryx@"   "claude plugin marketplace add meta/astryx && claude plugin install astryx@astryx"
  check_plugin "unslop (plugin)"   "unslop@"   "claude plugin install unslop"
fi

# sloplint do Hallmark (usado na entrega da rota A)
sloplint="$(find "$HOME/.claude/plugins" -path '*hallmark*' -name sloplint.mjs -print -quit 2>/dev/null || true)"
if [ -n "$sloplint" ]; then ok "hallmark sloplint" "$sloplint"
else warn "hallmark sloplint" "não encontrado; rota A sem lint automático"; fi

# --- Astryx --------------------------------------------------------------
if have astryx; then
  ok "astryx (comando)" "$(astryx --version 2>/dev/null | tail -1)"
else
  miss "astryx (comando)" "npm i -g @astryxdesign/cli"
fi

# --- 21st.dev ------------------------------------------------------------
if have 21st; then
  who="$(timeout 15 21st whoami 2>&1 | head -1 || true)"
  if printf '%s' "$who" | grep -qi 'not logged'; then
    miss "21st (login)" "rode '21st login' num terminal interativo, sem sudo"
  else
    ok "21st (CLI)" "$who"
  fi
else
  miss "21st (CLI)" "npm i -g @21st-dev/cli"
fi

if [ -n "${API_KEY_21ST:-}" ]; then ok "21st (MCP key)" "API_KEY_21ST definida"
else miss "21st (MCP key)" "crie em https://21st.dev/settings/api-keys e exporte API_KEY_21ST"; fi

if have claude; then
  mcp="$(claude mcp get 21st 2>/dev/null | grep -i 'status' | sed 's/^ *//' || true)"
  if [ -z "$mcp" ]; then
    miss "21st (MCP)" "não registrado; veja o README (claude mcp add-json ...)"
  elif printf '%s' "$mcp" | grep -qi 'connected'; then
    ok "21st (MCP)" "$mcp"
  else
    warn "21st (MCP)" "$mcp"
  fi
fi

# --- Hairline ------------------------------------------------------------
for s in hairline-create hairline-adopt; do
  if [ -f "$HOME/.claude/skills/$s/SKILL.md" ] || [ -f ".claude/skills/$s/SKILL.md" ]; then
    ok "$s" "skill instalada"
  else
    miss "$s" "npx skills add lucasmarkes/hairline --global --agent claude-code"
  fi
done

echo
echo "Itens em FALTA: siga references/fallbacks.md. Para instalar tudo: scripts/install.sh do repositório."
