# Pedido UM (lote 1): fichas e pranchas de Umbra e da final

**Lote 1: fichas de referência.** Fase 4 (Umbra) e final (Câmara Central), [roteiro](../../docs/fases/umbra_final/roteiro_fase4_e_final.md).
**Estado:** UM00 ABERTO. UM04, UM05 e UM01 depois da UM00. UM02 e UM03 depois da UM01. (Decisões D09–D14 tomadas em 30/11/2026.)
**Para:** diretor de arte · **De:** Claude (desenvolvimento) · 30/11/2026
**Diretrizes obrigatórias:** DA-01, DA-02, DA-03 e DA-04, que prevalecem sobre este pedido.

Cada bloco abaixo é um prompt completo. Copie **um por vez**, nesta ordem: **UM00 → UM04 → UM05 → UM01 → UM02 → UM03**, e mande cada um só depois de aprovar o anterior: as fichas seguintes usam a paleta e o traço aprovados nas primeiras. Anexe à UM00 o esboço `docs/fases/umbra_final/esboco_umbra.png` e à UM05 o `esboco_camara_central.png`.

As folhas de produção (lotes 2 e 3) usam as âncoras, cotas e cores **medidas** nestas fichas.

Gerado por `tools/gen_pedidos_umbra_final.py`: para mudar um pedido, mude o script e rode de novo.

| ID | Peça |
|---|---|
| UM00 | Prancha de referência do universo: Umbra |
| UM01 | Ficha de personagem: o Espectro (forma de Daymon em Umbra) |
| UM02 | Ficha de inimigos: Sombra Imitadora, Olho Farol e Rasga-Vão |
| UM03 | Ficha do chefe final: o Eco (base, quatro formas e colosso) |
| UM04 | Prancha de objetos, perigos e coletáveis de Umbra |
| UM05 | Prancha da Câmara Central: máquina, arena, dobras e Poço |

---

## UM00: Prancha de referência do universo: Umbra

````markdown
**[UM00] Prancha de referência do universo: Umbra**

Você é o diretor de arte do Warp Fracture. Siga a DA-01 (`colaboracao/entregas/00_padrao_visual/PADRAO_VISUAL_OFICIAL.md`), a régua **DA-02** (`DA-02_CONSISTENCIA.md`), a receita de cena **DA-03** (`DA-03_RECEITA_DE_CENA.md`) e a assinatura de estilo **DA-04** (`DA-04_ASSINATURA_DE_ESTILO.md`), todas na mesma pasta. Elas prevalecem sobre este pedido. A peça precisa parecer desenhada pelo **mesmo artista** da ficha do Daymon, da Folha de Inimigos do Laboratório Hélix e das peças de Verdâmia. O Deserto de Ferrugem ainda está fora do padrão: **não use as peças DF como referência de estilo** (só de forma, quando o pedido mandar).

**Umbra (Fase 4, último universo):** o avesso do tecido da realidade, o espaço entre os universos por onde as fraturas passam. Não há sol: só um vazio violeta-escuro com ilhas de rocha negra flutuando e **pedaços de outros mundos** que caíram pelas fraturas (um cogumelo de Verdâmia, uma esteira do Deserto, uma estação de Nivária, um corredor do Hélix). **A luz ali é estrangeira e queima**: lâmpadas e faróis são o perigo, a sombra é o abrigo. A poeira do ambiente **sobe** em vez de cair. Zonas: **Margem do Vazio**, **Jardim de Faróis**, **O Instante** (a explosão do Hélix congelada no ar: destroços suspensos em volta do ponto zero) e **Coração de Umbra** (o ponto zero, onde está o 4º fragmento). Tom: estranhamento e medo controlado; no Instante, culpa. Roteiro: `docs/fases/umbra_final/roteiro_fase4_e_final.md` (branch `dev/fase-final`).

Régua DA-02 (resumo):
- **Escala (R1):** D = 400 px = altura do Daymon; no jogo o Daymon tem ~91 px (fator 0,2275), sempre em escala uniforme. Inimigos terrestres 0,55–1,00 D; voadores com A ≥ 0,55 D ou L ≥ 0,70 D; chefes 2,5–3,5 D; interativos 0,5–1,5 D.
- **Contorno (R3, R9):** em personagens e inimigos, traço escuro em no máximo 50% do perímetro externo, cedendo à luz de recorte; objetos inertes podem fechar a borda com traço fino. Só as amostras frias `#101923`, `#1D2A3C`, `#253045`, `#302389`, `#372E4C`, nunca preto. Espessura mediana ≤ 4 px e P90 ≤ 6 px na escala D = 400.
- **Tons e saturação (R4, R5):** 2–3 tons por material dominante, 1 em detalhes; até 12 cores efetivas por figura; volume por planos chapados, sem textura espalhada nem degradê; S médio 0,20–0,55; S > 0,80 em até 10% da área sólida, só em energia e perigo.
- **Cena (R6):** fundo jogável com luma média ≤ 0,20; figura com ≥ 0,10 de diferença de luma em ⅔ do contorno. **Em Umbra a luz é o perigo:** os halos dourados das luzes só aparecem nas próprias fontes e nos feixes, nunca espalhados pelo cenário.
- **Foco dos inimigos (R7):** região focal de 4–10% da silhueta, ≥ 0,20 de luma acima do entorno, em **vermelho de perigo #E0303A**, indicando para onde o inimigo ataca.
- **Construção (R10) e montagem (R11):** planos grandes, detalhe só onde há função, luz de recorte numa direção só; a peça é aprovada como entra no jogo.

Paleta-base proposta para Umbra (ajuste na UM00 e use a aprovada depois): vazio #07060F → #120E24; névoa #2A1B4D; rocha-vazio #1A1730 / #2C2650 / #4A3F7A; **borda das superfícies onde se pousa** violeta-claro #B98CFF (fina, em toda superfície jogável: é como o jogador sabe onde pisar); tecido do vazio (Pontes de Sombra) #1C1538 com trama #3B2B70; membrana #8B5CF6 translúcida; **luz estrangeira (perigo do universo)** branco-dourado #FFE9A8 com halo #FFD27A; destroços do Hélix congelados no azul-aço do laboratório, dessaturados (#3A4A5E, #5B6B80) com bordas de luz parada #9FD8FF; **cor do universo no portal** violeta #9D6BFF; perigo dos inimigos **vermelho #E0303A**; marca do Traje Âncora **ciano #39E6FF** (só no Daymon e no Espectro).

