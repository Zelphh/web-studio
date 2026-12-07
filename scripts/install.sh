#!/usr/bin/env bash
# Instala o web-studio e as ferramentas que ele orquestra. Pode rodar mais de uma vez.
# Não usa sudo: se o prefixo global do npm não for gravável, mostra o comando para você rodar.
#
# Uso: install.sh [--claude] [--codex] [--design-skills-only]
#   sem flags: instala para os agentes encontrados (claude e/ou codex)

set -u

have() { command -v "$1" >/dev/null 2>&1; }
step() { printf '\n==> %s\n' "$1"; }

repo_dir="$(cd "$(dirname "$0")/.." && pwd)"

want_claude=0; want_codex=0; design_only=0
for a in "$@"; do
  case "$a" in
    --claude) want_claude=1 ;;
    --codex)  want_codex=1 ;;
    --design-skills-only) design_only=1 ;;
    -h|--help) sed -n '2,7p' "$0"; exit 0 ;;
    *) echo "opção desconhecida: $a" >&2; exit 2 ;;
  esac
done
if [ $want_claude -eq 0 ] && [ $want_codex -eq 0 ]; then
  have claude && want_claude=1
  { have codex || [ -d "$HOME/.codex" ]; } && want_codex=1
fi
if [ $want_claude -eq 0 ] && [ $want_codex -eq 0 ]; then
  echo "Nem Claude Code nem Codex encontrados. Use --claude ou --codex." >&2; exit 1
fi
if ! have npm; then echo "npm não encontrado. Instale Node 20+." >&2; exit 1; fi

install_design_skills() {
  local name source agent skill_dir status=0
  local agents=() missing=()
  [ "$want_claude" -eq 1 ] && agents+=(claude-code)
  [ "$want_codex" -eq 1 ] && agents+=(codex)

  step "Skills de design e validação"
  while read -r name source; do
    missing=()
    for agent in "${agents[@]}"; do
      skill_dir="$HOME/.agents/skills"
      [ "$agent" = claude-code ] && skill_dir="$HOME/.claude/skills"
      if [ -f "$skill_dir/$name/SKILL.md" ]; then
        echo "$name já instalada ($agent)"
      else
        missing+=("$agent")
      fi
    done
    if [ "${#missing[@]}" -gt 0 ]; then
      npx -y skills add "$source" --skill "$name" --global --agent "${missing[@]}" --yes </dev/null || status=1
    fi
  done <<'SKILLS'
impeccable pbakaus/impeccable
web-animation-design vercel-labs/open-agents
web-design-guidelines vercel-labs/agent-skills
playwright-cli microsoft/playwright-cli
SKILLS
  if [ "$want_codex" -eq 1 ] && [ ! -f "$HOME/.agents/skills/ui-ux-pro-max/SKILL.md" ]; then
    npx -y ui-ux-pro-max-cli init --ai universal --global </dev/null || status=1
  fi
  if [ "$want_claude" -eq 1 ] && [ ! -f "$HOME/.claude/skills/ui-ux-pro-max/SKILL.md" ]; then
    npx -y ui-ux-pro-max-cli init --ai claude --global </dev/null || status=1
  fi
  return "$status"
}

if [ "$design_only" -eq 1 ]; then
  install_design_skills
  exit $?
fi

