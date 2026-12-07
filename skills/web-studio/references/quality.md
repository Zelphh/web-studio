# Checklist de qualidade

Vale para todas as rotas. Na rota A o `sloplint` do Hallmark já cobre boa parte; nas rotas B, C e D este checklist é a revisão.
Derivado do "Floor" do Hallmark, adaptado para funcionar também dentro de um design system.

## Bloqueia a entrega

- [ ] **Build passa** sem erro e sem warning novo de tipo/lint.
- [ ] **Cores e fontes via tokens** (variáveis CSS, tema Tailwind/shadcn ou tokens Astryx). Nenhum hex/rgb/`font-family` literal fora do bloco de tokens.
- [ ] **Foco visível:** todo elemento interativo tem `:focus-visible`, aparecendo na hora.
- [ ] **Movimento:** o feedback previsto para cada mudança de estado aparece com e sem movimento reduzido. Toda animação tem fallback `prefers-reduced-motion: reduce`. Evite `transition: all` e animações de `width`, `height`, `top` e `left`.
- [ ] **Sem rolagem horizontal:** `overflow-x: clip` em `html` e `body` (nunca `hidden`, nunca `100vw`); colunas com imagem usam `minmax(0, 1fr)`; títulos grandes quebram (`overflow-wrap: break-word; min-width: 0`).
- [ ] **Conteúdo visível sem JavaScript** (sites): nada essencial depende de script para aparecer.
- [ ] **Nada inventado:** nenhuma métrica, depoimento, logo ou caso que o usuário não deu.
- [ ] **Hero** (sites): título, frase e ação principal visíveis em 1280×800 sem rolar.
- [ ] **Container** limitado e centralizado: em 1920px crescem as margens, não a largura do texto.
- [ ] **Mobile** em 375px: nada cortado, alvos de toque ≥ 44px, menu funcional.
- [ ] **Contraste** de texto ≥ 4.5:1 (≥ 3:1 para texto grande).
- [ ] **Imagens** com `alt` útil (ou `alt=""` se decorativas) e dimensões definidas.

## Reflexos de "cara de IA" (corrija ou justifique)

Em uma tela nova ou redesenhada, imagine trocar o logo e as cores. Que parte da composição, do conteúdo ou das imagens ainda mostra para qual produto e tarefa a tela foi feita? Se tudo servir para qualquer produto do setor, reforce os elementos específicos antes de ajustar detalhes visuais.

- Gradiente roxo→azul, glow neon, glassmorphism sem motivo.
- Card dentro de card; grade de 3 cards idênticos com ícone + título + frase.
- Emoji como ícone; janela de navegador/SO desenhada à mão.
- "Eyebrow" em CAIXA ALTA espaçada acima de todo título.
- Uma palavra em itálico no meio de um título.
- Pontinhos de status decorativos; metadados unidos por "·"; setas coladas em links.
- Seção de "logos de clientes" ou números sem fonte.

## Apps (rota B)

- [ ] Estados: carregando, vazio, erro e sucesso existem para cada lista/form.
- [ ] Formulários: label visível, mensagem de erro ao lado do campo, botão desabilitado com motivo.
- [ ] Tabelas: cabeçalho fixo ou paginação; números alinhados à direita.
- [ ] Navegação: item atual marcado; rotas com título de página.
- [ ] Sem `<div>`/`<span>` cru onde há componente Astryx equivalente.