- **ID:** UM00
- **Arquivo(s):** `UM00_prancha_umbra.png` e `UM00_comparacao.png`
- **Finalidade no jogo:** define a paleta, os materiais e a estrutura de valores de Umbra. Todas as peças da fase (Espectro, inimigos, cenário e objetos) e o fundo das cenas do Eco seguem esta prancha. Não entra no jogo.
- **Referências obrigatórias do repositório:** `arte_original/00_Referencias_oficiais/Ficha de Personagem Daymon Sagan.png` (escala, traço e sombreamento: **a referência principal**); `arte_original/00_Referencias_oficiais/Prancha de Elementos do Laboratório Hélix.png` e `colaboracao/entregas/VD_verdamia/E1_pedra_musgo.png` (acabamento de objetos aprovados); `colaboracao/entregas/VD_verdamia/E1_cogumelo_gigante.png`, `E1_arco_templo.png` e `E1_tronco_plataforma.png` (como um universo aprovado foi resolvido em formas simples); `colaboracao/entregas/GL00/` (a noite de Nivária, o universo anterior); o esboço `docs/fases/umbra_final/esboco_umbra.png`.
- **Escala:** amostras na escala D = 400 px, com a silhueta do Daymon (400 px) ao lado de uma ilha e de um teto.
- **Orientação:** cenas vistas de lado, como o jogo.
- **Paleta:** a proposta acima, refinada. Entregue os hex finais por material e função.
- **Dimensões e formato:** PNG de 1536 × 1024 px, prancha com texto permitido (títulos, hex e nomes).
- **Fundo:** o próprio vazio de Umbra nas faixas de cena; azul-violeta escuro chapado nas áreas de amostra.
- **Âncora e apoio:** a linha do topo das ilhas de amostra alinhada com os pés da silhueta do Daymon.
- **Conteúdo e desenho:** (1) **quatro faixas de cena** (~700 × 160 px cada), uma por zona, só fundo e superfícies: **Margem do Vazio** (ilhas negras no vazio, ao longe um pedaço de Verdâmia e um de Nivária flutuando), **Jardim de Faróis** (torres de farol de pedra com feixes dourados varrendo, ilhas pequenas), **O Instante** (a Câmara do Hélix por dentro no segundo da explosão: anel de luz parado, destroços de laboratório suspensos com rastro de movimento congelado) e **Coração de Umbra** (uma esfera de silêncio vazia, quase sem cor, com o ponto zero no centro); (2) **materiais**: rocha-vazio (topo com a borda violeta-clara, face, sombra), tecido do vazio das Pontes de Sombra (sólido e iluminado), membrana de fratura, luz estrangeira (fonte, halo e feixe), destroço do Hélix congelado, pedaço de outro mundo (como se integra ao vazio); 2–3 tons cada; (3) **superfícies de amostra**: ilha de chão, ilha usada como teto (o Espectro anda de cabeça para baixo nela), ponte de sombra, destroço-plataforma, com a silhueta do Daymon; (4) **cores de função**: luz estrangeira (perigo do universo), perigo dos inimigos (vermelho), borda das superfícies (violeta-claro), fratura/universo (violeta), marca do Traje Âncora (ciano), Eco do final (magenta); (5) uma faixa **em cinza** das quatro cenas para provar a estrutura de valores; (6) uma amostra da **poeira que sobe** (3 partículas com o rastro para cima).
- **Antes de apresentar, confira:** monte a `UM00_comparacao.png` com uma faixa de Verdâmia e uma do Laboratório ao lado de cada faixa de Umbra, todas com a silhueta do Daymon a ~90 px; luma média de cada fundo ≤ 0,20; a silhueta se lê em todas as faixas **inclusive dentro de um feixe de luz**; a borda violeta das superfícies aparece a 90 px; o dourado da luz não se espalha pelo cenário; parece o mesmo jogo de Verdâmia e do Laboratório.
- **Entrega:** apresente ao João Marcelo (ficha + comparação) e **só suba depois da aprovação explícita dele**. Coloque os PNGs em `colaboracao/entregas/UM00/` com um `ENTREGA.md`: lista de vistas ou peças, âncoras medidas em pixels, cores por material e função, a referência usada na comparação e **a tabela da DA-02** com meta e resultado (luma média de cada camada de fundo; contraste local de uma figura de teste (silhueta do Espectro) sobre cada camada; tons por material; S médio e área com S > 0,80; hex do contorno dos objetos). Inclua a confirmação da aprovação, o SHA-256 de cada PNG e o que não conseguiu cumprir, com justificativa. Mude a linha UM00 do `colaboracao/STATUS.md` para `ENTREGUE`. Commit com prefixo `[arte]`.
````

---

## UM01: Ficha de personagem: o Espectro (forma de Daymon em Umbra)

````markdown
**[UM01] Ficha de personagem: o Espectro (forma de Daymon em Umbra)**

Você é o diretor de arte do Warp Fracture. Siga a DA-01 (`colaboracao/entregas/00_padrao_visual/PADRAO_VISUAL_OFICIAL.md`), a régua **DA-02** (`DA-02_CONSISTENCIA.md`), a receita de cena **DA-03** (`DA-03_RECEITA_DE_CENA.md`) e a assinatura de estilo **DA-04** (`DA-04_ASSINATURA_DE_ESTILO.md`), todas na mesma pasta. Elas prevalecem sobre este pedido. A peça precisa parecer desenhada pelo **mesmo artista** da ficha do Daymon, da Folha de Inimigos do Laboratório Hélix e das peças de Verdâmia. O Deserto de Ferrugem ainda está fora do padrão: **não use as peças DF como referência de estilo** (só de forma, quando o pedido mandar).

**Umbra (Fase 4, último universo):** o avesso do tecido da realidade, o espaço entre os universos por onde as fraturas passam. Não há sol: só um vazio violeta-escuro com ilhas de rocha negra flutuando e **pedaços de outros mundos** que caíram pelas fraturas (um cogumelo de Verdâmia, uma esteira do Deserto, uma estação de Nivária, um corredor do Hélix). **A luz ali é estrangeira e queima**: lâmpadas e faróis são o perigo, a sombra é o abrigo. A poeira do ambiente **sobe** em vez de cair. Zonas: **Margem do Vazio**, **Jardim de Faróis**, **O Instante** (a explosão do Hélix congelada no ar: destroços suspensos em volta do ponto zero) e **Coração de Umbra** (o ponto zero, onde está o 4º fragmento). Tom: estranhamento e medo controlado; no Instante, culpa. Roteiro: `docs/fases/umbra_final/roteiro_fase4_e_final.md` (branch `dev/fase-final`).

Régua DA-02 (resumo):
- **Escala (R1):** D = 400 px = altura do Daymon; no jogo o Daymon tem ~91 px (fator 0,2275), sempre em escala uniforme. Inimigos terrestres 0,55–1,00 D; voadores com A ≥ 0,55 D ou L ≥ 0,70 D; chefes 2,5–3,5 D; interativos 0,5–1,5 D.
- **Contorno (R3, R9):** em personagens e inimigos, traço escuro em no máximo 50% do perímetro externo, cedendo à luz de recorte; objetos inertes podem fechar a borda com traço fino. Só as amostras frias `#101923`, `#1D2A3C`, `#253045`, `#302389`, `#372E4C`, nunca preto. Espessura mediana ≤ 4 px e P90 ≤ 6 px na escala D = 400.
- **Tons e saturação (R4, R5):** 2–3 tons por material dominante, 1 em detalhes; até 12 cores efetivas por figura; volume por planos chapados, sem textura espalhada nem degradê; S médio 0,20–0,55; S > 0,80 em até 10% da área sólida, só em energia e perigo.
- **Cena (R6):** fundo jogável com luma média ≤ 0,20; figura com ≥ 0,10 de diferença de luma em ⅔ do contorno. **Em Umbra a luz é o perigo:** os halos dourados das luzes só aparecem nas próprias fontes e nos feixes, nunca espalhados pelo cenário.
- **Foco dos inimigos (R7):** região focal de 4–10% da silhueta, ≥ 0,20 de luma acima do entorno, em **vermelho de perigo #E0303A**, indicando para onde o inimigo ataca.
- **Construção (R10) e montagem (R11):** planos grandes, detalhe só onde há função, luz de recorte numa direção só; a peça é aprovada como entra no jogo.

