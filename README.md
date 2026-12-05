# Web Studio

Skill para o [Claude Code](https://claude.com/claude-code) que cria e edita sites e apps com acabamento de designer.

Ela não reinventa nada: orquestra cinco ferramentas abertas e decide **qual delas lidera cada trabalho**, para que não briguem entre si.

| Ferramenta | Papel no estúdio |
|---|---|
| [Hallmark](https://github.com/Nutlope/hallmark) | Lidera sites e landing pages novos: direção visual, composição, regras contra "cara de IA". |
| [Astryx](https://github.com/meta/astryx) | Lidera apps, dashboards e painéis: design system com templates e componentes. |
| [21st.dev](https://21st.dev) | Componentes React/Tailwind prontos (modelo shadcn), adaptados aos tokens do projeto. |
| [Hairline](https://github.com/lucasmarkes/hairline) | Ilustrações isométricas em linha que reagem ao mouse, no lugar de imagens genéricas. |
| [unslop](https://github.com/jlwin/unslop_ai) | Revisão final de texto em inglês e alemão. |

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

Entrega: roda o build, passa o lint do Hallmark (sites) ou a revisão do Astryx (apps), um checklist de acessibilidade e responsividade, e confere no navegador quando há um disponível.

## Instalação

### 1. A skill

```bash
claude plugin marketplace add Zelphh/web-studio
claude plugin install web-studio@web-studio
```

### 2. As ferramentas que ela usa

Clone o repositório e rode o instalador (pode rodar mais de uma vez; não usa sudo):

```bash
git clone https://github.com/Zelphh/web-studio.git
bash web-studio/scripts/install.sh
```

Ou à mão:

```bash
# Plugins
claude plugin marketplace add Nutlope/hallmark && claude plugin install hallmark@hallmark
claude plugin marketplace add meta/astryx      && claude plugin install astryx@astryx
claude plugin install unslop

# Skills do Hairline
npx skills add lucasmarkes/hairline --global --agent claude-code

# CLIs (use sudo se o prefixo global do npm for /usr)
npm i -g @astryxdesign/cli @21st-dev/cli

# 21st: login e MCP
21st login
claude mcp add-json --scope user 21st \
  '{"type":"http","url":"https://21st.dev/api/mcp","headers":{"x-api-key":"${API_KEY_21ST}"}}'
```

Crie uma chave de API em https://21st.dev/settings/api-keys e adicione ao `~/.bashrc` (ou equivalente):

```bash
export API_KEY_21ST="21st_sk_..."
```

Reinicie o Claude Code.

### 3. Conferir

Dentro do Claude Code:

```
/web-studio doctor
```

Nenhuma ferramenta é obrigatória: se faltar alguma, a skill usa um caminho alternativo e diz como instalar.

## Uso

```
/web-studio landing page para uma padaria artesanal em Curitiba
/web-studio dashboard de vendas com filtros por período e região
/web-studio edit src/pages/pricing.tsx
/web-studio audit ./site
```

Ou só peça normalmente: "cria um portfólio para mim", "monta um painel admin", "melhora essa tela".

## Custos

- Hallmark, Astryx, Hairline e unslop são gratuitos (MIT); você paga só o uso do modelo.
- 21st.dev: buscar é grátis; pegar o código de componentes tem limite diário na conta grátis; geração com IA exige créditos.

## Estrutura

```
.claude-plugin/          manifests do plugin e do marketplace
skills/web-studio/
  SKILL.md               fluxo e rotas
  references/            roteamento, 21st, hairline, texto, qualidade, fallbacks
  scripts/doctor.sh      checa o que está instalado
scripts/install.sh       instala as ferramentas
```

## Licença

MIT. Cada ferramenta orquestrada tem a própria licença.
