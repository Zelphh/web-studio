# Overdrive

Ative por pedido explícito, como `overdrive <alvo>`, ou quando o usuário aceitar a opção no brief. Pedidos genéricos de visual moderno ou de microinterações ficam no fluxo padrão. Use o público, a tarefa principal e a identidade do projeto para escolher onde uma experiência mais elaborada vale a pena.

1. Use `impeccable overdrive <alvo>` para propor duas direções adequadas à seção. Para cada uma, diga o que a pessoa verá ou poderá fazer, como isso ajuda a experiência, quais assets seriam necessários e o custo em desempenho, compatibilidade e complexidade. Se o Impeccable estiver indisponível, use os mesmos critérios. Siga a escolha guiada do [Web Studio](../SKILL.md#escolha-guiada) e ofereça também a opção de seguir pelo fluxo padrão. Reúna a escolha do efeito com a da estrutura quando puder apresentá-las juntas.
2. Implemente a direção escolhida dentro da rota do projeto. Reaproveite a stack e os assets disponíveis e carregue apenas as skills pertinentes ao efeito, conforme a tabela abaixo.
3. Entregue o conteúdo e a ação principal mesmo com movimento reduzido ou falha no carregamento do efeito. Para 3D ou mídia essencial à composição, prepare uma imagem ou versão estática equivalente. Carregue recursos pesados quando necessários. No navegador, confira o efeito no desktop e no mobile, o fluxo por teclado, a versão com movimento reduzido e o fallback. Ajuste efeitos que atrapalhem a navegação ou apresentem travamentos e reteste.

| Opção | Quando usar | O que conferir antes de propor |
|---|---|---|
| **GSAP** | Imagens em camadas, revelações e transições sincronizadas. Use `gsap-timeline` para sequências e `gsap-scrolltrigger` para movimento ligado à rolagem. | Veja se CSS, Web Animations API ou a biblioteca do projeto já resolvem o efeito. |
| **Three.js** | Cenas com profundidade ou objetos que a pessoa pode girar, aproximar e explorar. Use `threejs-fundamentals` para a cena, `threejs-interaction` para os controles e `threejs-performance` para revisar o custo de renderização. | Confirme se há um modelo aproveitável ou uma forma viável de construí-lo. Defina quais controles preservam a interação no teclado e no toque, e qual imagem estática serve de fallback. |
| **Rive** | Ilustrações e mascotes que respondem a ações ou estados, como o progresso do onboarding. Use `rive` para consultar a integração com o runtime disponível. | Identifique se já existe um arquivo `.riv` ou se há como criar o asset. Mapeie quais estados da interface acionam a animação e preserve o feedback nos controles e textos da própria UI. |

Se a skill especializada estiver indisponível, use a documentação da técnica e as ferramentas que o projeto já oferece. Se faltar um asset ou runtime essencial, proponha uma direção viável para a mesma seção e explique a diferença.