Paleta-base proposta para Umbra (ajuste na UM00 e use a aprovada depois): vazio #07060F → #120E24; névoa #2A1B4D; rocha-vazio #1A1730 / #2C2650 / #4A3F7A; **borda das superfícies onde se pousa** violeta-claro #B98CFF (fina, em toda superfície jogável: é como o jogador sabe onde pisar); tecido do vazio (Pontes de Sombra) #1C1538 com trama #3B2B70; membrana #8B5CF6 translúcida; **luz estrangeira (perigo do universo)** branco-dourado #FFE9A8 com halo #FFD27A; destroços do Hélix congelados no azul-aço do laboratório, dessaturados (#3A4A5E, #5B6B80) com bordas de luz parada #9FD8FF; **cor do universo no portal** violeta #9D6BFF; perigo dos inimigos **vermelho #E0303A**; marca do Traje Âncora **ciano #39E6FF** (só no Daymon e no Espectro).

> Depende da UM00 aprovada. Decisão D09 (30/11/2026): manto com capuz, sem pernas.

**Conceito:** em Umbra, o corpo de Daymon vira sombra. O Espectro é um **manto com capuz, sem pernas**, flutuando um palmo acima do chão; a barra do manto se desfaz em **três pontas** que balançam. Tem **duas mãos longas e finas** saindo das mangas (o Toque Drenante). Dentro do capuz, só os **olhos ovais ciano** do Daymon (os mesmos da ficha oficial). As **faixas ciano #39E6FF** do Traje Âncora viram **costuras** que atravessam o manto (regra do GDD: em toda forma, a marca ciano fica visível). Ele **não pode parecer o Eco**: o Eco é um Daymon humanoide inteiro, roxo-grafite; o Espectro é um manto azul-noite sem pernas.