# --- Comandos globais (servem aos dois agentes) ---------------------------
step "Comandos globais (astryx, 21st)"
need=()
have astryx || need+=("@astryxdesign/cli")
have 21st   || need+=("@21st-dev/cli")
if [ ${#need[@]} -eq 0 ]; then
  echo "astryx e 21st já instalados"
else
  prefix="$(npm config get prefix)"
  if [ -w "$prefix/lib/node_modules" ] || [ -w "$prefix/lib" ]; then
    npm i -g "${need[@]}"
  else
    echo "O prefixo global do npm ($prefix) precisa de root. Rode num terminal e depois rode este script de novo:"
    echo "  sudo npm i -g ${need[*]}"
  fi
fi

# --- Claude Code ----------------------------------------------------------
if [ $want_claude -eq 1 ]; then
  step "Claude Code: plugins"
  installed="$(claude plugin list 2>/dev/null || true)"
  markets="$(claude plugin marketplace list 2>/dev/null || true)"
  add_market() { # nome repo
    if printf '%s\n' "$markets" | grep -q -E "❯ $1( |\$)"; then echo "marketplace $1 já adicionado"
    else claude plugin marketplace add "$2"; fi
  }
  install_plugin() { # padrão id
    if printf '%s' "$installed" | grep -q "$1"; then echo "$2 já instalado"
    else claude plugin install "$2"; fi
  }
  add_market web-studio Zelphh/web-studio
  add_market hallmark   Nutlope/hallmark
  add_market astryx     meta/astryx
  install_plugin "web-studio@" web-studio@web-studio
  install_plugin "hallmark@"   hallmark@hallmark
  install_plugin "astryx@"     astryx@astryx
  install_plugin "unslop@"     unslop

  step "Claude Code: skills do Hairline"
  if [ -f "$HOME/.claude/skills/hairline-create/SKILL.md" ] && [ -f "$HOME/.claude/skills/hairline-adopt/SKILL.md" ]; then
    echo "hairline-create e hairline-adopt já instaladas"
  else
    npx -y skills add lucasmarkes/hairline --global --agent claude-code --yes
  fi

  step "Claude Code: MCP do 21st"
  if claude mcp get 21st >/dev/null 2>&1; then
    echo "MCP 21st já registrado"
  else
    claude mcp add-json --scope user 21st \
      '{"type":"http","url":"https://21st.dev/api/mcp","headers":{"x-api-key":"${API_KEY_21ST}"}}'
  fi
fi

# --- Codex ---------------------------------------------------------------
if [ $want_codex -eq 1 ]; then
  step "Codex: skills"
  codex_skill() { # nome fonte
    if [ -f "$HOME/.agents/skills/$1/SKILL.md" ]; then echo "$1 já instalada"
    else npx -y skills add "$2" --global --agent codex --yes; fi
  }
  if [ -f "$HOME/.agents/skills/web-studio/SKILL.md" ]; then echo "web-studio já instalada"
  elif [ -f "$repo_dir/skills/web-studio/SKILL.md" ]; then
    npx -y skills add "$repo_dir" --global --agent codex --yes
  else
    npx -y skills add Zelphh/web-studio --global --agent codex --yes
  fi
  codex_skill hallmark Nutlope/hallmark
  codex_skill unslop   jlwin/unslop_ai
  if [ -f "$HOME/.agents/skills/hairline-create/SKILL.md" ] && [ -f "$HOME/.agents/skills/hairline-adopt/SKILL.md" ]; then
    echo "hairline-create e hairline-adopt já instaladas"
  else
    npx -y skills add lucasmarkes/hairline --global --agent codex --yes
  fi
  if [ -f "$HOME/.agents/skills/astryx/SKILL.md" ]; then echo "astryx já instalada"
  else echo "astryx: a skill é gravada pelo comando global (@astryxdesign/cli); rode 'astryx --version' depois de instalá-lo."; fi

  step "Codex: MCP do 21st"
  if grep -qs -E '^\[mcp_servers\.("?21st"?)\]' "$HOME/.codex/config.toml"; then
    echo "MCP 21st já configurado"
  elif have 21st; then
    echo "Rode quando quiser ligar o MCP do 21st no Codex (ele altera ~/.codex/config.toml):"
    echo "  21st init --client codex --write"
  fi
fi

# --- Pendências ----------------------------------------------------------
design_status=0
install_design_skills || design_status=$?
step "Falta fazer à mão"
if have 21st && timeout 15 21st whoami 2>&1 | grep -qi 'not logged'; then
  echo "- Rode '21st login' (terminal interativo, sem sudo)."
fi
if [ $want_claude -eq 1 ] && [ -z "${API_KEY_21ST:-}" ]; then
  echo "- Crie uma chave em https://21st.dev/settings/api-keys e adicione ao ~/.bashrc:  export API_KEY_21ST=\"21st_sk_...\""
fi
echo "- Reinicie o agente (Claude Code / Codex) para carregar skills, plugins e MCP."
exit "$design_status"
