# Quando falta uma ferramenta

O `doctor.sh` diz o que está disponível. Nunca trave: siga o fallback e avise o usuário em uma linha, com o comando que resolve para o agente em uso.

| Faltando | Fallback |
|---|---|
| Skill `hallmark` | Rota A sem a skill: aplique `quality.md` + `copy.md` com rigor, escolha uma direção visual explícita (tom, tipografia, paleta) e declare-a antes de construir. |
| Skill `astryx` (mas o comando existe) | Use o comando direto: `astryx search`, `astryx build`, `astryx docs`. |
| Comando `astryx` | Em projeto novo: `npm i @astryxdesign/core @astryxdesign/cli` no projeto e use `npx astryx`. |
| MCP `21st` desconectado | Use o comando `21st search/get/add`. |
| `21st` sem login | Só `21st search` e `21st logo` funcionam; não pegue código. Construa a peça você mesmo, inspirado no resultado da busca. |
| Comando `21st` ausente ou sem rede | Construa os componentes você mesmo. |
| Skills `hairline-*` | Sem ilustração isométrica; use material real ou deixe espaço reservado. Não desenhe SVG genérico no lugar. |
| Skill `unslop` | Revise o texto EN/DE manualmente com as regras de `copy.md`. |
| Skill `impeccable` | Revise a tela com a lista de vícios visuais em `quality.md` e ajuste composição, tipografia e hierarquia da ação principal. |
| Skill `web-animation-design` | Use transições breves para sinalizar as mudanças de estado escolhidas e siga os critérios de movimento de `quality.md`. |
| Skill `web-design-guidelines` | Revise o fluxo com `quality.md`. Se as diretrizes remotas estiverem indisponíveis, use a mesma revisão local. |
| Skill `ui-ux-pro-max` ou Python 3 | Use a tarefa principal, o contexto de uso, as referências e o sistema visual do projeto para escolher a estrutura. |
| Skill ou comando `playwright-cli` | Use o navegador disponível no ambiente para verificar a interface e os fluxos. |
| Node.js | Sem `sloplint`, sem build JS: prefira HTML/CSS estático e revise com `quality.md`. |
| Navegador para conferir | Revise o código com `quality.md` e passe ao usuário o comando e a URL para abrir. |

## Como resolver (diga ao usuário)

| Item | Claude Code | Codex |
|---|---|---|
| Hallmark | `claude plugin marketplace add Nutlope/hallmark && claude plugin install hallmark@hallmark` | `npx skills add Nutlope/hallmark --global --agent codex` |
| Astryx (skill) | `claude plugin marketplace add meta/astryx && claude plugin install astryx@astryx` | vem junto com o comando abaixo (grava `~/.agents/skills/astryx`) |
| Astryx (comando) | `npm i -g @astryxdesign/cli` | igual |
| 21st (comando) | `npm i -g @21st-dev/cli` e depois `21st login` | igual |
| 21st (MCP) | chave em https://21st.dev/settings/api-keys, `export API_KEY_21ST=...` no shell, `claude mcp add-json --scope user 21st ...` (ver README) | `21st init --client codex --write` |
| Hairline | `npx skills add lucasmarkes/hairline --global --agent claude-code` | `npx skills add lucasmarkes/hairline --global --agent codex` |
| unslop | `claude plugin install unslop` | `npx skills add jlwin/unslop_ai --global --agent codex` |

Para instalar as skills de design e validação, use `bash scripts/install.sh --design-skills-only` no repositório do Web Studio.

`npm i -g` pode precisar de `sudo` se o prefixo global do npm for `/usr`; `21st login` deve rodar num terminal interativo, sem sudo.

Para instalar tudo de uma vez, o repositório traz `scripts/install.sh` (`--claude`, `--codex` ou os dois).