- **ID:** UM01
- **Arquivo(s):** `UM01_ficha_espectro.png` e `UM01_comparacao.png`
- **Finalidade no jogo:** referência oficial da forma de Umbra. As folhas UM10–UM14 serão desenhadas a partir dela. Não entra no jogo.
- **Referências obrigatórias do repositório:** `arte_original/00_Referencias_oficiais/Ficha de Personagem Daymon Sagan.png` (escala, traço e sombreamento: **a referência principal**); `arte_original/00_Referencias_oficiais/Prancha de Elementos do Laboratório Hélix.png` e `colaboracao/entregas/VD_verdamia/E1_pedra_musgo.png` (acabamento de objetos aprovados); `colaboracao/entregas/VD_verdamia/D0_lince.png` (como uma forma de Daymon foi resolvida: marca ciano, olhos, leitura a 90 px); `colaboracao/entregas/A0_ficha_eco/A0_ficha_eco.png` (o Eco aprovado) e as folhas `colaboracao/entregas/A1_eco_appear` a `A5_eco_vanish` (para **não** parecer com ele); `colaboracao/entregas/UM00/` (paleta de Umbra).
- **Escala:** D = 400 px. O Espectro tem **~0,85 D** do topo do capuz à ponta mais baixa do manto; largura do manto parado ~0,45 D; aberto (planando) até ~0,9 D.
- **Orientação:** frontal, lateral olhando para a **direita** e 3/4.
- **Paleta:** manto azul-noite e índigo (#141A33, #232C52, #3A4A7E, ajuste na UM00), forro do capuz mais escuro, mãos um tom acima do manto; costuras e olhos ciano #39E6FF; nenhum roxo do Eco, nenhum dourado (luz é perigo).
- **Dimensões e formato:** PNG de 1536 × 1024 px, ficha com texto permitido, no layout da ficha oficial do Daymon.
- **Fundo:** o vazio de Umbra chapado (#120E24).
- **Âncora e apoio:** cruz no **ponto de apoio** (8 px abaixo da ponta mais baixa do manto: o Espectro flutua); cruz no **centro do capuz**; cruz na **ponta da mão** (alcance do Toque Drenante, ~70 px de jogo à frente do corpo).
- **Conteúdo e desenho:** (1) frontal; (2) lateral; (3) 3/4; (4) **planando** (manto aberto como um paraquedas, visto de lado); (5) **invertido** (de cabeça para baixo, apoiado num teto: o manto cai "para cima"); (6) **Atravessar** (silhueta esticada, translúcida, com 3 cópias de rastro); (7) **Toque Drenante** (mão longa esticada, fios finos voltando para a mão); (8) **Eclipse** (manto aberto engolindo a luz em volta); (9) **Exposição** em três estágios (fumaça fina; borda branca; clarão) sobre a pose lateral; (10) **transformação** Daymon → Espectro em 5 passos (o corpo vira fumaça de baixo para cima e se fecha no manto); (11) detalhes: olhos no capuz, costura ciano, as três pontas da barra; (12) paleta com hex; (13) faixa de escala ao lado da ficha oficial do Daymon e do Eco A0.
- **Antes de apresentar, confira:** monte a `UM01_comparacao.png` com Daymon, Espectro e Eco (A0) lado a lado em D = 400 px, apoio alinhado; embaixo, a mesma linha a ~90 px sobre as quatro faixas da UM00 e outra só em silhueta. Confira: Espectro e Eco **não se confundem em silhueta nem em cor**; os olhos e as costuras ciano aparecem a 90 px; a forma invertida se lê de imediato; o manto não some no vazio (contraste ≥ 0,10 em ⅔ do contorno).
- **Entrega:** apresente ao João Marcelo (ficha + comparação) e **só suba depois da aprovação explícita dele**. Coloque os PNGs em `colaboracao/entregas/UM01/` com um `ENTREGA.md`: lista de vistas ou peças, âncoras medidas em pixels, cores por material e função, a referência usada na comparação e **a tabela da DA-02** com meta e resultado (A/D, L/D, L/A; hex do contorno; % do perímetro com contorno; espessura mediana e P90; tons por material e cores efetivas; S médio, S dos acentos e área com S > 0,80; contraste local sobre o fundo da zona; resultado em jogo). Inclua a confirmação da aprovação, o SHA-256 de cada PNG e o que não conseguiu cumprir, com justificativa. Mude a linha UM01 do `colaboracao/STATUS.md` para `ENTREGUE`. Commit com prefixo `[arte]`.
````

---

## UM02: Ficha de inimigos: Sombra Imitadora, Olho Farol e Rasga-Vão

````markdown
**[UM02] Ficha de inimigos: Sombra Imitadora, Olho Farol e Rasga-Vão**

Você é o diretor de arte do Warp Fracture. Siga a DA-01 (`colaboracao/entregas/00_padrao_visual/PADRAO_VISUAL_OFICIAL.md`), a régua **DA-02** (`DA-02_CONSISTENCIA.md`), a receita de cena **DA-03** (`DA-03_RECEITA_DE_CENA.md`) e a assinatura de estilo **DA-04** (`DA-04_ASSINATURA_DE_ESTILO.md`), todas na mesma pasta. Elas prevalecem sobre este pedido. A peça precisa parecer desenhada pelo **mesmo artista** da ficha do Daymon, da Folha de Inimigos do Laboratório Hélix e das peças de Verdâmia. O Deserto de Ferrugem ainda está fora do padrão: **não use as peças DF como referência de estilo** (só de forma, quando o pedido mandar).

**Umbra (Fase 4, último universo):** o avesso do tecido da realidade, o espaço entre os universos por onde as fraturas passam. Não há sol: só um vazio violeta-escuro com ilhas de rocha negra flutuando e **pedaços de outros mundos** que caíram pelas fraturas (um cogumelo de Verdâmia, uma esteira do Deserto, uma estação de Nivária, um corredor do Hélix). **A luz ali é estrangeira e queima**: lâmpadas e faróis são o perigo, a sombra é o abrigo. A poeira do ambiente **sobe** em vez de cair. Zonas: **Margem do Vazio**, **Jardim de Faróis**, **O Instante** (a explosão do Hélix congelada no ar: destroços suspensos em volta do ponto zero) e **Coração de Umbra** (o ponto zero, onde está o 4º fragmento). Tom: estranhamento e medo controlado; no Instante, culpa. Roteiro: `docs/fases/umbra_final/roteiro_fase4_e_final.md` (branch `dev/fase-final`).

Régua DA-02 (resumo):
- **Escala (R1):** D = 400 px = altura do Daymon; no jogo o Daymon tem ~91 px (fator 0,2275), sempre em escala uniforme. Inimigos terrestres 0,55–1,00 D; voadores com A ≥ 0,55 D ou L ≥ 0,70 D; chefes 2,5–3,5 D; interativos 0,5–1,5 D.
- **Contorno (R3, R9):** em personagens e inimigos, traço escuro em no máximo 50% do perímetro externo, cedendo à luz de recorte; objetos inertes podem fechar a borda com traço fino. Só as amostras frias `#101923`, `#1D2A3C`, `#253045`, `#302389`, `#372E4C`, nunca preto. Espessura mediana ≤ 4 px e P90 ≤ 6 px na escala D = 400.
- **Tons e saturação (R4, R5):** 2–3 tons por material dominante, 1 em detalhes; até 12 cores efetivas por figura; volume por planos chapados, sem textura espalhada nem degradê; S médio 0,20–0,55; S > 0,80 em até 10% da área sólida, só em energia e perigo.
- **Cena (R6):** fundo jogável com luma média ≤ 0,20; figura com ≥ 0,10 de diferença de luma em ⅔ do contorno. **Em Umbra a luz é o perigo:** os halos dourados das luzes só aparecem nas próprias fontes e nos feixes, nunca espalhados pelo cenário.
- **Foco dos inimigos (R7):** região focal de 4–10% da silhueta, ≥ 0,20 de luma acima do entorno, em **vermelho de perigo #E0303A**, indicando para onde o inimigo ataca.
- **Construção (R10) e montagem (R11):** planos grandes, detalhe só onde há função, luz de recorte numa direção só; a peça é aprovada como entra no jogo.

Paleta-base proposta para Umbra (ajuste na UM00 e use a aprovada depois): vazio #07060F → #120E24; névoa #2A1B4D; rocha-vazio #1A1730 / #2C2650 / #4A3F7A; **borda das superfícies onde se pousa** violeta-claro #B98CFF (fina, em toda superfície jogável: é como o jogador sabe onde pisar); tecido do vazio (Pontes de Sombra) #1C1538 com trama #3B2B70; membrana #8B5CF6 translúcida; **luz estrangeira (perigo do universo)** branco-dourado #FFE9A8 com halo #FFD27A; destroços do Hélix congelados no azul-aço do laboratório, dessaturados (#3A4A5E, #5B6B80) com bordas de luz parada #9FD8FF; **cor do universo no portal** violeta #9D6BFF; perigo dos inimigos **vermelho #E0303A**; marca do Traje Âncora **ciano #39E6FF** (só no Daymon e no Espectro).

> Depende da UM01 aprovada: os inimigos são desenhados para se distinguir do Espectro.

- **ID:** UM02
- **Arquivo(s):** `UM02_ficha_inimigos_umbra.png` e `UM02_comparacao.png`
- **Finalidade no jogo:** referência dos três inimigos de Umbra. As folhas UM30–UM32 serão desenhadas a partir dela. Não entra no jogo.
- **Referências obrigatórias do repositório:** `arte_original/00_Referencias_oficiais/Folha de Inimigos do Laboratório Hélix.png` e `colaboracao/entregas/VD_verdamia/E0_inimigos.png` (traço e linguagem de inimigo: **a referência principal**); `colaboracao/entregas/UM00/` (paleta); `colaboracao/entregas/UM01/` (o Espectro, para conferir o contraste).
- **Escala:** D = 400 px. **Sombra Imitadora:** 0,85 D (a silhueta do Espectro). **Olho Farol:** L ≥ 0,70 D. **Rasga-Vão:** corpo de ~1,0 D de comprimento; o rasgo na parede tem ~0,6 D de altura.
- **Orientação:** lateral olhando para a **direita** e frontal de cada; o Rasga-Vão também saindo do rasgo.
- **Paleta:** materiais de Umbra (UM00), **mais escuros ou mais claros que o fundo** onde vivem; foco **vermelho #E0303A**; a luz do Olho Farol no dourado da luz estrangeira; nenhum ciano (é do Espectro).
- **Dimensões e formato:** PNG de 1536 × 1024 px, ficha com texto permitido.
- **Fundo:** o vazio de Umbra chapado.
- **Âncora e apoio:** Sombra com o apoio igual ao do Espectro. Olho Farol com cruz no centro e na **pupila** (origem do cone). Rasga-Vão com cruz na **boca** e no ponto em que o corpo sai do rasgo.
- **Conteúdo e desenho:** **Sombra Imitadora** (Margem, Jardim, Instante): a mesma silhueta de manto do Espectro, mas **sem as costuras ciano**, de um preto-violeta opaco, com dois olhos **vermelhos**; ela repete o percurso do jogador com 1 s de atraso e se desfaz na luz. Mostre: (1) lateral; (2) frontal; (3) surgindo do chão; (4) **desfazendo na luz** (3 passos, de cima para baixo). **Olho Farol** (Jardim, Instante): um olho de pedra com pálpebra, do tamanho de um drone, que flutua e varre um cone de luz. A pupila é o foco vermelho; o cone sai dela. Mostre: (5) lateral com o cone (cone em peça separada); (6) frontal; (7) **alerta** (pálpebra arregalada); (8) **fechado** (drenado ou no Eclipse). **Rasga-Vão** (Jardim, Coração): uma enguia de vazio, corpo longo e liso com uma boca de bordas violeta e um único olho vermelho, que mora nos **rasgos** das paredes. Mostre: (9) o rasgo vazio; (10) o rasgo com o **aviso** (brilho vermelho); (11) o **bote** (corpo esticado para fora); (12) **preso** no fim do bote. Ainda: (13) paleta com hex; (14) faixa de escala com o Espectro.
- **Antes de apresentar, confira:** monte a `UM02_comparacao.png` com o Espectro (UM01) e o Rastejador e o Drone da Folha de Inimigos do Laboratório ao lado dos três, apoio alinhado; embaixo, a mesma linha a ~90 px sobre a faixa de pior contraste da UM00. Confira: o foco vermelho aparece a 90 px e aponta o ataque; **a Sombra Imitadora e o Espectro se distinguem a 90 px** (costuras ciano × olhos vermelhos); o cone do Olho Farol se lê como perigo; o aviso do rasgo é visível antes do bote.
- **Entrega:** apresente ao João Marcelo (ficha + comparação) e **só suba depois da aprovação explícita dele**. Coloque os PNGs em `colaboracao/entregas/UM02/` com um `ENTREGA.md`: lista de vistas ou peças, âncoras medidas em pixels, cores por material e função, a referência usada na comparação e **a tabela da DA-02** com meta e resultado (A/D, L/D, L/A; hex do contorno; % do perímetro com contorno; espessura mediana e P90; tons por material e cores efetivas; S médio, S dos acentos e área com S > 0,80; contraste local sobre o fundo da zona; área, luma e tamanho do foco; resultado em jogo, para cada inimigo). Inclua a confirmação da aprovação, o SHA-256 de cada PNG e o que não conseguiu cumprir, com justificativa. Mude a linha UM02 do `colaboracao/STATUS.md` para `ENTREGUE`. Commit com prefixo `[arte]`.
````

---

## UM03: Ficha do chefe final: o Eco (base, quatro formas e colosso)

````markdown
**[UM03] Ficha do chefe final: o Eco (base, quatro formas e colosso)**

Você é o diretor de arte do Warp Fracture. Siga a DA-01 (`colaboracao/entregas/00_padrao_visual/PADRAO_VISUAL_OFICIAL.md`), a régua **DA-02** (`DA-02_CONSISTENCIA.md`), a receita de cena **DA-03** (`DA-03_RECEITA_DE_CENA.md`) e a assinatura de estilo **DA-04** (`DA-04_ASSINATURA_DE_ESTILO.md`), todas na mesma pasta. Elas prevalecem sobre este pedido. A peça precisa parecer desenhada pelo **mesmo artista** da ficha do Daymon, da Folha de Inimigos do Laboratório Hélix e das peças de Verdâmia. O Deserto de Ferrugem ainda está fora do padrão: **não use as peças DF como referência de estilo** (só de forma, quando o pedido mandar).

**Final: Câmara Central do Hélix.** Daymon volta ao laboratório com os quatro fragmentos. O Hélix está tomado pelas fraturas: rachaduras roxas atravessam o teto e **ilhas negras de Umbra flutuam dentro dos corredores**. A Câmara é uma sala circular em volta da **Máquina de Dobra** (um anel vertical de ~700 px de jogo com quatro soquetes: Verdâmia lima, Ferrumgrado âmbar, Nivária rosa, Umbra violeta). Ali o jogador enfrenta o **Eco**, a cópia de Daymon que ficou presa em Umbra, trocando livremente entre as cinco formas (humano, Lince-Vagalume, Autômato, Yeti e Espectro). No Ato II a arena **se dobra** em cada universo; no Ato III o jogador sobe pelo **Poço da Máquina**. Tom: clímax, depois alívio e esperança. Roteiro: `docs/fases/umbra_final/roteiro_fase4_e_final.md` (branch `dev/fase-final`).

Régua DA-02 (resumo):
- **Escala (R1):** D = 400 px = altura do Daymon; no jogo o Daymon tem ~91 px (fator 0,2275), sempre em escala uniforme. Inimigos terrestres 0,55–1,00 D; voadores com A ≥ 0,55 D ou L ≥ 0,70 D; chefes 2,5–3,5 D; interativos 0,5–1,5 D.
- **Contorno (R3, R9):** em personagens e inimigos, traço escuro em no máximo 50% do perímetro externo, cedendo à luz de recorte; objetos inertes podem fechar a borda com traço fino. Só as amostras frias `#101923`, `#1D2A3C`, `#253045`, `#302389`, `#372E4C`, nunca preto. Espessura mediana ≤ 4 px e P90 ≤ 6 px na escala D = 400.
- **Tons e saturação (R4, R5):** 2–3 tons por material dominante, 1 em detalhes; até 12 cores efetivas por figura; volume por planos chapados, sem textura espalhada nem degradê; S médio 0,20–0,55; S > 0,80 em até 10% da área sólida, só em energia e perigo.
- **Cena (R6):** fundo jogável com luma média ≤ 0,20; figura com ≥ 0,10 de diferença de luma em ⅔ do contorno. **Em Umbra a luz é o perigo:** os halos dourados das luzes só aparecem nas próprias fontes e nos feixes, nunca espalhados pelo cenário.
- **Foco dos inimigos (R7):** região focal de 4–10% da silhueta, ≥ 0,20 de luma acima do entorno, em **vermelho de perigo #E0303A**, indicando para onde o inimigo ataca.
- **Construção (R10) e montagem (R11):** planos grandes, detalhe só onde há função, luz de recorte numa direção só; a peça é aprovada como entra no jogo.

Paleta da final: o Hélix da Prancha de Elementos (azul-aço #0A1220, #141B26, #1E2A3A, #3A4A5E; luz #E8F4FF; ciano #2EC7E6) com as fraturas roxas mais fortes (#6B2FA8 → #B26CEB) e as ilhas de Umbra (#1A1730 / #2C2650, borda #B98CFF). Cores dos soquetes e das dobras: **Verdâmia lima #A6E05A**, **Ferrumgrado âmbar #F2B24C**, **Nivária rosa #FF8FD0**, **Umbra violeta #9D6BFF**. **O Eco no final** é roxo-grafite (#1E1430, #2E1F4A, #4A3270, da ficha A0) com a rachadura **magenta #C04BFF** (decisão D13); o Daymon e as formas dele mantêm o **ciano #39E6FF**. Os dois nunca dividem a mesma cor de acento.

> Depende da UM01 aprovada. Decisão D13 (30/11/2026): rachadura magenta. Atualiza o Eco da A0 para a luta final; a A0 continua valendo para o Hélix.

**Conceito:** o Eco é a cópia da mente de Daymon que ficou presa em Umbra na explosão. No final, ele absorveu a energia dos quatro fragmentos e **copia as formas de Daymon**. Toda forma do Eco é a forma de Daymon **"errada"**: a mesma silhueta, a paleta roxo-grafite da A0 e a **rachadura magenta** no lugar da marca ciano. A inquietação vem do rosto, da postura e da cor, **não de uma mudança de estilo** (regra da A0).

- **ID:** UM03
- **Arquivo(s):** `UM03_ficha_eco_final.png`, `UM03_formas_eco.png` e `UM03_comparacao.png`
- **Finalidade no jogo:** referência do Eco na luta final. As folhas EC100–EC107 serão desenhadas a partir dela. Não entra no jogo.
- **Referências obrigatórias do repositório:** `colaboracao/entregas/A0_ficha_eco/A0_ficha_eco.png` (o Eco aprovado) e as folhas `colaboracao/entregas/A1_eco_appear` a `A5_eco_vanish`; as formas jogáveis aprovadas: Lince-Vagalume `colaboracao/entregas/VD_verdamia/D0_lince.png` e `D_lince_*.png`; Autômato `colaboracao/entregas/DF02/DF02_ficha_automato_v2.png` (só a forma; o acabamento segue a DA-04); Yeti `assets/nivaria/yeti/yeti_sheet.png` (do Caio, branch `dev/neve-fase`); Espectro `colaboracao/entregas/UM01/`; `colaboracao/entregas/UM00/`.
- **Escala:** D = 400 px. Eco base: 1,0 D (como o Daymon). Cada forma do Eco: **a mesma escala da forma de Daymon correspondente**. Eco no topo do Poço (Ato III): **2,5 D** (só torso, braços e cabeça, saindo da máquina).
- **Orientação:** lateral olhando para a **direita** e frontal do Eco base; lateral de cada forma; frontal do colosso.
- **Paleta:** a da A0 (#1E1430, #2E1F4A, #4A3270) com a rachadura **magenta #C04BFF** e os olhos frios da A0. Nas formas, a rachadura fica onde a forma de Daymon tem a marca ciano. Nenhum ciano no Eco.
- **Dimensões e formato:** duas pranchas PNG de 1536 × 1024 px (base + colosso; quatro formas), texto permitido.
- **Fundo:** a Câmara Central escurecida (azul-aço #0A1220 chapado).
- **Âncora e apoio:** apoio de cada figura numa linha de chão comum; cruz no **núcleo** (o ponto fraco: no peito do Eco base, no lugar equivalente em cada forma, no centro do torso do colosso).
- **Conteúdo e desenho:** **Prancha 1:** (1) Eco base lateral e (2) frontal, com a rachadura magenta; (3) a **janela de cópia** (o anel que fecha em volta dele em 0,8 s antes de copiar a forma); (4) o **Abraço** (aviso e agarrão, como na A4); (5) **núcleo exposto** (o peito se abre, núcleo magenta pulsando); (6) **colosso do Ato III**: o Eco saindo do topo da Máquina de Dobra, 2,5 D, com os braços apoiados no anel, e o núcleo exposto; (7) detalhes: rosto, rachadura, núcleo. **Prancha 2:** **Eco-Lince**, **Eco-Autômato** (com a **placa do peito como peça separada**, que o ímã arranca), **Eco-Yeti** e **Eco-Espectro**, cada um ao lado da forma de Daymon correspondente, na mesma escala; para cada um: lateral, golpe-assinatura (mergulho; chamar os martelos; rolar a bola de neve; sumir na sombra) e núcleo exposto.
- **Antes de apresentar, confira:** monte a `UM03_comparacao.png` com cada par **forma de Daymon × forma do Eco** a 400 px e a ~90 px, e só em silhueta. Confira: **o par tem a mesma silhueta** (é a cópia) e **se distingue na hora pela cor do acento** (ciano × magenta) e pela paleta; o núcleo aparece a 90 px; o Eco base continua sendo o Eco da A0.
- **Entrega:** apresente ao João Marcelo (ficha + comparação) e **só suba depois da aprovação explícita dele**. Coloque os PNGs em `colaboracao/entregas/UM03/` com um `ENTREGA.md`: lista de vistas ou peças, âncoras medidas em pixels, cores por material e função, a referência usada na comparação e **a tabela da DA-02** com meta e resultado (A/D, L/D, L/A; hex do contorno; % do perímetro com contorno; espessura mediana e P90; tons por material e cores efetivas; S médio, S dos acentos e área com S > 0,80; contraste local sobre o fundo da zona; resultado em jogo). Inclua a confirmação da aprovação, o SHA-256 de cada PNG e o que não conseguiu cumprir, com justificativa. Mude a linha UM03 do `colaboracao/STATUS.md` para `ENTREGUE`. Commit com prefixo `[arte]`.
````

---

## UM04: Prancha de objetos, perigos e coletáveis de Umbra

````markdown
**[UM04] Prancha de objetos, perigos e coletáveis de Umbra**

Você é o diretor de arte do Warp Fracture. Siga a DA-01 (`colaboracao/entregas/00_padrao_visual/PADRAO_VISUAL_OFICIAL.md`), a régua **DA-02** (`DA-02_CONSISTENCIA.md`), a receita de cena **DA-03** (`DA-03_RECEITA_DE_CENA.md`) e a assinatura de estilo **DA-04** (`DA-04_ASSINATURA_DE_ESTILO.md`), todas na mesma pasta. Elas prevalecem sobre este pedido. A peça precisa parecer desenhada pelo **mesmo artista** da ficha do Daymon, da Folha de Inimigos do Laboratório Hélix e das peças de Verdâmia. O Deserto de Ferrugem ainda está fora do padrão: **não use as peças DF como referência de estilo** (só de forma, quando o pedido mandar).

**Umbra (Fase 4, último universo):** o avesso do tecido da realidade, o espaço entre os universos por onde as fraturas passam. Não há sol: só um vazio violeta-escuro com ilhas de rocha negra flutuando e **pedaços de outros mundos** que caíram pelas fraturas (um cogumelo de Verdâmia, uma esteira do Deserto, uma estação de Nivária, um corredor do Hélix). **A luz ali é estrangeira e queima**: lâmpadas e faróis são o perigo, a sombra é o abrigo. A poeira do ambiente **sobe** em vez de cair. Zonas: **Margem do Vazio**, **Jardim de Faróis**, **O Instante** (a explosão do Hélix congelada no ar: destroços suspensos em volta do ponto zero) e **Coração de Umbra** (o ponto zero, onde está o 4º fragmento). Tom: estranhamento e medo controlado; no Instante, culpa. Roteiro: `docs/fases/umbra_final/roteiro_fase4_e_final.md` (branch `dev/fase-final`).

Régua DA-02 (resumo):
- **Escala (R1):** D = 400 px = altura do Daymon; no jogo o Daymon tem ~91 px (fator 0,2275), sempre em escala uniforme. Inimigos terrestres 0,55–1,00 D; voadores com A ≥ 0,55 D ou L ≥ 0,70 D; chefes 2,5–3,5 D; interativos 0,5–1,5 D.
- **Contorno (R3, R9):** em personagens e inimigos, traço escuro em no máximo 50% do perímetro externo, cedendo à luz de recorte; objetos inertes podem fechar a borda com traço fino. Só as amostras frias `#101923`, `#1D2A3C`, `#253045`, `#302389`, `#372E4C`, nunca preto. Espessura mediana ≤ 4 px e P90 ≤ 6 px na escala D = 400.
- **Tons e saturação (R4, R5):** 2–3 tons por material dominante, 1 em detalhes; até 12 cores efetivas por figura; volume por planos chapados, sem textura espalhada nem degradê; S médio 0,20–0,55; S > 0,80 em até 10% da área sólida, só em energia e perigo.
- **Cena (R6):** fundo jogável com luma média ≤ 0,20; figura com ≥ 0,10 de diferença de luma em ⅔ do contorno. **Em Umbra a luz é o perigo:** os halos dourados das luzes só aparecem nas próprias fontes e nos feixes, nunca espalhados pelo cenário.
- **Foco dos inimigos (R7):** região focal de 4–10% da silhueta, ≥ 0,20 de luma acima do entorno, em **vermelho de perigo #E0303A**, indicando para onde o inimigo ataca.
- **Construção (R10) e montagem (R11):** planos grandes, detalhe só onde há função, luz de recorte numa direção só; a peça é aprovada como entra no jogo.

Paleta-base proposta para Umbra (ajuste na UM00 e use a aprovada depois): vazio #07060F → #120E24; névoa #2A1B4D; rocha-vazio #1A1730 / #2C2650 / #4A3F7A; **borda das superfícies onde se pousa** violeta-claro #B98CFF (fina, em toda superfície jogável: é como o jogador sabe onde pisar); tecido do vazio (Pontes de Sombra) #1C1538 com trama #3B2B70; membrana #8B5CF6 translúcida; **luz estrangeira (perigo do universo)** branco-dourado #FFE9A8 com halo #FFD27A; destroços do Hélix congelados no azul-aço do laboratório, dessaturados (#3A4A5E, #5B6B80) com bordas de luz parada #9FD8FF; **cor do universo no portal** violeta #9D6BFF; perigo dos inimigos **vermelho #E0303A**; marca do Traje Âncora **ciano #39E6FF** (só no Daymon e no Espectro).

> Depende da UM00 aprovada.

- **ID:** UM04
- **Arquivo(s):** `UM04_prancha_objetos_umbra.png` e `UM04_comparacao.png`
- **Finalidade no jogo:** referência de todos os objetos de Umbra. As folhas UM60–UM63 e UM70–UM72 saem dela. Não entra no jogo.
- **Referências obrigatórias do repositório:** `arte_original/00_Referencias_oficiais/Ficha de Personagem Daymon Sagan.png` (escala, traço e sombreamento: **a referência principal**); `arte_original/00_Referencias_oficiais/Prancha de Elementos do Laboratório Hélix.png` e `colaboracao/entregas/VD_verdamia/E1_pedra_musgo.png` (acabamento de objetos aprovados); `colaboracao/entregas/GL04/` (como os objetos de Nivária foram resolvidos); `colaboracao/entregas/UM00/`.
- **Escala:** D = 400 px; cada objeto com a silhueta do Daymon ao lado. Tamanhos de jogo no roteiro (seção 4).
- **Orientação:** lateral.
- **Dimensões e formato:** PNG de 1536 × 1024 px, texto permitido.
- **Fundo:** o vazio de Umbra chapado.
- **Âncora e apoio:** cruz no ponto de apoio de cada objeto e no **ponto de origem da luz** das fontes.
- **Conteúdo e desenho:** **Perigos:** (1) **Lâmpada de Fase** (~0,4 D, presa numa ilha por um suporte), acesa, apagada (drenada) e piscando antes de voltar; (2) **Farol** (torre de pedra de ~2,5 D com a lente que gira) e um trecho do **feixe**; (3) **Rasgo** na parede (do Rasga-Vão), parado e em aviso; (4) **onda de choque** do Instante (uma frente de luz e destroços). **Superfícies especiais:** (5) **Ponte de Sombra** em três estados por célula (sólida: trama escura; aviso: piscando; iluminada: transparente com brilho); (6) **Membrana** (parede fina de trama violeta translúcida; parada e ondulando quando o Espectro atravessa); (7) seis **destroços do Instante** que viram plataforma (bancada, pedaço de parede com painel, monitor, tubo, porta de emergência, laje de piso), cada um com o rastro de movimento congelado e a borda de luz parada. **Interação:** (8) **Lanterna Negra** (checkpoint: uma lanterna de ferro que emite luz **escura**, um halo violeta que escurece em volta), apagada e acesa; (9) **Espelho de Fase** (placa no chão com moldura, gravando e reproduzindo); (10) **Relógio do Instante** (terminal do Hélix com um mostrador de ponteiro único) e o **Ponteiro** solto (o item que Daymon leva); (11) **Lâmina de corrente lateral** (a marca de chão que mostra a direção da gravidade no Salão Torto). **Coletáveis:** (12) **fragmento 4** (cristal da Máquina de Dobra no violeta de Umbra, girando) e a **esfera de silêncio** do ponto zero; (13) **Núcleo de Integridade** na versão de Umbra; (14) **Registro** (tablet do Hélix caído); (15) Célula de Fase. **Decoração narrativa:** (16) quatro **pedaços de outros mundos** flutuando (um cogumelo de Verdâmia, um trecho de esteira, uma estação de Nivária, um pedaço de corredor do Hélix), já integrados ao vazio. (17) paleta.
- **Antes de apresentar, confira:** monte a `UM04_comparacao.png` com os objetos a ~90 px de Daymon sobre a faixa de pior contraste da UM00. Confira: **o que fere tem luz dourada ou vermelho; o que é seguro não tem**; a Ponte sólida e a iluminada se distinguem sem cor (em cinza); a Membrana é a mesma em toda parte; os destroços se leem como plataformas (topo plano e borda de luz).
- **Entrega:** apresente ao João Marcelo (ficha + comparação) e **só suba depois da aprovação explícita dele**. Coloque os PNGs em `colaboracao/entregas/UM04/` com um `ENTREGA.md`: lista de vistas ou peças, âncoras medidas em pixels, cores por material e função, a referência usada na comparação e **a tabela da DA-02** com meta e resultado (luma média de cada camada de fundo; contraste local de uma figura de teste (silhueta do Espectro) sobre cada camada; tons por material; S médio e área com S > 0,80; hex do contorno dos objetos). Inclua a confirmação da aprovação, o SHA-256 de cada PNG e o que não conseguiu cumprir, com justificativa. Mude a linha UM04 do `colaboracao/STATUS.md` para `ENTREGUE`. Commit com prefixo `[arte]`.
````

---

## UM05: Prancha da Câmara Central: máquina, arena, dobras e Poço

````markdown
**[UM05] Prancha da Câmara Central: máquina, arena, dobras e Poço**

Você é o diretor de arte do Warp Fracture. Siga a DA-01 (`colaboracao/entregas/00_padrao_visual/PADRAO_VISUAL_OFICIAL.md`), a régua **DA-02** (`DA-02_CONSISTENCIA.md`), a receita de cena **DA-03** (`DA-03_RECEITA_DE_CENA.md`) e a assinatura de estilo **DA-04** (`DA-04_ASSINATURA_DE_ESTILO.md`), todas na mesma pasta. Elas prevalecem sobre este pedido. A peça precisa parecer desenhada pelo **mesmo artista** da ficha do Daymon, da Folha de Inimigos do Laboratório Hélix e das peças de Verdâmia. O Deserto de Ferrugem ainda está fora do padrão: **não use as peças DF como referência de estilo** (só de forma, quando o pedido mandar).

**Final: Câmara Central do Hélix.** Daymon volta ao laboratório com os quatro fragmentos. O Hélix está tomado pelas fraturas: rachaduras roxas atravessam o teto e **ilhas negras de Umbra flutuam dentro dos corredores**. A Câmara é uma sala circular em volta da **Máquina de Dobra** (um anel vertical de ~700 px de jogo com quatro soquetes: Verdâmia lima, Ferrumgrado âmbar, Nivária rosa, Umbra violeta). Ali o jogador enfrenta o **Eco**, a cópia de Daymon que ficou presa em Umbra, trocando livremente entre as cinco formas (humano, Lince-Vagalume, Autômato, Yeti e Espectro). No Ato II a arena **se dobra** em cada universo; no Ato III o jogador sobe pelo **Poço da Máquina**. Tom: clímax, depois alívio e esperança. Roteiro: `docs/fases/umbra_final/roteiro_fase4_e_final.md` (branch `dev/fase-final`).

Régua DA-02 (resumo):
- **Escala (R1):** D = 400 px = altura do Daymon; no jogo o Daymon tem ~91 px (fator 0,2275), sempre em escala uniforme. Inimigos terrestres 0,55–1,00 D; voadores com A ≥ 0,55 D ou L ≥ 0,70 D; chefes 2,5–3,5 D; interativos 0,5–1,5 D.
- **Contorno (R3, R9):** em personagens e inimigos, traço escuro em no máximo 50% do perímetro externo, cedendo à luz de recorte; objetos inertes podem fechar a borda com traço fino. Só as amostras frias `#101923`, `#1D2A3C`, `#253045`, `#302389`, `#372E4C`, nunca preto. Espessura mediana ≤ 4 px e P90 ≤ 6 px na escala D = 400.
- **Tons e saturação (R4, R5):** 2–3 tons por material dominante, 1 em detalhes; até 12 cores efetivas por figura; volume por planos chapados, sem textura espalhada nem degradê; S médio 0,20–0,55; S > 0,80 em até 10% da área sólida, só em energia e perigo.
- **Cena (R6):** fundo jogável com luma média ≤ 0,20; figura com ≥ 0,10 de diferença de luma em ⅔ do contorno. **Em Umbra a luz é o perigo:** os halos dourados das luzes só aparecem nas próprias fontes e nos feixes, nunca espalhados pelo cenário.
- **Foco dos inimigos (R7):** região focal de 4–10% da silhueta, ≥ 0,20 de luma acima do entorno, em **vermelho de perigo #E0303A**, indicando para onde o inimigo ataca.
- **Construção (R10) e montagem (R11):** planos grandes, detalhe só onde há função, luz de recorte numa direção só; a peça é aprovada como entra no jogo.

Paleta da final: o Hélix da Prancha de Elementos (azul-aço #0A1220, #141B26, #1E2A3A, #3A4A5E; luz #E8F4FF; ciano #2EC7E6) com as fraturas roxas mais fortes (#6B2FA8 → #B26CEB) e as ilhas de Umbra (#1A1730 / #2C2650, borda #B98CFF). Cores dos soquetes e das dobras: **Verdâmia lima #A6E05A**, **Ferrumgrado âmbar #F2B24C**, **Nivária rosa #FF8FD0**, **Umbra violeta #9D6BFF**. **O Eco no final** é roxo-grafite (#1E1430, #2E1F4A, #4A3270, da ficha A0) com a rachadura **magenta #C04BFF** (decisão D13); o Daymon e as formas dele mantêm o **ciano #39E6FF**. Os dois nunca dividem a mesma cor de acento.

> Depende da UM00 aprovada.

- **ID:** UM05
- **Arquivo(s):** `UM05_prancha_camara_central.png`, `UM05_esquema_arena.png` e `UM05_comparacao.png`
- **Finalidade no jogo:** referência do cenário final. As peças CC50–CC55 saem dela. Não entra no jogo.
- **Referências obrigatórias do repositório:** `arte_original/00_Referencias_oficiais/Prancha de Elementos do Laboratório Hélix.png` (**a referência principal**: é o Hélix); `colaboracao/entregas/PT00/PT00_ficha_portais.png` (o anel do Arco e os glifos); `colaboracao/entregas/UM00/` (ilhas de Umbra); `colaboracao/entregas/VD_verdamia/`, `colaboracao/entregas/GL00/` e a ficha `DF02` (só a forma) para as dobras; o esboço `docs/fases/umbra_final/esboco_camara_central.png`.
- **Escala:** D = 400 px. A arena tem 1.600 × 900 px **de jogo** (≈ 7.000 × 4.000 na escala D); desenhe o esquema em escala reduzida com as medidas de jogo anotadas.
- **Orientação:** vista lateral.
- **Dimensões e formato:** prancha e esquema em PNG de 1536 × 1024 px, texto permitido.
- **Fundo:** o próprio cenário.
- **Âncora e apoio:** o chão da arena (y 840 de jogo) marcado; o centro do anel (eixo do espelho do Ato I) marcado.
- **Conteúdo e desenho:** (1) a **Máquina de Dobra** (anel vertical de ~700 px de jogo, com suportes, cabos e o núcleo vazio no centro) em três estados: desligada com os quatro soquetes vazios; ligada com os quatro fragmentos (lima, âmbar, rosa, violeta); **rasgada** no centro (de onde o Eco sai); (2) a **arena** completa no esquema (chão, duas plataformas suspensas de 200 px em y 560, paredes) com o Daymon e o Eco em escala; (3) as **quatro dobras** do Ato II como faixas da mesma arena: Verdâmia (paredes de cogumelo nas laterais, chão de raízes), Ferrumgrado (esteira no chão, prensa num lado, ganchos dos martelos no teto), Nivária (chão de gelo, estalactites), Umbra (ilhas no teto, uma lâmpada e um farol); e uma **Dobra Dupla** (metade de cada, com a costura visível); (4) o **Poço da Máquina** (900 × 3.200 de jogo) em corte, com os quatro trechos (de baixo para cima: Verdâmia, Ferrumgrado, Nivária, Umbra) e o vazio subindo; (5) o **corredor do Hélix fraturado** (o caminho até a Câmara), com ilhas de Umbra flutuando dentro do laboratório; (6) paleta e as quatro cores de soquete.
- **Antes de apresentar, confira:** monte a `UM05_comparacao.png` com uma cena aprovada do Laboratório ao lado da Câmara, com a silhueta do Daymon a ~90 px; **as quatro dobras se reconhecem de longe** como cada universo e continuam sendo a mesma arena (chão no mesmo lugar); a Máquina não compete com as figuras (luma do fundo ≤ 0,20 onde há luta).
- **Entrega:** apresente ao João Marcelo (ficha + comparação) e **só suba depois da aprovação explícita dele**. Coloque os PNGs em `colaboracao/entregas/UM05/` com um `ENTREGA.md`: lista de vistas ou peças, âncoras medidas em pixels, cores por material e função, a referência usada na comparação e **a tabela da DA-02** com meta e resultado (luma média de cada camada de fundo; contraste local de uma figura de teste (silhueta do Espectro) sobre cada camada; tons por material; S médio e área com S > 0,80; hex do contorno dos objetos). Inclua a confirmação da aprovação, o SHA-256 de cada PNG e o que não conseguiu cumprir, com justificativa. Mude a linha UM05 do `colaboracao/STATUS.md` para `ENTREGUE`. Commit com prefixo `[arte]`.
````

---
