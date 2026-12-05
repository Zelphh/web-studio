# Quando falta uma ferramenta

O `doctor.sh` diz o que está disponível. Nunca trave: siga o fallback e avise o usuário em uma linha, com o comando que resolve.

| Faltando | Fallback | Como resolver (diga ao usuário) |
|---|---|---|
| Plugin `hallmark` | Rota A sem a skill: aplique `quality.md` + `copy.md` com rigor, escolha uma direção visual explícita (tom, tipografia, paleta) e declare-a antes de construir. | `claude plugin marketplace add Nutlope/hallmark && claude plugin install hallmark@hallmark` |
| Plugin `astryx` (mas o comando existe) | Use o comando direto: `astryx search`, `astryx build`, `astryx docs`. | `claude plugin marketplace add meta/astryx && claude plugin install astryx@astryx` |
| Comando `astryx` | Em projeto novo: rota B com `npx @astryxdesign/cli` dentro do projeto (depois de `npm i @astryxdesign/core @astryxdesign/cli`). | `npm i -g @astryxdesign/cli` (use sudo se o prefixo global do npm for `/usr`) |
| MCP `21st` desconectado | Use a CLI `21st search/get/add`. | Crie uma chave em https://21st.dev/settings/api-keys e exporte `API_KEY_21ST` no shell; reinicie o Claude Code. |
| CLI `21st` sem login | Só `21st search` e `21st logo` funcionam; não pegue código. Construa a peça você mesmo, inspirado no resultado da busca. | `21st login` (em terminal interativo, sem sudo) |
| CLI `21st` ausente | Construa os componentes você mesmo. | `npm i -g @21st-dev/cli` |
| Skills `hairline-*` | Sem ilustração isométrica; use material real ou deixe espaço reservado. Não desenhe SVG genérico no lugar. | `npx skills add lucasmarkes/hairline --global --agent claude-code` |
| Plugin `unslop` | Revise o texto EN/DE manualmente com as regras de `copy.md`. | `claude plugin install unslop` |
| Node.js | Sem `sloplint`, sem build JS: prefira HTML/CSS estático e revise com `quality.md`. | Instale Node 20+ |
| Navegador para conferir | Revise o código com `quality.md` e peça ao usuário para abrir o resultado. | — |

Para instalar tudo de uma vez, o repositório traz `scripts/install.sh`.
