# Hairline

Figuras isométricas desenhadas só com linhas, que reagem ao ponteiro. Pacote `@lucasmarkes/hairline` (sem dependências, ESM; React 18+ opcional em `@lucasmarkes/hairline/react`) e duas skills:

- `hairline-create <ideia>` → propõe 2–3 conceitos, desenha o escolhido, entrega `hairline-<nome>.html` autocontido.
- `hairline-adopt <arquivo.svg>` → transforma um ícone/logo/ilustração SVG existente em figura Hairline.

Galeria: https://hairline.lucasmarkes.com

## Quando usar

- Hero de site sem foto/screenshot real: uma figura que representa a ideia do produto (ex.: "um funil de vendas", "um servidor recebendo pedidos").
- Seções explicativas ("como funciona") no lugar de ícones genéricos.
- Estados vazios e telas de erro em app.
- Ícone/logo do usuário ganhando vida (`hairline-adopt`).

## Quando não usar

- Quando há material real (fotos, screenshots do produto): material real sempre vence ilustração.
- Mais de uma ou duas figuras por página: vira enfeite.
- Para simular interface, janela de navegador ou dashboard falso (o Hallmark proíbe "janela desenhada").
- Em projeto Astryx, só se encaixar como ilustração isolada; não substitui componentes.

## Integração

1. Gere a figura com a skill (ela valida e confere no navegador).
2. Para colocar no site:
   - HTML estático: incorpore o `<svg>`/script do arquivo gerado na seção.
   - React: `npm i @lucasmarkes/hairline` e use o adaptador `@lucasmarkes/hairline/react`, passando a cor do traço pelos tokens do projeto.
3. A cor do traço segue o token de texto/acento do projeto. Tamanho segue o grid (nada de `100vw`).
4. Confirme que a figura tem fallback estático com movimento reduzido.

A primeira checagem visual da skill instala `playwright-core` em `~/.cache/hairline-look` (uma vez, fora do projeto).
