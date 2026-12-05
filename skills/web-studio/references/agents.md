# Diferenças por agente

As regras de design são as mesmas em qualquer agente. Muda só como as ferramentas são chamadas e o que o ambiente permite.

## Nomes das skills

| Skill | Claude Code | Codex |
|---|---|---|
| Web Studio (esta) | `/web-studio:web-studio` | `$web-studio` |
| Hallmark | `hallmark:hallmark` (plugin) ou `hallmark` | `$hallmark` |
| Astryx | `astryx:astryx` (plugin) ou `astryx` | `$astryx` |
| unslop | `unslop:unslop` (plugin) ou `unslop` | `$unslop` |
| Hairline | `hairline-create`, `hairline-adopt` | `$hairline-create`, `$hairline-adopt` |

Se a skill não estiver carregada pelo nome, leia o `SKILL.md` dela direto no disco (caminhos abaixo) e siga o texto.

## Onde ficam

| | Claude Code | Codex |
|---|---|---|
| Skills avulsas | `~/.claude/skills/<nome>/` | `~/.agents/skills/<nome>/` |
| Skills de plugin | `~/.claude/plugins/cache/<marketplace>/<plugin>/<versão>/...` | gerenciado pelo Codex |
| sloplint do Hallmark | `find ~/.claude/plugins -name sloplint.mjs -path '*hallmark*'` | `~/.agents/skills/hallmark/scripts/sloplint.mjs` |
| MCP do 21st | `claude mcp get 21st` | configurado por `21st init --client codex --write` |

## Ambiente

| | Claude Code | Codex |
|---|---|---|
| Perguntas | ferramenta de perguntas (uma vez) | texto simples, uma vez, e espera |
| Subagentes | sim (revisão com contexto limpo pode ir para um subagente) | não: faça a revisão na mesma conversa e diga isso |
| Navegador | Claude in Chrome / navegador embutido, quando disponível | não: entregue o comando e a URL para o usuário abrir |
| Rede | liberada (sujeita a permissão) | desligada por padrão no sandbox `workspace-write`: `21st`, `npm install` e `npx` podem pedir aprovação |
| Hooks de edição | possíveis (o Hallmark tem um hook opcional) | não: o `sloplint` da entrega é a única checagem mecânica |

## Regras específicas do Codex

- Agrupe os arquivos de uma página em um único patch, para o dev server recarregar uma vez.
- Nunca sugira editar `~/.codex/config.toml`, o modo do sandbox ou a política de aprovação. Se algo for bloqueado, diga o que foi bloqueado e siga o fallback de `fallbacks.md`.
- Sem rede: a busca no 21st não funciona; construa a peça você mesmo e avise.
- Sem navegador: o `sloplint --render` do Hallmark precisa de Chrome + `puppeteer-core`; se não rodar, diga que a checagem visual não foi feita.
