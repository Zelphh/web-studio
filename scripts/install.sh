#!/usr/bin/env bash
# Instala as ferramentas que o web-studio orquestra. Pode rodar mais de uma vez.
# Não usa sudo: se o prefixo global do npm não for gravável, mostra o comando para você rodar.

set -u

have() { command -v "$1" >/dev/null 2>&1; }
step() { printf '\n==> %s\n' "$1"; }

if ! have claude; then echo "Claude Code (comando 'claude') não encontrado." >&2; exit 1; fi
if ! have npm;    then echo "npm não encontrado. Instale Node 20+." >&2; exit 1; fi

installed="$(claude plugin list 2>/dev/null || true)"
markets="$(claude plugin marketplace list 2>/dev/null || true)"

add_market() { # nome repo
  if printf '%s' "$markets" | grep -q "❯ $1\$\|❯ $1 "; then echo "marketplace $1 já adicionado"
  else claude plugin marketplace add "$2"; fi
}
install_plugin() { # padrão id
  if printf '%s' "$installed" | grep -q "$1"; then echo "$2 já instalado"
  else claude plugin install "$2"; fi
}

step "Plugins do Claude Code"
add_market hallmark Nutlope/hallmark
add_market astryx   meta/astryx
install_plugin "hallmark@" hallmark@hallmark
install_plugin "astryx@"   astryx@astryx
install_plugin "unslop@"   unslop

step "Skills do Hairline"
if [ -f "$HOME/.claude/skills/hairline-create/SKILL.md" ] && [ -f "$HOME/.claude/skills/hairline-adopt/SKILL.md" ]; then
  echo "hairline-create e hairline-adopt já instaladas"
else
  npx -y skills add lucasmarkes/hairline --global --agent claude-code --yes
fi

step "CLIs globais (astryx, 21st)"
need=()
have astryx || need+=("@astryxdesign/cli")
have 21st   || need+=("@21st-dev/cli")
if [ ${#need[@]} -eq 0 ]; then
  echo "astryx e 21st já instalados"
else
  prefix="$(npm config get prefix)"
  if [ -w "$prefix/lib" ] || [ -w "$prefix" ]; then
    npm i -g "${need[@]}"
  else
    echo "O prefixo global do npm ($prefix) precisa de root. Rode num terminal:"
    echo "  sudo npm i -g ${need[*]}"
  fi
fi

step "MCP do 21st"
if claude mcp get 21st >/dev/null 2>&1; then
  echo "MCP 21st já registrado"
else
  claude mcp add-json --scope user 21st \
    '{"type":"http","url":"https://21st.dev/api/mcp","headers":{"x-api-key":"${API_KEY_21ST}"}}'
fi

step "Falta fazer à mão"
have 21st && { timeout 15 21st whoami 2>&1 | grep -qi 'not logged' && echo "- Rode '21st login' (terminal interativo, sem sudo)."; }
[ -z "${API_KEY_21ST:-}" ] && echo "- Crie uma chave em https://21st.dev/settings/api-keys e adicione ao ~/.bashrc:  export API_KEY_21ST=\"21st_sk_...\""
echo "- Reinicie o Claude Code para carregar plugins, skills e MCP."
