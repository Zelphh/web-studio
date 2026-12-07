---
name: web-studio
description: "Cria e edita sites e apps web com acabamento de designer, orquestrando Hallmark (direção de design), Astryx (design system), 21st.dev (componentes React/Tailwind), Hairline (ilustrações isométricas) e unslop (revisão de texto em EN/DE). Use quando o usuário pedir para criar, montar, desenhar, refazer ou editar um site, landing page, portfólio, página, dashboard, painel admin, tela de app ou componente de UI — em português ou inglês (\"cria um site\", \"faz uma landing\", \"monta um dashboard\", \"melhora essa tela\", \"build a website\", \"design a page\"). Também quando o usuário chamar web-studio pelo nome (/web-studio:web-studio no Claude Code, $web-studio no Codex)."
argument-hint: "<o que construir> | edit <caminho> | overdrive <alvo> | audit <caminho> | doctor"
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
| **Impeccable** | skill `impeccable` | — | brief, crítica visual e refinamento de telas novas ou redesenhadas |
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

Agrupe as perguntas de descoberta com as do líder. Use a ferramenta de perguntas quando disponível ou apresente as opções na conversa.

### Brief antes do código

Para uma tela nova ou redesenhada com estrutura em aberto, use o roteiro de descoberta de `impeccable shape` como referência. Leia o contexto do projeto e registre quem usa a tela, em que situação e com que frequência, qual tarefa precisa concluir e como reconhecer o sucesso. Use o mesmo brief se o Impeccable estiver indisponível.

#### Escolha guiada

Antes de implementar uma tela nova, um redesign ou um componente que altere o fluxo principal, convide o usuário a decidir quando houver uma escolha relevante em aberto. Apresente até duas opções viáveis. Explique o que a pessoa vê ou faz em cada uma, a consequência para a tarefa e qual opção você recomenda. Inclua um esboço simples quando ele ajudar a entender a diferença. Por exemplo, um painel lateral mantém a lista visível durante a edição, enquanto uma página dedicada dá espaço para um formulário longo e pode ter uma URL própria.

Ofereça “Siga com sua recomendação” como forma de delegar e aguarde a escolha antes de implementar a parte afetada. Aproveite direções já escolhidas ou delegadas pelo usuário. Em ajustes pequenos ou decisões rotineiras de implementação, siga com o contexto disponível e indique suposições relevantes. Compartilhe no brief a direção escolhida, a ação principal e os estados que precisam de feedback antes de escrever o código da tela.

Com a estrutura definida, consulte `ui-ux-pro-max --design-system` com o tipo de tela, a tarefa principal e o setor para explorar composição visual, tipografia e cores. Use somente as sugestões que atendem à tarefa e siga a identidade, os tokens e os componentes do líder da rota.

Se o usuário ativar explicitamente o modo opcional [`overdrive`](references/overdrive.md), resolva a direção do efeito antes de implementar a seção escolhida. Verifique a versão alternativa durante a entrega.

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

- Em interfaces interativas novas, redesenhadas ou com animação solicitada, defina as mudanças de estado relevantes antes de implementá-las com `web-animation-design`. Para cada uma, registre o gatilho, a mudança de estado, o feedback esperado e como ele aparece com movimento reduzido. Mantenha as ações responsivas durante as transições.
- Por exemplo, ao salvar, o botão responde imediatamente e mostra “Salvando…” durante a espera. No sucesso, a tela confirma o salvamento. Em caso de erro, preserva os dados e oferece nova tentativa. Com movimento reduzido, os mesmos estados continuam claros por meio dos rótulos e das mensagens.
- Quando criar ou alterar um fluxo interativo, aplique `web-design-guidelines` aos arquivos afetados antes de entregar.

### 2. Texto

Regras de [`references/copy.md`](references/copy.md):
- Nunca invente métrica, depoimento, logo de cliente ou contagem de casos. Faltou → espaço reservado marcado, e avise.
- Texto em **inglês ou alemão** → depois de escrito, rode a skill `unslop` em modo revisão.
- Texto em **português** → unslop não cobre; aplique você mesmo as regras de `copy.md`.

### 3. Entrega

Antes de dizer "pronto":
1. **Renderize a primeira versão.** Instale as dependências, suba o projeto e abra a página em desktop e mobile com `playwright-cli` (ou `npx playwright cli`). Percorra a tarefa principal, teste teclado e toque quando relevantes e verifique o feedback planejado, incluindo movimento reduzido.
2. **Revise e corrija.** Para tela nova ou redesign, use `impeccable critique <tela>` na versão renderizada. Aplique o checklist de [`references/quality.md`](references/quality.md) e corrija primeiro o que dificulta entender ou concluir a tarefa. Se a tela parecer genérica, revise composição, conteúdo e imagens antes de polir detalhes. Mantenha a crítica local e traga os achados para a conversa, pulando publicação de relatórios e ativação de hooks.
3. **Reteste a versão corrigida.** Repita no navegador os trechos afetados e confira as larguras ou os modos de interação que a correção possa impactar. Registre screenshots quando ajudarem a demonstrar o resultado. Se o Playwright estiver indisponível, use outro navegador do ambiente. Se a verificação visual estiver indisponível, informe o que ficou pendente e passe o comando e a URL para reprodução.
4. **Valide a entrega final.** Rode o build (`npm run build` ou equivalente). Na rota A, rode `node <hallmark-dir>/scripts/sloplint.mjs <saída> --render` quando disponível (o `doctor.sh` mostra o caminho). Na rota B, revise os arquivos alterados procurando CSS, hex ou div cru. Corrija problemas introduzidos e repita as verificações afetadas.
5. Resuma a rota e a decisão de design, o que foi corrigido e retestado, como rodar e eventuais espaços reservados.

Se o sandbox bloquear rede ou um comando (comum no Codex): diga o que foi bloqueado, siga o fallback e não tente mudar a configuração do agente.

## Verbos

- `<pedido>` — fluxo completo acima.
- `edit <caminho>` — força a rota C.
- `overdrive <alvo>` — ativa a exploração visual avançada para uma tela ou seção e segue a rota do projeto.
- `audit <caminho>` — relatório sem editar: em projeto Astryx use o checklist de `quality.md`; nos outros, o verbo `audit` da skill `hallmark`.
- `doctor` — só roda `scripts/doctor.sh` e explica como resolver o que faltar.
