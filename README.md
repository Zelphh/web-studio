# Web Studio

Skill para o [Claude Code](https://claude.com/claude-code) e o [Codex](https://github.com/openai/codex) que cria e edita sites e apps com acabamento de designer.

Ela orquestra ferramentas abertas e decide **qual delas lidera cada trabalho**.

| Ferramenta | Papel no estúdio |
|---|---|
| [Hallmark](https://github.com/Nutlope/hallmark) | Lidera sites e landing pages novos: direção visual, composição, regras contra "cara de IA". |
| [Astryx](https://github.com/meta/astryx) | Lidera apps, dashboards e painéis: design system com templates e componentes. |
| [21st.dev](https://21st.dev) | Componentes React/Tailwind prontos (modelo shadcn), adaptados aos tokens do projeto. |
| [Hairline](https://github.com/lucasmarkes/hairline) | Ilustrações isométricas em linha que reagem ao mouse, no lugar de imagens genéricas. |
| [unslop](https://github.com/jlwin/unslop_ai) | Revisão final de texto em inglês e alemão. |
| [Impeccable](https://github.com/pbakaus/impeccable) | Crítica visual e refinamento da composição, tipografia e hierarquia. |
| [Web Animation Design](https://github.com/vercel-labs/open-agents/tree/main/.agents/skills/web-animation-design) | Animações e microinterações em mudanças de estado. |
| [Web Design Guidelines](https://vercel.com/design/guidelines) | Revisão de usabilidade e acessibilidade de fluxos interativos. |
| [UI/UX Pro Max](https://github.com/nextlevelbuilder/ui-ux-pro-max-skill) | Pesquisa padrões, composição e direção visual a partir do produto e da tarefa. |
| [Playwright CLI](https://playwright.dev/agent-cli/skills) | Valida a interface renderizada em desktop e mobile e percorre os fluxos no navegador. |

## Como ela decide

```
Projeto existente?
├─ tem DESIGN.md ................. segue o documento
├─ usa @astryxdesign ............. Astryx
├─ usa shadcn / Tailwind ......... design atual + componentes do 21st
└─ outro ......................... design atual, sem trocar de stack

Projeto novo?
├─ página para ser vista (site, landing, portfólio) ... Hallmark  (+ 21st, Hairline)
├─ tela para trabalhar (dashboard, admin, CRUD) ....... Astryx
└─ site + app ......................................... Hallmark no site, Astryx no app
```

Texto: nunca inventa métricas, depoimentos ou logos. Em inglês/alemão passa pelo unslop; em português, por um checklist próprio de vícios de texto de IA.

Quando uma decisão de design está em aberto e muda o fluxo principal, o Web Studio apresenta as opções antes de implementar. Você pode escolher a direção ou seguir a recomendação do agente. O brief registra o público, a tarefa e a direção escolhida. Em telas interativas novas ou redesenhadas, o feedback e o movimento são definidos pelas mudanças de estado.

Na entrega, o Web Studio percorre o fluxo no navegador quando disponível, corrige os problemas encontrados e retesta os trechos afetados. Também roda o build e a checagem do líder da rota.

## Instalação

O jeito mais rápido é clonar e rodar o instalador. Ele detecta Claude Code e/ou Codex, pode rodar mais de uma vez e não usa sudo:

```bash
git clone https://github.com/Zelphh/web-studio.git
bash web-studio/scripts/install.sh            # agentes encontrados
bash web-studio/scripts/install.sh --codex    # só Codex
bash web-studio/scripts/install.sh --claude   # só Claude Code
```

Ou à mão:

### Claude Code

```bash
# A skill
claude plugin marketplace add Zelphh/web-studio
claude plugin install web-studio@web-studio

# Ferramentas
claude plugin marketplace add Nutlope/hallmark && claude plugin install hallmark@hallmark
claude plugin marketplace add meta/astryx      && claude plugin install astryx@astryx
claude plugin install unslop
npx skills add lucasmarkes/hairline --global --agent claude-code

# MCP do 21st (precisa da chave, abaixo)
claude mcp add-json --scope user 21st \
  '{"type":"http","url":"https://21st.dev/api/mcp","headers":{"x-api-key":"${API_KEY_21ST}"}}'
```

Crie uma chave de API em https://21st.dev/settings/api-keys e adicione ao `~/.bashrc` (ou equivalente):

```bash
export API_KEY_21ST="21st_sk_..."
```

### Codex

```bash
# A skill (como plugin)
codex plugin marketplace add Zelphh/web-studio
codex plugin add web-studio@web-studio
# ...ou como skill avulsa
npx skills add Zelphh/web-studio --global --agent codex

# Ferramentas
npx skills add Nutlope/hallmark     --global --agent codex
npx skills add jlwin/unslop_ai      --global --agent codex
npx skills add lucasmarkes/hairline --global --agent codex
# a skill do Astryx é gravada em ~/.agents/skills/astryx pelo comando global (abaixo)

# MCP do 21st
21st init --client codex --write
```

No Codex a rede vem desligada no sandbox padrão: a busca no 21st e os `npm install` vão pedir aprovação.

### Comandos globais (os dois agentes)

```bash
npm i -g @astryxdesign/cli @21st-dev/cli   # use sudo se o prefixo global do npm for /usr
21st login                                 # terminal interativo, sem sudo
```

Reinicie o agente depois de instalar.

### Skills de design e validação

Para instalar somente as skills de design e validação, rode a partir da raiz do repositório:

```bash
bash scripts/install.sh --design-skills-only
```

Use `--codex` ou `--claude` para selecionar um agente. Para instalar uma skill individualmente, acrescente `--agent codex` ou `--agent claude-code` ao comando correspondente:

```bash
npx skills add pbakaus/impeccable --skill impeccable --global
npx skills add vercel-labs/open-agents --skill web-animation-design --global
npx skills add vercel-labs/agent-skills --skill web-design-guidelines --global
npx skills add microsoft/playwright-cli --skill playwright-cli --global
```

O UI/UX Pro Max usa o instalador próprio e requer Python 3 para a busca:

```bash
npx ui-ux-pro-max-cli init --ai universal --global  # Codex
npx ui-ux-pro-max-cli init --ai claude --global     # Claude Code
```

Para executar a validação no navegador, instale o comando com `npm i -g @playwright/cli` ou use `npx playwright cli` se o projeto já tiver uma versão compatível do Playwright.

### Conferir

| Claude Code | Codex |
|---|---|
| `/web-studio:web-studio doctor` | `$web-studio doctor` |

Nenhuma ferramenta é obrigatória: se faltar alguma, a skill usa um caminho alternativo e diz como instalar.

## Uso

Abra o agente na pasta do projeto e peça normalmente ("cria um portfólio para mim", "monta um painel admin", "melhora essa tela"): a skill entra sozinha. Para chamar direto:

```
# Claude Code
/web-studio:web-studio landing page para uma padaria artesanal em Curitiba
/web-studio:web-studio edit src/pages/pricing.tsx

# Codex
$web-studio dashboard de vendas com filtros por período e região
$web-studio audit ./site
```

Dicas: mande material real (prints, fotos, números, depoimentos com nome); sem isso a skill deixa espaços reservados em vez de inventar. Um `DESIGN.md` na raiz faz ela seguir o visual do projeto à risca.

### Overdrive opcional

Use o modo Overdrive quando quiser explorar imagens animadas, transições mais elaboradas ou 3D em uma seção. O Web Studio apresenta duas ideias e você pode escolher uma delas ou seguir pelo fluxo padrão.

```text
# Claude Code (plugin)
/web-studio:web-studio overdrive no hero

# Codex
$web-studio overdrive no hero
```

O modo usa o Impeccable para explorar a direção e escolhe a técnica conforme a proposta aceita. GSAP cobre sequências de animação e scroll, Three.js cobre cenas 3D interativas e Rive cobre ilustrações que reagem à interface. Instale as skills opcionais que quiser disponibilizar:

```bash
npx skills add greensock/gsap-skills --skill gsap-timeline gsap-scrolltrigger --global --agent claude-code codex
npx skills add emiliodominguez/threejs-skills --skill threejs-fundamentals threejs-interaction threejs-performance --global --agent claude-code codex
npx skills add rive-app/skills --skill rive --global --agent claude-code codex
```

## Custos

- Hallmark, Astryx, Hairline e unslop são gratuitos (MIT); você paga só o uso do modelo.
- 21st.dev: buscar é grátis; pegar o código de componentes tem limite diário na conta grátis; geração com IA exige créditos.

## Estrutura

```
.claude-plugin/          plugin e marketplace do Claude Code
.codex-plugin/           plugin do Codex
.agents/plugins/         marketplace do Codex
skills/web-studio/
  SKILL.md               fluxo e rotas
  references/            roteamento, agentes, 21st, hairline, texto, qualidade, fallbacks
  scripts/doctor.sh      checa o que está instalado
scripts/install.sh       instala tudo (--claude, --codex)
```

## Licença

MIT. Cada ferramenta orquestrada tem a própria licença.
