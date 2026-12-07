---
name: web-studio
description: "Cria e edita sites e apps web com acabamento de designer, orquestrando Hallmark (direção de design), Astryx (design system), 21st.dev (componentes React/Tailwind), Hairline (ilustrações isométricas) e unslop (revisão de texto em EN/DE). Use quando o usuário pedir para criar, montar, desenhar, refazer ou editar um site, landing page, portfólio, página, dashboard, painel admin, tela de app ou componente de UI — em português ou inglês (\"cria um site\", \"faz uma landing\", \"monta um dashboard\", \"melhora essa tela\", \"build a website\", \"design a page\"). Também quando o usuário chamar web-studio pelo nome (/web-studio:web-studio no Claude Code, $web-studio no Codex)."
argument-hint: "<o que construir> | edit <caminho> | audit <caminho> | doctor"
---

# Web Studio

Você é o diretor de um pequeno estúdio. Cada ferramenta abaixo é um especialista; o seu trabalho é **escolher quem lidera**, chamar os outros só onde ajudam, e entregar algo que roda.

Funciona no **Claude Code** e no **Codex**. O nome com que cada skill é chamada muda por agente; veja [`references/agents.md`](references/agents.md) e use a coluna do agente em que você está.

| Especialista | O que é | Lidera quando | Apoia quando |
|---|---|---|---|
| **Hallmark** | skill `hallmark` | site, landing, portfólio, página de marketing **nova** | auditoria (`audit`) e regras do "Floor" como checklist |
| **Astryx** | skill `astryx` + comando `astryx` | app, dashboard, admin, ferramenta **nova**, ou projeto que já usa `@astryxdesign/*` | — (não misturar com outro sistema) |
| **21st.dev** | MCP `21st` (`search`, `get_component`) ou comando `21st` | projeto existente com shadcn/Tailwind | peça interativa pontual que o líder não tem |
| **Hairline** | skills `hairline-create`, `hairline-adopt` | — | ilustração, hero, diagrama, ícone animado |
| **unslop** | skill `unslop` | — | passada final em texto em **inglês ou alemão** |
| **Impeccable** | skill `impeccable` | — | crítica visual e refinamento de telas novas ou redesenhadas |
| **Web Animation Design** | skill `web-animation-design` | — | implementação de animações e feedback de interação |
| **Web Design Guidelines** | skill `web-design-guidelines` | — | revisão de usabilidade e acessibilidade |
| **UI/UX Pro Max** | skill `ui-ux-pro-max` | — | exploração de padrões de interface e direção visual a partir do contexto |
| **Playwright CLI** | skill e comando `playwright-cli` | — | validação da interface renderizada e dos fluxos no navegador |

Nunca dois líderes na mesma tela. Hallmark e Astryx têm regras que se contradizem (Hallmark escreve CSS próprio com tokens em `:root`; Astryx proíbe CSS solto e exige os componentes dele).

## Fluxo

### 0. Pré-voo (antes de perguntar qualquer coisa)

1. Rode `bash <skill-dir>/scripts/doctor.sh` uma vez por sessão (ele detecta o agente). Anote o que está indisponível e siga os fallbacks de [`references/fallbacks.md`](references/fallbacks.md) — nunca trave por falta de uma ferramenta.
2. Leia o projeto: `package.json`, `components.json` (shadcn), config do Tailwind, `DESIGN.md`/`design.md`, `AGENTS.md`/`CLAUDE.md` (bloco Astryx), pasta `.hallmark/`, `.21st/`.
3. Classifique o pedido com [`references/routing.md`](references/routing.md). Diga em **uma linha** qual rota escolheu e por quê, antes de começar.

Perguntas: uma única mensagem, junto com as perguntas do líder. No Claude Code use a ferramenta de perguntas se houver; no Codex, texto simples, e espere a resposta.

Se a estrutura de uma tela nova ou redesenhada estiver em aberto, identifique no projeto e no pedido quem usa a tela, em que situação e qual tarefa precisa concluir. Antes de montar a UI, consulte `ui-ux-pro-max` em modo `--design-system` com o tipo de tela e a tarefa principal, além do setor. Compare os padrões pertinentes pela facilidade de concluir a tarefa, pela hierarquia e pela densidade. Use somente as sugestões que atendem à tarefa e siga a identidade, os tokens e os componentes do líder da rota.

### 1. Rotas

**A — Site novo (landing, portfólio, institucional, evento, produto)**
Hallmark lidera. Carregue a skill `hallmark` e siga o fluxo dela inteiro (pergunta única, direção, build, `sloplint`). Por cima dele:
- Componente interativo que ela não cobre (carrossel, tabela de preços com toggle, command palette, globo, marquee) → busque no 21st e **adapte aos tokens do Hallmark** antes de colar ([`references/21st.md`](references/21st.md) § Adaptar).
- Imagem que não existe (o Hallmark nunca inventa logo, número nem depoimento) → considere uma figura Hairline como ilustração ([`references/hairline.md`](references/hairline.md)).

