# Roteamento

Decida nesta ordem. A primeira regra que casar vence.

## 1. O projeto já tem um sistema?

| Sinal no projeto | Líder | Observação |
|---|---|---|
| `DESIGN.md` ou `design.md` na raiz | o próprio documento | Sobrepõe tudo. Hallmark também o respeita. |
| `@astryxdesign/core` no `package.json`, ou bloco Astryx em `AGENTS.md`/`CLAUDE.md` | Astryx | Rota B. Adicione `@astryxdesign/cli` na mesma versão do Core se faltar. |
| `components.json` (shadcn) ou `tailwind.config.*` / `@import "tailwindcss"` | o design existente | Rota C. 21st encaixa naturalmente (é shadcn). |
| `.hallmark/` com log ou `tokens.css` com o carimbo do Hallmark | Hallmark | Páginas novas no mesmo site: rota A reaproveitando os tokens. Edições pequenas: faça direto, no sistema dele. |
| Outro sistema (MUI, Chakra, Bootstrap, CSS próprio) | o design existente | Rota C. 21st só se der para adaptar sem trazer Tailwind de contrabando. |

Projeto existente **nunca** troca de stack sem pedido explícito.

## 2. Projeto novo: o que é?

| Pedido | Rota | Por quê |
|---|---|---|
| Landing, site de produto, portfólio, institucional, evento, restaurante, blog, página de lançamento | **A (Hallmark)** | Página para ser vista: precisa de direção, composição, tipografia. |
| Dashboard, painel admin, configurações, CRM, ferramenta interna, CRUD, app com login | **B (Astryx)** | Tela para trabalhar: precisa de consistência, componentes e densidade. |
| Produto SaaS com site + app | **A no site, B no app** | Dois líderes, duas áreas separadas (ex.: `apps/site` e `apps/app`). Compartilhe só cor de marca e fonte. |
| Um componente avulso ("um botão", "um card de preço") | **D** | 21st primeiro; senão construa no estilo pedido. |
| Ilustração / figura / ícone animado | **Hairline direto** | `hairline-create <ideia>` ou `hairline-adopt <svg>`. |

Ambíguo? Pergunte uma vez, junto com as perguntas do líder, nunca em mensagem separada:
> "Isso é mais uma **página para ser vista** (site) ou uma **tela para trabalhar** (app)?"

## 3. Stack padrão para projeto novo

- **Rota A:** se o usuário não pediu framework, siga o Hallmark (HTML/CSS estático é aceitável e preferível para landing simples). Se precisar de React (componentes do 21st, interatividade), use Vite + React + Tailwind v4, com os tokens do Hallmark mapeados no `@theme`.
- **Rota B:** o que `astryx init` e os templates do Astryx definirem. Não adicione Tailwind.
- Sempre: TypeScript se for React; gerenciador de pacotes que o usuário já usa (procure lockfile; padrão `npm`).