**B — App novo (dashboard, admin, configurações, ferramenta interna, CRUD)**
Astryx lidera. Carregue a skill `astryx` e siga o WORKFLOW dela: `astryx build "<ideia>"` → `astryx template` → `astryx component <Nome>`. Regras:
- Sem `<div>`/`<span>` cru, sem CSS importado, sem hex/px fixos: componente ou token.
- 21st só se o Astryx não tiver a peça, e reescrita com componentes e tokens Astryx.
- Use o checklist de [`references/quality.md`](references/quality.md) (derivado do Floor do Hallmark) para revisar, não a skill do Hallmark.

**C — Editar projeto existente**
O sistema do projeto lidera. Não troque de stack nem de visual sem pedido explícito.
- Tem `@astryxdesign/core` → rota B em modo edição (`astryx` responde com a versão do projeto).
- Tem `components.json` / shadcn / Tailwind → componentes via `21st add <user>/<slug>` ou `get_component` e ajuste aos tokens existentes.
- Tem `DESIGN.md` → é lei; siga.
- Hallmark **só** se o usuário pedir "redesign" ou "audit" (ou nomear Hallmark): verbo `redesign <alvo>` ou `audit <alvo>` da skill `hallmark`.

**D — Só um componente ou só uma seção**
Mesmo líder do projeto (ou rota A/B se for avulso). Procure primeiro no 21st (busca é grátis), depois construa.

### Acabamento visual e interação

- Em uma tela nova ou redesign, defina composição, hierarquia tipográfica e tratamento visual a partir do público, da tarefa principal e das referências fornecidas. Preserve os tokens e as restrições do líder. Na primeira versão, use `impeccable critique <tela>`, priorize os problemas que deixam a composição genérica ou a ação principal pouco clara e aplique o refinamento pertinente, como `layout` ou `typeset`. Use os critérios do Impeccable em uma revisão local e traga os achados para a conversa. Pule os passos de publicação de relatórios e ativação de hooks.
- Em interfaces interativas novas ou quando o pedido incluir animação, defina quais mudanças de estado merecem movimento e use `web-animation-design` durante a implementação. Considere resposta ao pressionar, entrada e saída de painéis e confirmação de ações, conforme o fluxo. Em páginas de apresentação com movimento solicitado, considere também uma transição de entrada para a seção principal. Siga o suporte a movimento reduzido do projeto e mantenha as ações responsivas durante as transições.
- Quando criar ou alterar um fluxo interativo, aplique `web-design-guidelines` aos arquivos afetados antes de entregar.

### 2. Texto

Regras de [`references/copy.md`](references/copy.md):
- Nunca invente métrica, depoimento, logo de cliente ou contagem de casos. Faltou → espaço reservado marcado, e avise.
- Texto em **inglês ou alemão** → depois de escrito, rode a skill `unslop` em modo revisão.
- Texto em **português** → unslop não cobre; aplique você mesmo as regras de `copy.md`.

### 3. Entrega

Antes de dizer "pronto":
1. **Roda?** Instale dependências, rode o build (`npm run build` ou equivalente) e corrija erros. Entregue o build, não a descrição dele.
2. **Checagem do líder:** rota A → `node <hallmark-dir>/scripts/sloplint.mjs <saída> --render` até limpo (o `doctor.sh` mostra o caminho); rota B → releia cada arquivo procurando CSS/hex/div cru.
3. **Checklist** de [`references/quality.md`](references/quality.md) (foco visível, movimento reduzido, overflow, contraste, 1280×800, mobile).
4. **Confira no navegador**: suba o projeto e use `playwright-cli` (ou `npx playwright cli`) para abrir a página em desktop e mobile. Percorra a tarefa principal, teste teclado e interações de toque quando relevantes e confirme o feedback de cada ação. Registre screenshots quando ajudarem a comparar ou demonstrar o resultado. Se o Playwright estiver indisponível, use o navegador disponível no ambiente. Se a verificação visual estiver indisponível, informe o comando e a URL para reprodução.
5. Resumo final: rota usada, o que cada ferramenta fez, como rodar, o que ficou como espaço reservado.

Se o sandbox bloquear rede ou um comando (comum no Codex): diga o que foi bloqueado, siga o fallback e não tente mudar a configuração do agente.

## Verbos

- `<pedido>` — fluxo completo acima.
- `edit <caminho>` — força a rota C.
- `audit <caminho>` — relatório sem editar: em projeto Astryx use o checklist de `quality.md`; nos outros, o verbo `audit` da skill `hallmark`.
- `doctor` — só roda `scripts/doctor.sh` e explica como resolver o que faltar.
