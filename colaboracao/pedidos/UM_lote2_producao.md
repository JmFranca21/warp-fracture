# Pedido UM (lote 2): produção de Umbra

**Lote 2: folhas de produção.** Fase 4, Umbra ([roteiro](../../docs/fases/umbra_final/roteiro_fase4_e_final.md)).
**Estado:** com a UM00, a UM01 e a UM02 aprovadas, estão **ABERTOS** o cenário (UM50–UM59), o glifo (UM90), o Espectro (UM10–UM14) e os inimigos (UM30–UM32). As superfícies especiais (UM60–UM63) e os objetos (UM70–UM72) esperam a UM04. Cada pedido diz qual ficha usa.
**Para:** diretor de arte · **De:** Claude (desenvolvimento) · 01/12/2026

A fase já roda com **placeholders** desenhados por código (menu → "Prévia: Umbra"): compare cada entrega com o que está no jogo. Ordem sugerida: **cenário primeiro** (UM55 → UM50 → UM51 → UM53 → UM52 → UM54 → UM56 → UM57 → UM58 → UM59), depois o Espectro (UM10 → UM11 → UM12 → UM14 → UM13), as superfícies especiais (UM60 → UM61 → UM62 → UM63), os inimigos (UM30 → UM31 → UM32), os objetos (UM70 → UM71 → UM72) e o glifo (UM90). **Os pedidos de cenário seguem a DA-03** e cada entrega traz a prancha de cena ao lado do Laboratório e de Verdâmia.

Cada bloco é um prompt completo. Copie **um por vez** e mande o seguinte só depois de aprovar o anterior.

| ID | Peça |
|---|---|
| UM10 | Espectro: folhas de movimento |
| UM11 | Espectro: Toque Drenante e Eclipse |
| UM12 | Espectro: Exposição (sobreposição) |
| UM13 | Transformação Daymon ↔ Espectro |
| UM14 | Efeitos do Espectro |
| UM30 | Sombra Imitadora: folha de animação |
| UM31 | Olho Farol: folha de animação e cone de luz |
| UM32 | Rasga-Vão: folha de animação e rasgo |
| UM50 | Fundo distante: o vazio de Umbra |
| UM51 | Fundo intermediário: ilhas e pedaços de outros mundos |
| UM52 | Fundo do Jardim de Faróis |
| UM53 | Fundo do Instante: a Câmara do Hélix congelada |
| UM54 | Fundo do Coração de Umbra (ponto zero) |
| UM55 | Terreno completo de Umbra |
| UM56 | Decoração média e pequena |
| UM57 | Moldura: o que desce do alto e o que sobe de baixo |
| UM58 | Primeiro plano |
| UM59 | Efeitos de ambiente |
| UM60 | Pontes de Sombra (células) |
| UM61 | Destroços do Instante (plataformas) |
| UM62 | Farol: torre e feixe |
| UM63 | Membrana e Rasgo (animados) |
| UM70 | Objetos de Umbra animados (perigos) |
| UM71 | Objetos de Umbra animados (interação e coletáveis) |
| UM72 | Fragmento 4 e a esfera de silêncio |
| UM90 | Glifo de Umbra no Arco e ícone de Exposição |

---

## UM10: Espectro: folhas de movimento

````markdown
**[UM10] Espectro: folhas de movimento**

Você é o diretor de arte do Warp Fracture. Siga a DA-01 (`colaboracao/entregas/00_padrao_visual/PADRAO_VISUAL_OFICIAL.md`), a régua **DA-02** (`DA-02_CONSISTENCIA.md`), a receita de cena **DA-03** (`DA-03_RECEITA_DE_CENA.md`) e a assinatura de estilo **DA-04** (`DA-04_ASSINATURA_DE_ESTILO.md`), todas na mesma pasta. Elas prevalecem sobre este pedido. Esta é uma peça de **produção**: vai direto para o jogo, então o desenho, as cores e o acabamento são os da ficha aprovada indicada abaixo, com bordas suaves e pintadas como a ficha oficial do Daymon (nada de polígono serrilhado nem pixel art). Use as **âncoras, cotas e hex medidos no ENTREGA.md da ficha aprovada**; se este pedido e a ficha divergirem num número, vale a ficha e você avisa no ENTREGA.md.

**Umbra (Fase 4, último universo):** o avesso do tecido da realidade, o espaço entre os universos por onde as fraturas passam. Não há sol: só um vazio violeta-escuro com ilhas de rocha negra flutuando e **pedaços de outros mundos** que caíram pelas fraturas (um cogumelo de Verdâmia, uma esteira do Deserto, uma estação de Nivária, um corredor do Hélix). **A luz ali é estrangeira e queima**: lâmpadas e faróis são o perigo, a sombra é o abrigo. A poeira do ambiente **sobe** em vez de cair. Zonas: **Margem do Vazio**, **Jardim de Faróis**, **O Instante** (a explosão do Hélix congelada no ar: destroços suspensos em volta do ponto zero) e **Coração de Umbra** (o ponto zero, onde está o 4º fragmento). Tom: estranhamento e medo controlado; no Instante, culpa. Roteiro: `docs/fases/umbra_final/roteiro_fase4_e_final.md` (branch `dev/fase-final`).

Régua DA-02 (resumo):
- **Escala (R1):** D = 400 px = altura do Daymon; no jogo o Daymon tem ~91 px (fator 0,2275), sempre em escala uniforme. Inimigos terrestres 0,55–1,00 D; voadores com A ≥ 0,55 D ou L ≥ 0,70 D; chefes 2,5–3,5 D; interativos 0,5–1,5 D.
- **Contorno (R3, R9):** em personagens e inimigos, traço escuro em no máximo 50% do perímetro externo, cedendo à luz de recorte; objetos inertes podem fechar a borda com traço fino. Só as amostras frias `#101923`, `#1D2A3C`, `#253045`, `#302389`, `#372E4C`, nunca preto. Espessura mediana ≤ 4 px e P90 ≤ 6 px na escala D = 400.
- **Tons e saturação (R4, R5):** 2–3 tons por material dominante, 1 em detalhes; até 12 cores efetivas por figura; volume por planos chapados, sem textura espalhada nem degradê; S médio 0,20–0,55; S > 0,80 em até 10% da área sólida, só em energia e perigo.
- **Cena (R6):** fundo jogável com luma média ≤ 0,20; figura com ≥ 0,10 de diferença de luma em ⅔ do contorno. **Em Umbra a luz é o perigo:** os halos dourados das luzes só aparecem nas próprias fontes e nos feixes, nunca espalhados pelo cenário.
- **Foco dos inimigos (R7):** região focal de 4–10% da silhueta, ≥ 0,20 de luma acima do entorno, em **vermelho de perigo #E0303A**, indicando para onde o inimigo ataca.
- **Construção (R10) e montagem (R11):** planos grandes, detalhe só onde há função, luz de recorte numa direção só; a peça é aprovada como entra no jogo.

**Paleta aprovada na UM00** (01/12/2026; valores exatos em `colaboracao/entregas/UM00/ENTREGA.md`): vazio e névoa #07060F / #120E24 / #2A1B4D; rocha-vazio #1A1730 / #2C2650 / #4A3F7A; Ponte de Sombra #1C1538 (corpo) com trama #3B2B70; membrana #8B5CF6 em transparência; aço congelado do Hélix #3A4A5E / #5B6B80 com recorte parado #9FD8FF; Verdâmia à deriva #18353B / #2B565B / #508487; Nivária à deriva #202B45 / #394C67 / #637894. **Cores de função** (cada uma com um só significado): **borda de apoio #B98CFF**, uma linha fina em **toda** superfície onde se pousa, **inclusive no teto** (o Espectro anda invertido); **luz que causa dano #FFE9A8 com halo #FFD27A**, só nas fontes e nos feixes, nunca espalhada pelo cenário (o dourado é perigo e nada mais); perigo dos inimigos **#E0303A**; destino Umbra e fraturas **#9D6BFF**; marca do Traje Âncora **#39E6FF** (só Daymon e Espectro); rachadura do Eco na luta final **#C04BFF**.

- **ID:** UM10
- **Arquivo(s):** `UM10_idle.png`, `UM10_move.png`, `UM10_jump.png`, `UM10_fall.png`, `UM10_inversao.png`, `UM10_atravessar.png`, `UM10_hurt.png`, `UM10_death.png`
- **Finalidade no jogo:** o corpo do Espectro em Umbra (forma `espectro`). Os golpes estão na UM11 e a Exposição na UM12.
- **Ficha aprovada de referência:** UM01 aprovada (`colaboracao/entregas/UM01/`)
- **Escala:** D = 400 px; o Espectro com ~0,85 D (340 px) do capuz à ponta do manto, como na UM01; no jogo ~77 px (fator 0,2275, uniforme)
- **Orientação:** de perfil, olhando para a **direita** (o jogo espelha)
- **Âncora e pivô:** o ponto de apoio da UM01 (8 px abaixo da ponta do manto), **no mesmo lugar de cada célula**: x 256, y 480; na **inversão**, o quadro 3 é o meio do giro e o último quadro já está de cabeça para baixo com o apoio espelhado em y (o jogo vira o sprite; a folha mostra o giro de 0° a 180°)
- **Estados e quadros:** idle 8 (loop: o manto ondula, as três pontas balançam em fases diferentes) · move 8 (loop: inclinado para a frente, pontas para trás) · jump 3 · fall 4 (loop; os dois últimos com o manto aberto, **planando**) · inversão 6 · atravessar 5 (silhueta esticada e translúcida a 50%; o rastro é a UM14) · hurt 2 (clarão branco) · death 8 (o manto se desfaz de baixo para cima)
- **Dimensões e grade:** uma folha por animação, células de **512 × 512 px** numa fileira
- **Fundo:** transparente (PNG RGBA), sem sombra projetada e sem texto.
- **Antes de apresentar, confira:** cada quadro com a mesma escala e o mesmo ponto de apoio; nada cortado na borda da célula; a sequência lida em loop (quando for loop) sem salto; a mesma peça reduzida a ~91 px de Daymon continua legível sobre a faixa de cena de pior contraste da UM00.
- **Entrega:** apresente ao João Marcelo e **só suba depois da aprovação explícita dele**. Coloque os PNGs em `colaboracao/entregas/UM10/` com um `ENTREGA.md` (lista de quadros, âncoras medidas em pixels, cores por material, a tabela da DA-02 com meta e resultado, confirmação da aprovação, SHA-256 de cada PNG e o que não conseguiu cumprir). Atualize a linha UM10 do `colaboracao/STATUS.md` para `ENTREGUE` e faça o commit com prefixo `[arte]`.
````

---

## UM11: Espectro: Toque Drenante e Eclipse

````markdown
**[UM11] Espectro: Toque Drenante e Eclipse**

Você é o diretor de arte do Warp Fracture. Siga a DA-01 (`colaboracao/entregas/00_padrao_visual/PADRAO_VISUAL_OFICIAL.md`), a régua **DA-02** (`DA-02_CONSISTENCIA.md`), a receita de cena **DA-03** (`DA-03_RECEITA_DE_CENA.md`) e a assinatura de estilo **DA-04** (`DA-04_ASSINATURA_DE_ESTILO.md`), todas na mesma pasta. Elas prevalecem sobre este pedido. Esta é uma peça de **produção**: vai direto para o jogo, então o desenho, as cores e o acabamento são os da ficha aprovada indicada abaixo, com bordas suaves e pintadas como a ficha oficial do Daymon (nada de polígono serrilhado nem pixel art). Use as **âncoras, cotas e hex medidos no ENTREGA.md da ficha aprovada**; se este pedido e a ficha divergirem num número, vale a ficha e você avisa no ENTREGA.md.

**Umbra (Fase 4, último universo):** o avesso do tecido da realidade, o espaço entre os universos por onde as fraturas passam. Não há sol: só um vazio violeta-escuro com ilhas de rocha negra flutuando e **pedaços de outros mundos** que caíram pelas fraturas (um cogumelo de Verdâmia, uma esteira do Deserto, uma estação de Nivária, um corredor do Hélix). **A luz ali é estrangeira e queima**: lâmpadas e faróis são o perigo, a sombra é o abrigo. A poeira do ambiente **sobe** em vez de cair. Zonas: **Margem do Vazio**, **Jardim de Faróis**, **O Instante** (a explosão do Hélix congelada no ar: destroços suspensos em volta do ponto zero) e **Coração de Umbra** (o ponto zero, onde está o 4º fragmento). Tom: estranhamento e medo controlado; no Instante, culpa. Roteiro: `docs/fases/umbra_final/roteiro_fase4_e_final.md` (branch `dev/fase-final`).

Régua DA-02 (resumo):
- **Escala (R1):** D = 400 px = altura do Daymon; no jogo o Daymon tem ~91 px (fator 0,2275), sempre em escala uniforme. Inimigos terrestres 0,55–1,00 D; voadores com A ≥ 0,55 D ou L ≥ 0,70 D; chefes 2,5–3,5 D; interativos 0,5–1,5 D.
- **Contorno (R3, R9):** em personagens e inimigos, traço escuro em no máximo 50% do perímetro externo, cedendo à luz de recorte; objetos inertes podem fechar a borda com traço fino. Só as amostras frias `#101923`, `#1D2A3C`, `#253045`, `#302389`, `#372E4C`, nunca preto. Espessura mediana ≤ 4 px e P90 ≤ 6 px na escala D = 400.
- **Tons e saturação (R4, R5):** 2–3 tons por material dominante, 1 em detalhes; até 12 cores efetivas por figura; volume por planos chapados, sem textura espalhada nem degradê; S médio 0,20–0,55; S > 0,80 em até 10% da área sólida, só em energia e perigo.
- **Cena (R6):** fundo jogável com luma média ≤ 0,20; figura com ≥ 0,10 de diferença de luma em ⅔ do contorno. **Em Umbra a luz é o perigo:** os halos dourados das luzes só aparecem nas próprias fontes e nos feixes, nunca espalhados pelo cenário.
- **Foco dos inimigos (R7):** região focal de 4–10% da silhueta, ≥ 0,20 de luma acima do entorno, em **vermelho de perigo #E0303A**, indicando para onde o inimigo ataca.
- **Construção (R10) e montagem (R11):** planos grandes, detalhe só onde há função, luz de recorte numa direção só; a peça é aprovada como entra no jogo.

**Paleta aprovada na UM00** (01/12/2026; valores exatos em `colaboracao/entregas/UM00/ENTREGA.md`): vazio e névoa #07060F / #120E24 / #2A1B4D; rocha-vazio #1A1730 / #2C2650 / #4A3F7A; Ponte de Sombra #1C1538 (corpo) com trama #3B2B70; membrana #8B5CF6 em transparência; aço congelado do Hélix #3A4A5E / #5B6B80 com recorte parado #9FD8FF; Verdâmia à deriva #18353B / #2B565B / #508487; Nivária à deriva #202B45 / #394C67 / #637894. **Cores de função** (cada uma com um só significado): **borda de apoio #B98CFF**, uma linha fina em **toda** superfície onde se pousa, **inclusive no teto** (o Espectro anda invertido); **luz que causa dano #FFE9A8 com halo #FFD27A**, só nas fontes e nos feixes, nunca espalhada pelo cenário (o dourado é perigo e nada mais); perigo dos inimigos **#E0303A**; destino Umbra e fraturas **#9D6BFF**; marca do Traje Âncora **#39E6FF** (só Daymon e Espectro); rachadura do Eco na luta final **#C04BFF**.

- **ID:** UM11
- **Arquivo(s):** `UM11_toque.png`, `UM11_eclipse.png`
- **Finalidade no jogo:** o ataque (Toque Drenante, alcance 70 px de jogo, 0,25 s) e o Eclipse (tecla F: apaga as luzes num raio de 360 px por 4 s).
- **Ficha aprovada de referência:** UM01 aprovada (`colaboracao/entregas/UM01/`)
- **Escala:** D = 400 px; o Espectro com ~0,85 D (340 px) do capuz à ponta do manto, como na UM01; no jogo ~77 px (fator 0,2275, uniforme); a mão esticada alcança ~300 px à frente do apoio na escala D (70 px de jogo)
- **Orientação:** de perfil, olhando para a **direita** (o jogo espelha)
- **Âncora e pivô:** o ponto de apoio da UM01 (8 px abaixo da ponta do manto), **no mesmo lugar de cada célula**: x 256, y 480
- **Estados e quadros:** toque 6 (quadro 3 = acerto: a mão no ponto mais longe; quadros 4–6: fios finos voltam para a mão) · eclipse 8 (quadro 4 = o manto totalmente aberto, quando as luzes apagam)
- **Dimensões e grade:** células de **768 × 512 px** (a mão cabe), apoio em x 256, y 480
- **Fundo:** transparente (PNG RGBA), sem sombra projetada e sem texto.
- **Antes de apresentar, confira:** cada quadro com a mesma escala e o mesmo ponto de apoio; nada cortado na borda da célula; a sequência lida em loop (quando for loop) sem salto; a mesma peça reduzida a ~91 px de Daymon continua legível sobre a faixa de cena de pior contraste da UM00.
- **Entrega:** apresente ao João Marcelo e **só suba depois da aprovação explícita dele**. Coloque os PNGs em `colaboracao/entregas/UM11/` com um `ENTREGA.md` (lista de quadros, âncoras medidas em pixels, cores por material, a tabela da DA-02 com meta e resultado, confirmação da aprovação, SHA-256 de cada PNG e o que não conseguiu cumprir). Atualize a linha UM11 do `colaboracao/STATUS.md` para `ENTREGUE` e faça o commit com prefixo `[arte]`.
````

---

## UM12: Espectro: Exposição (sobreposição)

````markdown
**[UM12] Espectro: Exposição (sobreposição)**

Você é o diretor de arte do Warp Fracture. Siga a DA-01 (`colaboracao/entregas/00_padrao_visual/PADRAO_VISUAL_OFICIAL.md`), a régua **DA-02** (`DA-02_CONSISTENCIA.md`), a receita de cena **DA-03** (`DA-03_RECEITA_DE_CENA.md`) e a assinatura de estilo **DA-04** (`DA-04_ASSINATURA_DE_ESTILO.md`), todas na mesma pasta. Elas prevalecem sobre este pedido. Esta é uma peça de **produção**: vai direto para o jogo, então o desenho, as cores e o acabamento são os da ficha aprovada indicada abaixo, com bordas suaves e pintadas como a ficha oficial do Daymon (nada de polígono serrilhado nem pixel art). Use as **âncoras, cotas e hex medidos no ENTREGA.md da ficha aprovada**; se este pedido e a ficha divergirem num número, vale a ficha e você avisa no ENTREGA.md.

**Umbra (Fase 4, último universo):** o avesso do tecido da realidade, o espaço entre os universos por onde as fraturas passam. Não há sol: só um vazio violeta-escuro com ilhas de rocha negra flutuando e **pedaços de outros mundos** que caíram pelas fraturas (um cogumelo de Verdâmia, uma esteira do Deserto, uma estação de Nivária, um corredor do Hélix). **A luz ali é estrangeira e queima**: lâmpadas e faróis são o perigo, a sombra é o abrigo. A poeira do ambiente **sobe** em vez de cair. Zonas: **Margem do Vazio**, **Jardim de Faróis**, **O Instante** (a explosão do Hélix congelada no ar: destroços suspensos em volta do ponto zero) e **Coração de Umbra** (o ponto zero, onde está o 4º fragmento). Tom: estranhamento e medo controlado; no Instante, culpa. Roteiro: `docs/fases/umbra_final/roteiro_fase4_e_final.md` (branch `dev/fase-final`).

Régua DA-02 (resumo):
- **Escala (R1):** D = 400 px = altura do Daymon; no jogo o Daymon tem ~91 px (fator 0,2275), sempre em escala uniforme. Inimigos terrestres 0,55–1,00 D; voadores com A ≥ 0,55 D ou L ≥ 0,70 D; chefes 2,5–3,5 D; interativos 0,5–1,5 D.
- **Contorno (R3, R9):** em personagens e inimigos, traço escuro em no máximo 50% do perímetro externo, cedendo à luz de recorte; objetos inertes podem fechar a borda com traço fino. Só as amostras frias `#101923`, `#1D2A3C`, `#253045`, `#302389`, `#372E4C`, nunca preto. Espessura mediana ≤ 4 px e P90 ≤ 6 px na escala D = 400.
- **Tons e saturação (R4, R5):** 2–3 tons por material dominante, 1 em detalhes; até 12 cores efetivas por figura; volume por planos chapados, sem textura espalhada nem degradê; S médio 0,20–0,55; S > 0,80 em até 10% da área sólida, só em energia e perigo.
- **Cena (R6):** fundo jogável com luma média ≤ 0,20; figura com ≥ 0,10 de diferença de luma em ⅔ do contorno. **Em Umbra a luz é o perigo:** os halos dourados das luzes só aparecem nas próprias fontes e nos feixes, nunca espalhados pelo cenário.
- **Foco dos inimigos (R7):** região focal de 4–10% da silhueta, ≥ 0,20 de luma acima do entorno, em **vermelho de perigo #E0303A**, indicando para onde o inimigo ataca.
- **Construção (R10) e montagem (R11):** planos grandes, detalhe só onde há função, luz de recorte numa direção só; a peça é aprovada como entra no jogo.

**Paleta aprovada na UM00** (01/12/2026; valores exatos em `colaboracao/entregas/UM00/ENTREGA.md`): vazio e névoa #07060F / #120E24 / #2A1B4D; rocha-vazio #1A1730 / #2C2650 / #4A3F7A; Ponte de Sombra #1C1538 (corpo) com trama #3B2B70; membrana #8B5CF6 em transparência; aço congelado do Hélix #3A4A5E / #5B6B80 com recorte parado #9FD8FF; Verdâmia à deriva #18353B / #2B565B / #508487; Nivária à deriva #202B45 / #394C67 / #637894. **Cores de função** (cada uma com um só significado): **borda de apoio #B98CFF**, uma linha fina em **toda** superfície onde se pousa, **inclusive no teto** (o Espectro anda invertido); **luz que causa dano #FFE9A8 com halo #FFD27A**, só nas fontes e nos feixes, nunca espalhada pelo cenário (o dourado é perigo e nada mais); perigo dos inimigos **#E0303A**; destino Umbra e fraturas **#9D6BFF**; marca do Traje Âncora **#39E6FF** (só Daymon e Espectro); rachadura do Eco na luta final **#C04BFF**.

- **ID:** UM12
- **Arquivo(s):** `UM12_exposicao.png`
- **Finalidade no jogo:** desenhada **por cima** de qualquer animação do Espectro enquanto ele está na luz; três estágios (1/3, 2/3, cheio).
- **Ficha aprovada de referência:** UM01 aprovada (`colaboracao/entregas/UM01/`)
- **Escala:** D = 400 px; o Espectro com ~0,85 D (340 px) do capuz à ponta do manto, como na UM01; no jogo ~77 px (fator 0,2275, uniforme)
- **Orientação:** de perfil, olhando para a **direita** (o jogo espelha)
- **Âncora e pivô:** o ponto de apoio da UM01 (8 px abaixo da ponta do manto), **no mesmo lugar de cada célula**: x 256, y 480
- **Estados e quadros:** estágio 1: fumaça branca fina saindo das bordas, 4 (loop) · estágio 2: borda do manto branca e mais fumaça, 4 (loop) · estágio 3: clarão branco do dano, 4
- **Dimensões e grade:** 3 fileiras × 4 células de **512 × 512 px**; a fumaça respeita a silhueta parada (idle quadro 1) e não cobre os olhos
- **Fundo:** transparente (PNG RGBA), sem sombra projetada e sem texto.
- **Antes de apresentar, confira:** a sobreposição funciona sobre move, fall e inversão sem parecer descolada; cada quadro com a mesma escala e o mesmo ponto de apoio; nada cortado na borda da célula; a sequência lida em loop (quando for loop) sem salto; a mesma peça reduzida a ~91 px de Daymon continua legível sobre a faixa de cena de pior contraste da UM00.
- **Entrega:** apresente ao João Marcelo e **só suba depois da aprovação explícita dele**. Coloque os PNGs em `colaboracao/entregas/UM12/` com um `ENTREGA.md` (lista de quadros, âncoras medidas em pixels, cores por material, a tabela da DA-02 com meta e resultado, confirmação da aprovação, SHA-256 de cada PNG e o que não conseguiu cumprir). Atualize a linha UM12 do `colaboracao/STATUS.md` para `ENTREGUE` e faça o commit com prefixo `[arte]`.
````

---

## UM13: Transformação Daymon ↔ Espectro

````markdown
**[UM13] Transformação Daymon ↔ Espectro**

Você é o diretor de arte do Warp Fracture. Siga a DA-01 (`colaboracao/entregas/00_padrao_visual/PADRAO_VISUAL_OFICIAL.md`), a régua **DA-02** (`DA-02_CONSISTENCIA.md`), a receita de cena **DA-03** (`DA-03_RECEITA_DE_CENA.md`) e a assinatura de estilo **DA-04** (`DA-04_ASSINATURA_DE_ESTILO.md`), todas na mesma pasta. Elas prevalecem sobre este pedido. Esta é uma peça de **produção**: vai direto para o jogo, então o desenho, as cores e o acabamento são os da ficha aprovada indicada abaixo, com bordas suaves e pintadas como a ficha oficial do Daymon (nada de polígono serrilhado nem pixel art). Use as **âncoras, cotas e hex medidos no ENTREGA.md da ficha aprovada**; se este pedido e a ficha divergirem num número, vale a ficha e você avisa no ENTREGA.md.

**Umbra (Fase 4, último universo):** o avesso do tecido da realidade, o espaço entre os universos por onde as fraturas passam. Não há sol: só um vazio violeta-escuro com ilhas de rocha negra flutuando e **pedaços de outros mundos** que caíram pelas fraturas (um cogumelo de Verdâmia, uma esteira do Deserto, uma estação de Nivária, um corredor do Hélix). **A luz ali é estrangeira e queima**: lâmpadas e faróis são o perigo, a sombra é o abrigo. A poeira do ambiente **sobe** em vez de cair. Zonas: **Margem do Vazio**, **Jardim de Faróis**, **O Instante** (a explosão do Hélix congelada no ar: destroços suspensos em volta do ponto zero) e **Coração de Umbra** (o ponto zero, onde está o 4º fragmento). Tom: estranhamento e medo controlado; no Instante, culpa. Roteiro: `docs/fases/umbra_final/roteiro_fase4_e_final.md` (branch `dev/fase-final`).

Régua DA-02 (resumo):
- **Escala (R1):** D = 400 px = altura do Daymon; no jogo o Daymon tem ~91 px (fator 0,2275), sempre em escala uniforme. Inimigos terrestres 0,55–1,00 D; voadores com A ≥ 0,55 D ou L ≥ 0,70 D; chefes 2,5–3,5 D; interativos 0,5–1,5 D.
- **Contorno (R3, R9):** em personagens e inimigos, traço escuro em no máximo 50% do perímetro externo, cedendo à luz de recorte; objetos inertes podem fechar a borda com traço fino. Só as amostras frias `#101923`, `#1D2A3C`, `#253045`, `#302389`, `#372E4C`, nunca preto. Espessura mediana ≤ 4 px e P90 ≤ 6 px na escala D = 400.
- **Tons e saturação (R4, R5):** 2–3 tons por material dominante, 1 em detalhes; até 12 cores efetivas por figura; volume por planos chapados, sem textura espalhada nem degradê; S médio 0,20–0,55; S > 0,80 em até 10% da área sólida, só em energia e perigo.
- **Cena (R6):** fundo jogável com luma média ≤ 0,20; figura com ≥ 0,10 de diferença de luma em ⅔ do contorno. **Em Umbra a luz é o perigo:** os halos dourados das luzes só aparecem nas próprias fontes e nos feixes, nunca espalhados pelo cenário.
- **Foco dos inimigos (R7):** região focal de 4–10% da silhueta, ≥ 0,20 de luma acima do entorno, em **vermelho de perigo #E0303A**, indicando para onde o inimigo ataca.
- **Construção (R10) e montagem (R11):** planos grandes, detalhe só onde há função, luz de recorte numa direção só; a peça é aprovada como entra no jogo.

**Paleta aprovada na UM00** (01/12/2026; valores exatos em `colaboracao/entregas/UM00/ENTREGA.md`): vazio e névoa #07060F / #120E24 / #2A1B4D; rocha-vazio #1A1730 / #2C2650 / #4A3F7A; Ponte de Sombra #1C1538 (corpo) com trama #3B2B70; membrana #8B5CF6 em transparência; aço congelado do Hélix #3A4A5E / #5B6B80 com recorte parado #9FD8FF; Verdâmia à deriva #18353B / #2B565B / #508487; Nivária à deriva #202B45 / #394C67 / #637894. **Cores de função** (cada uma com um só significado): **borda de apoio #B98CFF**, uma linha fina em **toda** superfície onde se pousa, **inclusive no teto** (o Espectro anda invertido); **luz que causa dano #FFE9A8 com halo #FFD27A**, só nas fontes e nos feixes, nunca espalhada pelo cenário (o dourado é perigo e nada mais); perigo dos inimigos **#E0303A**; destino Umbra e fraturas **#9D6BFF**; marca do Traje Âncora **#39E6FF** (só Daymon e Espectro); rachadura do Eco na luta final **#C04BFF**.

- **ID:** UM13
- **Arquivo(s):** `UM13_transformar.png`
- **Finalidade no jogo:** cena C2 (chegada em Umbra) e a saída (o mesmo, tocado ao contrário).
- **Ficha aprovada de referência:** UM01 aprovada (`colaboracao/entregas/UM01/`)
- **Escala:** D = 400 px; começa no Daymon humano (400 px, ficha oficial) e termina no Espectro (UM01)
- **Orientação:** de perfil, olhando para a **direita** (o jogo espelha)
- **Âncora e pivô:** o apoio dos pés do Daymon e o apoio do Espectro no mesmo ponto (x 256, y 480)
- **Estados e quadros:** 10: Daymon caindo devagar (1–2) · faixas ciano acendem (3) · o corpo vira fumaça índigo de baixo para cima (4–7) · a fumaça se fecha no manto (8–9) · os olhos abrem (10)
- **Dimensões e grade:** uma fileira de 10 células de **512 × 512 px**
- **Fundo:** transparente (PNG RGBA), sem sombra projetada e sem texto.
- **Antes de apresentar, confira:** cada quadro com a mesma escala e o mesmo ponto de apoio; nada cortado na borda da célula; a sequência lida em loop (quando for loop) sem salto; a mesma peça reduzida a ~91 px de Daymon continua legível sobre a faixa de cena de pior contraste da UM00.
- **Entrega:** apresente ao João Marcelo e **só suba depois da aprovação explícita dele**. Coloque os PNGs em `colaboracao/entregas/UM13/` com um `ENTREGA.md` (lista de quadros, âncoras medidas em pixels, cores por material, a tabela da DA-02 com meta e resultado, confirmação da aprovação, SHA-256 de cada PNG e o que não conseguiu cumprir). Atualize a linha UM13 do `colaboracao/STATUS.md` para `ENTREGUE` e faça o commit com prefixo `[arte]`.
````

---

## UM14: Efeitos do Espectro

````markdown
**[UM14] Efeitos do Espectro**

Você é o diretor de arte do Warp Fracture. Siga a DA-01 (`colaboracao/entregas/00_padrao_visual/PADRAO_VISUAL_OFICIAL.md`), a régua **DA-02** (`DA-02_CONSISTENCIA.md`), a receita de cena **DA-03** (`DA-03_RECEITA_DE_CENA.md`) e a assinatura de estilo **DA-04** (`DA-04_ASSINATURA_DE_ESTILO.md`), todas na mesma pasta. Elas prevalecem sobre este pedido. Esta é uma peça de **produção**: vai direto para o jogo, então o desenho, as cores e o acabamento são os da ficha aprovada indicada abaixo, com bordas suaves e pintadas como a ficha oficial do Daymon (nada de polígono serrilhado nem pixel art). Use as **âncoras, cotas e hex medidos no ENTREGA.md da ficha aprovada**; se este pedido e a ficha divergirem num número, vale a ficha e você avisa no ENTREGA.md.

**Umbra (Fase 4, último universo):** o avesso do tecido da realidade, o espaço entre os universos por onde as fraturas passam. Não há sol: só um vazio violeta-escuro com ilhas de rocha negra flutuando e **pedaços de outros mundos** que caíram pelas fraturas (um cogumelo de Verdâmia, uma esteira do Deserto, uma estação de Nivária, um corredor do Hélix). **A luz ali é estrangeira e queima**: lâmpadas e faróis são o perigo, a sombra é o abrigo. A poeira do ambiente **sobe** em vez de cair. Zonas: **Margem do Vazio**, **Jardim de Faróis**, **O Instante** (a explosão do Hélix congelada no ar: destroços suspensos em volta do ponto zero) e **Coração de Umbra** (o ponto zero, onde está o 4º fragmento). Tom: estranhamento e medo controlado; no Instante, culpa. Roteiro: `docs/fases/umbra_final/roteiro_fase4_e_final.md` (branch `dev/fase-final`).

Régua DA-02 (resumo):
- **Escala (R1):** D = 400 px = altura do Daymon; no jogo o Daymon tem ~91 px (fator 0,2275), sempre em escala uniforme. Inimigos terrestres 0,55–1,00 D; voadores com A ≥ 0,55 D ou L ≥ 0,70 D; chefes 2,5–3,5 D; interativos 0,5–1,5 D.
- **Contorno (R3, R9):** em personagens e inimigos, traço escuro em no máximo 50% do perímetro externo, cedendo à luz de recorte; objetos inertes podem fechar a borda com traço fino. Só as amostras frias `#101923`, `#1D2A3C`, `#253045`, `#302389`, `#372E4C`, nunca preto. Espessura mediana ≤ 4 px e P90 ≤ 6 px na escala D = 400.
- **Tons e saturação (R4, R5):** 2–3 tons por material dominante, 1 em detalhes; até 12 cores efetivas por figura; volume por planos chapados, sem textura espalhada nem degradê; S médio 0,20–0,55; S > 0,80 em até 10% da área sólida, só em energia e perigo.
- **Cena (R6):** fundo jogável com luma média ≤ 0,20; figura com ≥ 0,10 de diferença de luma em ⅔ do contorno. **Em Umbra a luz é o perigo:** os halos dourados das luzes só aparecem nas próprias fontes e nos feixes, nunca espalhados pelo cenário.
- **Foco dos inimigos (R7):** região focal de 4–10% da silhueta, ≥ 0,20 de luma acima do entorno, em **vermelho de perigo #E0303A**, indicando para onde o inimigo ataca.
- **Construção (R10) e montagem (R11):** planos grandes, detalhe só onde há função, luz de recorte numa direção só; a peça é aprovada como entra no jogo.

**Paleta aprovada na UM00** (01/12/2026; valores exatos em `colaboracao/entregas/UM00/ENTREGA.md`): vazio e névoa #07060F / #120E24 / #2A1B4D; rocha-vazio #1A1730 / #2C2650 / #4A3F7A; Ponte de Sombra #1C1538 (corpo) com trama #3B2B70; membrana #8B5CF6 em transparência; aço congelado do Hélix #3A4A5E / #5B6B80 com recorte parado #9FD8FF; Verdâmia à deriva #18353B / #2B565B / #508487; Nivária à deriva #202B45 / #394C67 / #637894. **Cores de função** (cada uma com um só significado): **borda de apoio #B98CFF**, uma linha fina em **toda** superfície onde se pousa, **inclusive no teto** (o Espectro anda invertido); **luz que causa dano #FFE9A8 com halo #FFD27A**, só nas fontes e nos feixes, nunca espalhada pelo cenário (o dourado é perigo e nada mais); perigo dos inimigos **#E0303A**; destino Umbra e fraturas **#9D6BFF**; marca do Traje Âncora **#39E6FF** (só Daymon e Espectro); rachadura do Eco na luta final **#C04BFF**.

- **ID:** UM14
- **Arquivo(s):** `UM14_inversao.png`, `UM14_rastro.png`, `UM14_fios.png`, `UM14_onda_eclipse.png`
- **Finalidade no jogo:** efeitos das ações do Espectro: anel de poeira na inversão (no chão e no teto), rastro do Atravessar, fios do Toque Drenante, onda escura do Eclipse (raio 360 px de jogo).
- **Ficha aprovada de referência:** UM01 aprovada (`colaboracao/entregas/UM01/`)
- **Escala:** inversão: anel achatado de ~1,0 D de largura; rastro: 3 cópias do Espectro; fios: até 300 px; onda: entregue a 1/2 da escala D (o jogo amplia de modo uniforme), diâmetro 1.580 px nessa escala
- **Orientação:** lateral; a onda é circular
- **Âncora e pivô:** inversão: centro da base; rastro: o apoio do Espectro; fios: a ponta da mão; onda: o centro
- **Estados e quadros:** inversão 6 · rastro 5 · fios 4 · onda 8 (abre e some)
- **Dimensões e grade:** inversão 6 × 512 × 256; rastro 5 × 768 × 512; fios 4 × 512 × 256; onda 8 × 1.600 × 1.600 (duas fileiras de 4)
- **Fundo:** transparente (PNG RGBA), sem sombra projetada e sem texto.
- **Antes de apresentar, confira:** cada quadro com a mesma escala e o mesmo ponto de apoio; nada cortado na borda da célula; a sequência lida em loop (quando for loop) sem salto; a mesma peça reduzida a ~91 px de Daymon continua legível sobre a faixa de cena de pior contraste da UM00.
- **Entrega:** apresente ao João Marcelo e **só suba depois da aprovação explícita dele**. Coloque os PNGs em `colaboracao/entregas/UM14/` com um `ENTREGA.md` (lista de quadros, âncoras medidas em pixels, cores por material, a tabela da DA-02 com meta e resultado, confirmação da aprovação, SHA-256 de cada PNG e o que não conseguiu cumprir). Atualize a linha UM14 do `colaboracao/STATUS.md` para `ENTREGUE` e faça o commit com prefixo `[arte]`.
````

---

## UM30: Sombra Imitadora: folha de animação

````markdown
**[UM30] Sombra Imitadora: folha de animação**

Você é o diretor de arte do Warp Fracture. Siga a DA-01 (`colaboracao/entregas/00_padrao_visual/PADRAO_VISUAL_OFICIAL.md`), a régua **DA-02** (`DA-02_CONSISTENCIA.md`), a receita de cena **DA-03** (`DA-03_RECEITA_DE_CENA.md`) e a assinatura de estilo **DA-04** (`DA-04_ASSINATURA_DE_ESTILO.md`), todas na mesma pasta. Elas prevalecem sobre este pedido. Esta é uma peça de **produção**: vai direto para o jogo, então o desenho, as cores e o acabamento são os da ficha aprovada indicada abaixo, com bordas suaves e pintadas como a ficha oficial do Daymon (nada de polígono serrilhado nem pixel art). Use as **âncoras, cotas e hex medidos no ENTREGA.md da ficha aprovada**; se este pedido e a ficha divergirem num número, vale a ficha e você avisa no ENTREGA.md.

**Umbra (Fase 4, último universo):** o avesso do tecido da realidade, o espaço entre os universos por onde as fraturas passam. Não há sol: só um vazio violeta-escuro com ilhas de rocha negra flutuando e **pedaços de outros mundos** que caíram pelas fraturas (um cogumelo de Verdâmia, uma esteira do Deserto, uma estação de Nivária, um corredor do Hélix). **A luz ali é estrangeira e queima**: lâmpadas e faróis são o perigo, a sombra é o abrigo. A poeira do ambiente **sobe** em vez de cair. Zonas: **Margem do Vazio**, **Jardim de Faróis**, **O Instante** (a explosão do Hélix congelada no ar: destroços suspensos em volta do ponto zero) e **Coração de Umbra** (o ponto zero, onde está o 4º fragmento). Tom: estranhamento e medo controlado; no Instante, culpa. Roteiro: `docs/fases/umbra_final/roteiro_fase4_e_final.md` (branch `dev/fase-final`).

Régua DA-02 (resumo):
- **Escala (R1):** D = 400 px = altura do Daymon; no jogo o Daymon tem ~91 px (fator 0,2275), sempre em escala uniforme. Inimigos terrestres 0,55–1,00 D; voadores com A ≥ 0,55 D ou L ≥ 0,70 D; chefes 2,5–3,5 D; interativos 0,5–1,5 D.
- **Contorno (R3, R9):** em personagens e inimigos, traço escuro em no máximo 50% do perímetro externo, cedendo à luz de recorte; objetos inertes podem fechar a borda com traço fino. Só as amostras frias `#101923`, `#1D2A3C`, `#253045`, `#302389`, `#372E4C`, nunca preto. Espessura mediana ≤ 4 px e P90 ≤ 6 px na escala D = 400.
- **Tons e saturação (R4, R5):** 2–3 tons por material dominante, 1 em detalhes; até 12 cores efetivas por figura; volume por planos chapados, sem textura espalhada nem degradê; S médio 0,20–0,55; S > 0,80 em até 10% da área sólida, só em energia e perigo.
- **Cena (R6):** fundo jogável com luma média ≤ 0,20; figura com ≥ 0,10 de diferença de luma em ⅔ do contorno. **Em Umbra a luz é o perigo:** os halos dourados das luzes só aparecem nas próprias fontes e nos feixes, nunca espalhados pelo cenário.
- **Foco dos inimigos (R7):** região focal de 4–10% da silhueta, ≥ 0,20 de luma acima do entorno, em **vermelho de perigo #E0303A**, indicando para onde o inimigo ataca.
- **Construção (R10) e montagem (R11):** planos grandes, detalhe só onde há função, luz de recorte numa direção só; a peça é aprovada como entra no jogo.

**Paleta aprovada na UM00** (01/12/2026; valores exatos em `colaboracao/entregas/UM00/ENTREGA.md`): vazio e névoa #07060F / #120E24 / #2A1B4D; rocha-vazio #1A1730 / #2C2650 / #4A3F7A; Ponte de Sombra #1C1538 (corpo) com trama #3B2B70; membrana #8B5CF6 em transparência; aço congelado do Hélix #3A4A5E / #5B6B80 com recorte parado #9FD8FF; Verdâmia à deriva #18353B / #2B565B / #508487; Nivária à deriva #202B45 / #394C67 / #637894. **Cores de função** (cada uma com um só significado): **borda de apoio #B98CFF**, uma linha fina em **toda** superfície onde se pousa, **inclusive no teto** (o Espectro anda invertido); **luz que causa dano #FFE9A8 com halo #FFD27A**, só nas fontes e nos feixes, nunca espalhada pelo cenário (o dourado é perigo e nada mais); perigo dos inimigos **#E0303A**; destino Umbra e fraturas **#9D6BFF**; marca do Traje Âncora **#39E6FF** (só Daymon e Espectro); rachadura do Eco na luta final **#C04BFF**.

- **ID:** UM30
- **Arquivo(s):** `UM30_sombra.png`
- **Finalidade no jogo:** repete o percurso do jogador com 1 s de atraso (inclusive inversões); encostar dá 1 de dano; na luz, se desfaz.
- **Ficha aprovada de referência:** UM02 aprovada (`colaboracao/entregas/UM02/`)
- **Escala:** 0,85 D, a mesma silhueta do Espectro (UM02)
- **Orientação:** de perfil, olhando para a **direita** (o jogo espelha)
- **Âncora e pivô:** o apoio do Espectro (x 256, y 480)
- **Estados e quadros:** surgir do chão 6 · idle 6 (loop) · mover 8 (loop) · inverter 6 · desfazer na luz 8
- **Dimensões e grade:** 5 fileiras (uma por animação) de células de **512 × 512 px**
- **Fundo:** transparente (PNG RGBA), sem sombra projetada e sem texto.
- **Antes de apresentar, confira:** cada quadro com a mesma escala e o mesmo ponto de apoio; nada cortado na borda da célula; a sequência lida em loop (quando for loop) sem salto; a mesma peça reduzida a ~91 px de Daymon continua legível sobre a faixa de cena de pior contraste da UM00.
- **Entrega:** apresente ao João Marcelo e **só suba depois da aprovação explícita dele**. Coloque os PNGs em `colaboracao/entregas/UM30/` com um `ENTREGA.md` (lista de quadros, âncoras medidas em pixels, cores por material, a tabela da DA-02 com meta e resultado, confirmação da aprovação, SHA-256 de cada PNG e o que não conseguiu cumprir). Atualize a linha UM30 do `colaboracao/STATUS.md` para `ENTREGUE` e faça o commit com prefixo `[arte]`.
````

---

## UM31: Olho Farol: folha de animação e cone de luz

````markdown
**[UM31] Olho Farol: folha de animação e cone de luz**

Você é o diretor de arte do Warp Fracture. Siga a DA-01 (`colaboracao/entregas/00_padrao_visual/PADRAO_VISUAL_OFICIAL.md`), a régua **DA-02** (`DA-02_CONSISTENCIA.md`), a receita de cena **DA-03** (`DA-03_RECEITA_DE_CENA.md`) e a assinatura de estilo **DA-04** (`DA-04_ASSINATURA_DE_ESTILO.md`), todas na mesma pasta. Elas prevalecem sobre este pedido. Esta é uma peça de **produção**: vai direto para o jogo, então o desenho, as cores e o acabamento são os da ficha aprovada indicada abaixo, com bordas suaves e pintadas como a ficha oficial do Daymon (nada de polígono serrilhado nem pixel art). Use as **âncoras, cotas e hex medidos no ENTREGA.md da ficha aprovada**; se este pedido e a ficha divergirem num número, vale a ficha e você avisa no ENTREGA.md.

**Umbra (Fase 4, último universo):** o avesso do tecido da realidade, o espaço entre os universos por onde as fraturas passam. Não há sol: só um vazio violeta-escuro com ilhas de rocha negra flutuando e **pedaços de outros mundos** que caíram pelas fraturas (um cogumelo de Verdâmia, uma esteira do Deserto, uma estação de Nivária, um corredor do Hélix). **A luz ali é estrangeira e queima**: lâmpadas e faróis são o perigo, a sombra é o abrigo. A poeira do ambiente **sobe** em vez de cair. Zonas: **Margem do Vazio**, **Jardim de Faróis**, **O Instante** (a explosão do Hélix congelada no ar: destroços suspensos em volta do ponto zero) e **Coração de Umbra** (o ponto zero, onde está o 4º fragmento). Tom: estranhamento e medo controlado; no Instante, culpa. Roteiro: `docs/fases/umbra_final/roteiro_fase4_e_final.md` (branch `dev/fase-final`).

Régua DA-02 (resumo):
- **Escala (R1):** D = 400 px = altura do Daymon; no jogo o Daymon tem ~91 px (fator 0,2275), sempre em escala uniforme. Inimigos terrestres 0,55–1,00 D; voadores com A ≥ 0,55 D ou L ≥ 0,70 D; chefes 2,5–3,5 D; interativos 0,5–1,5 D.
- **Contorno (R3, R9):** em personagens e inimigos, traço escuro em no máximo 50% do perímetro externo, cedendo à luz de recorte; objetos inertes podem fechar a borda com traço fino. Só as amostras frias `#101923`, `#1D2A3C`, `#253045`, `#302389`, `#372E4C`, nunca preto. Espessura mediana ≤ 4 px e P90 ≤ 6 px na escala D = 400.
- **Tons e saturação (R4, R5):** 2–3 tons por material dominante, 1 em detalhes; até 12 cores efetivas por figura; volume por planos chapados, sem textura espalhada nem degradê; S médio 0,20–0,55; S > 0,80 em até 10% da área sólida, só em energia e perigo.
- **Cena (R6):** fundo jogável com luma média ≤ 0,20; figura com ≥ 0,10 de diferença de luma em ⅔ do contorno. **Em Umbra a luz é o perigo:** os halos dourados das luzes só aparecem nas próprias fontes e nos feixes, nunca espalhados pelo cenário.
- **Foco dos inimigos (R7):** região focal de 4–10% da silhueta, ≥ 0,20 de luma acima do entorno, em **vermelho de perigo #E0303A**, indicando para onde o inimigo ataca.
- **Construção (R10) e montagem (R11):** planos grandes, detalhe só onde há função, luz de recorte numa direção só; a peça é aprovada como entra no jogo.

**Paleta aprovada na UM00** (01/12/2026; valores exatos em `colaboracao/entregas/UM00/ENTREGA.md`): vazio e névoa #07060F / #120E24 / #2A1B4D; rocha-vazio #1A1730 / #2C2650 / #4A3F7A; Ponte de Sombra #1C1538 (corpo) com trama #3B2B70; membrana #8B5CF6 em transparência; aço congelado do Hélix #3A4A5E / #5B6B80 com recorte parado #9FD8FF; Verdâmia à deriva #18353B / #2B565B / #508487; Nivária à deriva #202B45 / #394C67 / #637894. **Cores de função** (cada uma com um só significado): **borda de apoio #B98CFF**, uma linha fina em **toda** superfície onde se pousa, **inclusive no teto** (o Espectro anda invertido); **luz que causa dano #FFE9A8 com halo #FFD27A**, só nas fontes e nos feixes, nunca espalhada pelo cenário (o dourado é perigo e nada mais); perigo dos inimigos **#E0303A**; destino Umbra e fraturas **#9D6BFF**; marca do Traje Âncora **#39E6FF** (só Daymon e Espectro); rachadura do Eco na luta final **#C04BFF**.

- **ID:** UM31
- **Arquivo(s):** `UM31_olho.png`, `UM31_cone.png`
- **Finalidade no jogo:** voador que varre um cone de luz de 90° e 300 px de jogo (3 s de um lado ao outro); ao ver o Espectro, fixa o cone por 1,5 s. Drenado por trás ou pelo teto (2 toques); o Eclipse o fecha por 4 s.
- **Ficha aprovada de referência:** UM02 aprovada (`colaboracao/entregas/UM02/`)
- **Escala:** olho com L ≥ 0,70 D; o cone entregue a 1/2 da escala D (o jogo amplia de modo uniforme e gira pela pupila)
- **Orientação:** olho de perfil, a pupila para a **direita**; o cone apontando para a direita, com a origem na borda esquerda
- **Âncora e pivô:** olho: centro do corpo e **pupila** marcada; cone: a origem (ponta) no meio da borda esquerda
- **Estados e quadros:** flutuar 6 (loop) · alerta 3 · fixar 2 · fechar 4 · morte 6 · cone: 4 (loop, a poeira dourada anda) + 2 de fixar (mais forte)
- **Dimensões e grade:** olho: 5 fileiras de células de **512 × 512 px**; cone: 6 células de **1.400 × 1.400 px** (a ponta em x 0, y 700)
- **Fundo:** transparente (PNG RGBA), sem sombra projetada e sem texto.
- **Antes de apresentar, confira:** cada quadro com a mesma escala e o mesmo ponto de apoio; nada cortado na borda da célula; a sequência lida em loop (quando for loop) sem salto; a mesma peça reduzida a ~91 px de Daymon continua legível sobre a faixa de cena de pior contraste da UM00.
- **Entrega:** apresente ao João Marcelo e **só suba depois da aprovação explícita dele**. Coloque os PNGs em `colaboracao/entregas/UM31/` com um `ENTREGA.md` (lista de quadros, âncoras medidas em pixels, cores por material, a tabela da DA-02 com meta e resultado, confirmação da aprovação, SHA-256 de cada PNG e o que não conseguiu cumprir). Atualize a linha UM31 do `colaboracao/STATUS.md` para `ENTREGUE` e faça o commit com prefixo `[arte]`.
````

---

## UM32: Rasga-Vão: folha de animação e rasgo

````markdown
**[UM32] Rasga-Vão: folha de animação e rasgo**

Você é o diretor de arte do Warp Fracture. Siga a DA-01 (`colaboracao/entregas/00_padrao_visual/PADRAO_VISUAL_OFICIAL.md`), a régua **DA-02** (`DA-02_CONSISTENCIA.md`), a receita de cena **DA-03** (`DA-03_RECEITA_DE_CENA.md`) e a assinatura de estilo **DA-04** (`DA-04_ASSINATURA_DE_ESTILO.md`), todas na mesma pasta. Elas prevalecem sobre este pedido. Esta é uma peça de **produção**: vai direto para o jogo, então o desenho, as cores e o acabamento são os da ficha aprovada indicada abaixo, com bordas suaves e pintadas como a ficha oficial do Daymon (nada de polígono serrilhado nem pixel art). Use as **âncoras, cotas e hex medidos no ENTREGA.md da ficha aprovada**; se este pedido e a ficha divergirem num número, vale a ficha e você avisa no ENTREGA.md.

**Umbra (Fase 4, último universo):** o avesso do tecido da realidade, o espaço entre os universos por onde as fraturas passam. Não há sol: só um vazio violeta-escuro com ilhas de rocha negra flutuando e **pedaços de outros mundos** que caíram pelas fraturas (um cogumelo de Verdâmia, uma esteira do Deserto, uma estação de Nivária, um corredor do Hélix). **A luz ali é estrangeira e queima**: lâmpadas e faróis são o perigo, a sombra é o abrigo. A poeira do ambiente **sobe** em vez de cair. Zonas: **Margem do Vazio**, **Jardim de Faróis**, **O Instante** (a explosão do Hélix congelada no ar: destroços suspensos em volta do ponto zero) e **Coração de Umbra** (o ponto zero, onde está o 4º fragmento). Tom: estranhamento e medo controlado; no Instante, culpa. Roteiro: `docs/fases/umbra_final/roteiro_fase4_e_final.md` (branch `dev/fase-final`).

Régua DA-02 (resumo):
- **Escala (R1):** D = 400 px = altura do Daymon; no jogo o Daymon tem ~91 px (fator 0,2275), sempre em escala uniforme. Inimigos terrestres 0,55–1,00 D; voadores com A ≥ 0,55 D ou L ≥ 0,70 D; chefes 2,5–3,5 D; interativos 0,5–1,5 D.
- **Contorno (R3, R9):** em personagens e inimigos, traço escuro em no máximo 50% do perímetro externo, cedendo à luz de recorte; objetos inertes podem fechar a borda com traço fino. Só as amostras frias `#101923`, `#1D2A3C`, `#253045`, `#302389`, `#372E4C`, nunca preto. Espessura mediana ≤ 4 px e P90 ≤ 6 px na escala D = 400.
- **Tons e saturação (R4, R5):** 2–3 tons por material dominante, 1 em detalhes; até 12 cores efetivas por figura; volume por planos chapados, sem textura espalhada nem degradê; S médio 0,20–0,55; S > 0,80 em até 10% da área sólida, só em energia e perigo.
- **Cena (R6):** fundo jogável com luma média ≤ 0,20; figura com ≥ 0,10 de diferença de luma em ⅔ do contorno. **Em Umbra a luz é o perigo:** os halos dourados das luzes só aparecem nas próprias fontes e nos feixes, nunca espalhados pelo cenário.
- **Foco dos inimigos (R7):** região focal de 4–10% da silhueta, ≥ 0,20 de luma acima do entorno, em **vermelho de perigo #E0303A**, indicando para onde o inimigo ataca.
- **Construção (R10) e montagem (R11):** planos grandes, detalhe só onde há função, luz de recorte numa direção só; a peça é aprovada como entra no jogo.

**Paleta aprovada na UM00** (01/12/2026; valores exatos em `colaboracao/entregas/UM00/ENTREGA.md`): vazio e névoa #07060F / #120E24 / #2A1B4D; rocha-vazio #1A1730 / #2C2650 / #4A3F7A; Ponte de Sombra #1C1538 (corpo) com trama #3B2B70; membrana #8B5CF6 em transparência; aço congelado do Hélix #3A4A5E / #5B6B80 com recorte parado #9FD8FF; Verdâmia à deriva #18353B / #2B565B / #508487; Nivária à deriva #202B45 / #394C67 / #637894. **Cores de função** (cada uma com um só significado): **borda de apoio #B98CFF**, uma linha fina em **toda** superfície onde se pousa, **inclusive no teto** (o Espectro anda invertido); **luz que causa dano #FFE9A8 com halo #FFD27A**, só nas fontes e nos feixes, nunca espalhada pelo cenário (o dourado é perigo e nada mais); perigo dos inimigos **#E0303A**; destino Umbra e fraturas **#9D6BFF**; marca do Traje Âncora **#39E6FF** (só Daymon e Espectro); rachadura do Eco na luta final **#C04BFF**.

- **ID:** UM32
- **Arquivo(s):** `UM32_rasgavao.png`, `UM32_rasgo.png`
- **Finalidade no jogo:** mora num rasgo da parede; o rasgo brilha 0,6 s e ele dá um bote de 260 px de jogo; fica preso 1 s no fim; drenado em 3 toques.
- **Ficha aprovada de referência:** UM02 aprovada (`colaboracao/entregas/UM02/`)
- **Escala:** corpo de ~1,0 D de comprimento esticado; rasgo de ~0,6 D de altura
- **Orientação:** saindo do rasgo para a **direita**
- **Âncora e pivô:** rasga-vão: o ponto em que o corpo sai do rasgo (x 64, y 192 de cada célula); rasgo: o centro
- **Estados e quadros:** dentro do rasgo 4 (loop: só o olho) · aviso 4 · bote 4 (quadro 2 = boca no ponto mais longe) · preso 4 (loop) · recolher 4 · morte 6; rasgo: parado 4 (loop) · aviso 4
- **Dimensões e grade:** rasga-vão: 6 fileiras de células de **1.280 × 384 px**; rasgo: 2 fileiras de 4 células de **256 × 384 px**
- **Fundo:** transparente (PNG RGBA), sem sombra projetada e sem texto.
- **Antes de apresentar, confira:** cada quadro com a mesma escala e o mesmo ponto de apoio; nada cortado na borda da célula; a sequência lida em loop (quando for loop) sem salto; a mesma peça reduzida a ~91 px de Daymon continua legível sobre a faixa de cena de pior contraste da UM00.
- **Entrega:** apresente ao João Marcelo e **só suba depois da aprovação explícita dele**. Coloque os PNGs em `colaboracao/entregas/UM32/` com um `ENTREGA.md` (lista de quadros, âncoras medidas em pixels, cores por material, a tabela da DA-02 com meta e resultado, confirmação da aprovação, SHA-256 de cada PNG e o que não conseguiu cumprir). Atualize a linha UM32 do `colaboracao/STATUS.md` para `ENTREGUE` e faça o commit com prefixo `[arte]`.
````

---

## UM50: Fundo distante: o vazio de Umbra

````markdown
**[UM50] Fundo distante: o vazio de Umbra**

Você é o diretor de arte do Warp Fracture. Siga a DA-01 (`colaboracao/entregas/00_padrao_visual/PADRAO_VISUAL_OFICIAL.md`), a régua **DA-02** (`DA-02_CONSISTENCIA.md`), a receita de cena **DA-03** (`DA-03_RECEITA_DE_CENA.md`) e a assinatura de estilo **DA-04** (`DA-04_ASSINATURA_DE_ESTILO.md`), todas na mesma pasta. Elas prevalecem sobre este pedido. Esta é uma peça de **produção**: vai direto para o jogo, então o desenho, as cores e o acabamento são os da ficha aprovada indicada abaixo, com bordas suaves e pintadas como a ficha oficial do Daymon (nada de polígono serrilhado nem pixel art). Use as **âncoras, cotas e hex medidos no ENTREGA.md da ficha aprovada**; se este pedido e a ficha divergirem num número, vale a ficha e você avisa no ENTREGA.md.

**Umbra (Fase 4, último universo):** o avesso do tecido da realidade, o espaço entre os universos por onde as fraturas passam. Não há sol: só um vazio violeta-escuro com ilhas de rocha negra flutuando e **pedaços de outros mundos** que caíram pelas fraturas (um cogumelo de Verdâmia, uma esteira do Deserto, uma estação de Nivária, um corredor do Hélix). **A luz ali é estrangeira e queima**: lâmpadas e faróis são o perigo, a sombra é o abrigo. A poeira do ambiente **sobe** em vez de cair. Zonas: **Margem do Vazio**, **Jardim de Faróis**, **O Instante** (a explosão do Hélix congelada no ar: destroços suspensos em volta do ponto zero) e **Coração de Umbra** (o ponto zero, onde está o 4º fragmento). Tom: estranhamento e medo controlado; no Instante, culpa. Roteiro: `docs/fases/umbra_final/roteiro_fase4_e_final.md` (branch `dev/fase-final`).

Régua DA-02 (resumo):
- **Escala (R1):** D = 400 px = altura do Daymon; no jogo o Daymon tem ~91 px (fator 0,2275), sempre em escala uniforme. Inimigos terrestres 0,55–1,00 D; voadores com A ≥ 0,55 D ou L ≥ 0,70 D; chefes 2,5–3,5 D; interativos 0,5–1,5 D.
- **Contorno (R3, R9):** em personagens e inimigos, traço escuro em no máximo 50% do perímetro externo, cedendo à luz de recorte; objetos inertes podem fechar a borda com traço fino. Só as amostras frias `#101923`, `#1D2A3C`, `#253045`, `#302389`, `#372E4C`, nunca preto. Espessura mediana ≤ 4 px e P90 ≤ 6 px na escala D = 400.
- **Tons e saturação (R4, R5):** 2–3 tons por material dominante, 1 em detalhes; até 12 cores efetivas por figura; volume por planos chapados, sem textura espalhada nem degradê; S médio 0,20–0,55; S > 0,80 em até 10% da área sólida, só em energia e perigo.
- **Cena (R6):** fundo jogável com luma média ≤ 0,20; figura com ≥ 0,10 de diferença de luma em ⅔ do contorno. **Em Umbra a luz é o perigo:** os halos dourados das luzes só aparecem nas próprias fontes e nos feixes, nunca espalhados pelo cenário.
- **Foco dos inimigos (R7):** região focal de 4–10% da silhueta, ≥ 0,20 de luma acima do entorno, em **vermelho de perigo #E0303A**, indicando para onde o inimigo ataca.
- **Construção (R10) e montagem (R11):** planos grandes, detalhe só onde há função, luz de recorte numa direção só; a peça é aprovada como entra no jogo.

**Paleta aprovada na UM00** (01/12/2026; valores exatos em `colaboracao/entregas/UM00/ENTREGA.md`): vazio e névoa #07060F / #120E24 / #2A1B4D; rocha-vazio #1A1730 / #2C2650 / #4A3F7A; Ponte de Sombra #1C1538 (corpo) com trama #3B2B70; membrana #8B5CF6 em transparência; aço congelado do Hélix #3A4A5E / #5B6B80 com recorte parado #9FD8FF; Verdâmia à deriva #18353B / #2B565B / #508487; Nivária à deriva #202B45 / #394C67 / #637894. **Cores de função** (cada uma com um só significado): **borda de apoio #B98CFF**, uma linha fina em **toda** superfície onde se pousa, **inclusive no teto** (o Espectro anda invertido); **luz que causa dano #FFE9A8 com halo #FFD27A**, só nas fontes e nos feixes, nunca espalhada pelo cenário (o dourado é perigo e nada mais); perigo dos inimigos **#E0303A**; destino Umbra e fraturas **#9D6BFF**; marca do Traje Âncora **#39E6FF** (só Daymon e Espectro); rachadura do Eco na luta final **#C04BFF**.

- **ID:** UM50
- **Arquivo(s):** `UM50_vazio.png`
- **Finalidade no jogo:** camada 1 da DA-03 (a mais distante), repetível na horizontal, para as zonas Margem e Jardim.
- **Ficha aprovada de referência:** UM00 aprovada (`colaboracao/entregas/UM00/`)
- **Escala:** tela de jogo 1280 × 720; entregue a 2× (2.560 × 1.440), repetível na horizontal
- **Orientação:** lateral, como o jogo
- **Âncora e pivô:** bordas esquerda e direita que se encaixam
- **Estados e quadros:** 1 imagem estática (a nebulosa se move por código)
- **Dimensões e grade:** 2.560 × 1.440 px
- **Fundo:** opaco nas camadas de fundo; transparente nas peças de primeiro plano e de terreno.
- **Desenho:** vazio violeta-escuro com uma nebulosa lenta, **ilhas negras muito ao longe** e dois pedaços de outros mundos minúsculos (um cogumelo, uma torre de Nivária) — nada de estrelas (não há céu em Umbra). Luma média ≤ 0,12.
- **Antes de apresentar, confira:** monte a prancha de cena `UM50_cena.png` (1920 × 1080) com a peça montada no jogo ao lado de uma cena aprovada do Laboratório e de Verdâmia, com a silhueta do Espectro (ou do Daymon) a ~91 px; a luma média do fundo jogável ≤ 0,20; a figura se lê em ⅔ do contorno; parece o mesmo jogo.
- **Entrega:** apresente ao João Marcelo e **só suba depois da aprovação explícita dele**. Coloque os PNGs em `colaboracao/entregas/UM50/` com um `ENTREGA.md` (lista de quadros, âncoras medidas em pixels, cores por material, a tabela da DA-02 com meta e resultado, confirmação da aprovação, SHA-256 de cada PNG e o que não conseguiu cumprir). Atualize a linha UM50 do `colaboracao/STATUS.md` para `ENTREGUE` e faça o commit com prefixo `[arte]`.
````

---

## UM51: Fundo intermediário: ilhas e pedaços de outros mundos

````markdown
**[UM51] Fundo intermediário: ilhas e pedaços de outros mundos**

Você é o diretor de arte do Warp Fracture. Siga a DA-01 (`colaboracao/entregas/00_padrao_visual/PADRAO_VISUAL_OFICIAL.md`), a régua **DA-02** (`DA-02_CONSISTENCIA.md`), a receita de cena **DA-03** (`DA-03_RECEITA_DE_CENA.md`) e a assinatura de estilo **DA-04** (`DA-04_ASSINATURA_DE_ESTILO.md`), todas na mesma pasta. Elas prevalecem sobre este pedido. Esta é uma peça de **produção**: vai direto para o jogo, então o desenho, as cores e o acabamento são os da ficha aprovada indicada abaixo, com bordas suaves e pintadas como a ficha oficial do Daymon (nada de polígono serrilhado nem pixel art). Use as **âncoras, cotas e hex medidos no ENTREGA.md da ficha aprovada**; se este pedido e a ficha divergirem num número, vale a ficha e você avisa no ENTREGA.md.

**Umbra (Fase 4, último universo):** o avesso do tecido da realidade, o espaço entre os universos por onde as fraturas passam. Não há sol: só um vazio violeta-escuro com ilhas de rocha negra flutuando e **pedaços de outros mundos** que caíram pelas fraturas (um cogumelo de Verdâmia, uma esteira do Deserto, uma estação de Nivária, um corredor do Hélix). **A luz ali é estrangeira e queima**: lâmpadas e faróis são o perigo, a sombra é o abrigo. A poeira do ambiente **sobe** em vez de cair. Zonas: **Margem do Vazio**, **Jardim de Faróis**, **O Instante** (a explosão do Hélix congelada no ar: destroços suspensos em volta do ponto zero) e **Coração de Umbra** (o ponto zero, onde está o 4º fragmento). Tom: estranhamento e medo controlado; no Instante, culpa. Roteiro: `docs/fases/umbra_final/roteiro_fase4_e_final.md` (branch `dev/fase-final`).

Régua DA-02 (resumo):
- **Escala (R1):** D = 400 px = altura do Daymon; no jogo o Daymon tem ~91 px (fator 0,2275), sempre em escala uniforme. Inimigos terrestres 0,55–1,00 D; voadores com A ≥ 0,55 D ou L ≥ 0,70 D; chefes 2,5–3,5 D; interativos 0,5–1,5 D.
- **Contorno (R3, R9):** em personagens e inimigos, traço escuro em no máximo 50% do perímetro externo, cedendo à luz de recorte; objetos inertes podem fechar a borda com traço fino. Só as amostras frias `#101923`, `#1D2A3C`, `#253045`, `#302389`, `#372E4C`, nunca preto. Espessura mediana ≤ 4 px e P90 ≤ 6 px na escala D = 400.
- **Tons e saturação (R4, R5):** 2–3 tons por material dominante, 1 em detalhes; até 12 cores efetivas por figura; volume por planos chapados, sem textura espalhada nem degradê; S médio 0,20–0,55; S > 0,80 em até 10% da área sólida, só em energia e perigo.
- **Cena (R6):** fundo jogável com luma média ≤ 0,20; figura com ≥ 0,10 de diferença de luma em ⅔ do contorno. **Em Umbra a luz é o perigo:** os halos dourados das luzes só aparecem nas próprias fontes e nos feixes, nunca espalhados pelo cenário.
- **Foco dos inimigos (R7):** região focal de 4–10% da silhueta, ≥ 0,20 de luma acima do entorno, em **vermelho de perigo #E0303A**, indicando para onde o inimigo ataca.
- **Construção (R10) e montagem (R11):** planos grandes, detalhe só onde há função, luz de recorte numa direção só; a peça é aprovada como entra no jogo.

**Paleta aprovada na UM00** (01/12/2026; valores exatos em `colaboracao/entregas/UM00/ENTREGA.md`): vazio e névoa #07060F / #120E24 / #2A1B4D; rocha-vazio #1A1730 / #2C2650 / #4A3F7A; Ponte de Sombra #1C1538 (corpo) com trama #3B2B70; membrana #8B5CF6 em transparência; aço congelado do Hélix #3A4A5E / #5B6B80 com recorte parado #9FD8FF; Verdâmia à deriva #18353B / #2B565B / #508487; Nivária à deriva #202B45 / #394C67 / #637894. **Cores de função** (cada uma com um só significado): **borda de apoio #B98CFF**, uma linha fina em **toda** superfície onde se pousa, **inclusive no teto** (o Espectro anda invertido); **luz que causa dano #FFE9A8 com halo #FFD27A**, só nas fontes e nos feixes, nunca espalhada pelo cenário (o dourado é perigo e nada mais); perigo dos inimigos **#E0303A**; destino Umbra e fraturas **#9D6BFF**; marca do Traje Âncora **#39E6FF** (só Daymon e Espectro); rachadura do Eco na luta final **#C04BFF**.

- **ID:** UM51
- **Arquivo(s):** `UM51_ilhas.png`
- **Finalidade no jogo:** camada 2 da DA-03, com paralaxe, Margem e Jardim.
- **Ficha aprovada de referência:** UM00 aprovada (`colaboracao/entregas/UM00/`)
- **Escala:** 2.560 × 900 px a 2× da escala de jogo, repetível
- **Orientação:** lateral, como o jogo
- **Âncora e pivô:** bordas que se encaixam; linha do horizonte de paralaxe marcada
- **Estados e quadros:** 1
- **Dimensões e grade:** 2.560 × 900 px, transparente em cima
- **Fundo:** opaco nas camadas de fundo; transparente nas peças de primeiro plano e de terreno.
- **Desenho:** ilhas de rocha-vazio de vários tamanhos com a **borda violeta apagada** (não jogáveis), pedaços de Verdâmia, do Deserto, de Nivária e do Hélix presos nelas, e fios de fratura ligando algumas. Mais escuro que o plano do jogo.
- **Antes de apresentar, confira:** monte a prancha de cena `UM51_cena.png` (1920 × 1080) com a peça montada no jogo ao lado de uma cena aprovada do Laboratório e de Verdâmia, com a silhueta do Espectro (ou do Daymon) a ~91 px; a luma média do fundo jogável ≤ 0,20; a figura se lê em ⅔ do contorno; parece o mesmo jogo.
- **Entrega:** apresente ao João Marcelo e **só suba depois da aprovação explícita dele**. Coloque os PNGs em `colaboracao/entregas/UM51/` com um `ENTREGA.md` (lista de quadros, âncoras medidas em pixels, cores por material, a tabela da DA-02 com meta e resultado, confirmação da aprovação, SHA-256 de cada PNG e o que não conseguiu cumprir). Atualize a linha UM51 do `colaboracao/STATUS.md` para `ENTREGUE` e faça o commit com prefixo `[arte]`.
````

---

## UM52: Fundo do Jardim de Faróis

````markdown
**[UM52] Fundo do Jardim de Faróis**

Você é o diretor de arte do Warp Fracture. Siga a DA-01 (`colaboracao/entregas/00_padrao_visual/PADRAO_VISUAL_OFICIAL.md`), a régua **DA-02** (`DA-02_CONSISTENCIA.md`), a receita de cena **DA-03** (`DA-03_RECEITA_DE_CENA.md`) e a assinatura de estilo **DA-04** (`DA-04_ASSINATURA_DE_ESTILO.md`), todas na mesma pasta. Elas prevalecem sobre este pedido. Esta é uma peça de **produção**: vai direto para o jogo, então o desenho, as cores e o acabamento são os da ficha aprovada indicada abaixo, com bordas suaves e pintadas como a ficha oficial do Daymon (nada de polígono serrilhado nem pixel art). Use as **âncoras, cotas e hex medidos no ENTREGA.md da ficha aprovada**; se este pedido e a ficha divergirem num número, vale a ficha e você avisa no ENTREGA.md.

**Umbra (Fase 4, último universo):** o avesso do tecido da realidade, o espaço entre os universos por onde as fraturas passam. Não há sol: só um vazio violeta-escuro com ilhas de rocha negra flutuando e **pedaços de outros mundos** que caíram pelas fraturas (um cogumelo de Verdâmia, uma esteira do Deserto, uma estação de Nivária, um corredor do Hélix). **A luz ali é estrangeira e queima**: lâmpadas e faróis são o perigo, a sombra é o abrigo. A poeira do ambiente **sobe** em vez de cair. Zonas: **Margem do Vazio**, **Jardim de Faróis**, **O Instante** (a explosão do Hélix congelada no ar: destroços suspensos em volta do ponto zero) e **Coração de Umbra** (o ponto zero, onde está o 4º fragmento). Tom: estranhamento e medo controlado; no Instante, culpa. Roteiro: `docs/fases/umbra_final/roteiro_fase4_e_final.md` (branch `dev/fase-final`).

Régua DA-02 (resumo):
- **Escala (R1):** D = 400 px = altura do Daymon; no jogo o Daymon tem ~91 px (fator 0,2275), sempre em escala uniforme. Inimigos terrestres 0,55–1,00 D; voadores com A ≥ 0,55 D ou L ≥ 0,70 D; chefes 2,5–3,5 D; interativos 0,5–1,5 D.
- **Contorno (R3, R9):** em personagens e inimigos, traço escuro em no máximo 50% do perímetro externo, cedendo à luz de recorte; objetos inertes podem fechar a borda com traço fino. Só as amostras frias `#101923`, `#1D2A3C`, `#253045`, `#302389`, `#372E4C`, nunca preto. Espessura mediana ≤ 4 px e P90 ≤ 6 px na escala D = 400.
- **Tons e saturação (R4, R5):** 2–3 tons por material dominante, 1 em detalhes; até 12 cores efetivas por figura; volume por planos chapados, sem textura espalhada nem degradê; S médio 0,20–0,55; S > 0,80 em até 10% da área sólida, só em energia e perigo.
- **Cena (R6):** fundo jogável com luma média ≤ 0,20; figura com ≥ 0,10 de diferença de luma em ⅔ do contorno. **Em Umbra a luz é o perigo:** os halos dourados das luzes só aparecem nas próprias fontes e nos feixes, nunca espalhados pelo cenário.
- **Foco dos inimigos (R7):** região focal de 4–10% da silhueta, ≥ 0,20 de luma acima do entorno, em **vermelho de perigo #E0303A**, indicando para onde o inimigo ataca.
- **Construção (R10) e montagem (R11):** planos grandes, detalhe só onde há função, luz de recorte numa direção só; a peça é aprovada como entra no jogo.

**Paleta aprovada na UM00** (01/12/2026; valores exatos em `colaboracao/entregas/UM00/ENTREGA.md`): vazio e névoa #07060F / #120E24 / #2A1B4D; rocha-vazio #1A1730 / #2C2650 / #4A3F7A; Ponte de Sombra #1C1538 (corpo) com trama #3B2B70; membrana #8B5CF6 em transparência; aço congelado do Hélix #3A4A5E / #5B6B80 com recorte parado #9FD8FF; Verdâmia à deriva #18353B / #2B565B / #508487; Nivária à deriva #202B45 / #394C67 / #637894. **Cores de função** (cada uma com um só significado): **borda de apoio #B98CFF**, uma linha fina em **toda** superfície onde se pousa, **inclusive no teto** (o Espectro anda invertido); **luz que causa dano #FFE9A8 com halo #FFD27A**, só nas fontes e nos feixes, nunca espalhada pelo cenário (o dourado é perigo e nada mais); perigo dos inimigos **#E0303A**; destino Umbra e fraturas **#9D6BFF**; marca do Traje Âncora **#39E6FF** (só Daymon e Espectro); rachadura do Eco na luta final **#C04BFF**.

- **ID:** UM52
- **Arquivo(s):** `UM52_jardim.png`
- **Finalidade no jogo:** camada 3 da DA-03 no Jardim: torres de farol ao longe, com feixes que giram por código.
- **Ficha aprovada de referência:** UM00 aprovada (`colaboracao/entregas/UM00/`)
- **Escala:** 2.560 × 1.200 px a 2×
- **Orientação:** lateral, como o jogo
- **Âncora e pivô:** bordas repetíveis; a lente de cada farol distante marcada (o jogo desenha os feixes)
- **Estados e quadros:** 1
- **Dimensões e grade:** 2.560 × 1.200 px
- **Fundo:** opaco nas camadas de fundo; transparente nas peças de primeiro plano e de terreno.
- **Desenho:** três ou quatro torres de pedra de tamanhos diferentes sobre ilhas, **sem os feixes** (o código desenha), e ruínas de um jardim de pedra: pedestais, arcos quebrados.
- **Antes de apresentar, confira:** monte a prancha de cena `UM52_cena.png` (1920 × 1080) com a peça montada no jogo ao lado de uma cena aprovada do Laboratório e de Verdâmia, com a silhueta do Espectro (ou do Daymon) a ~91 px; a luma média do fundo jogável ≤ 0,20; a figura se lê em ⅔ do contorno; parece o mesmo jogo.
- **Entrega:** apresente ao João Marcelo e **só suba depois da aprovação explícita dele**. Coloque os PNGs em `colaboracao/entregas/UM52/` com um `ENTREGA.md` (lista de quadros, âncoras medidas em pixels, cores por material, a tabela da DA-02 com meta e resultado, confirmação da aprovação, SHA-256 de cada PNG e o que não conseguiu cumprir). Atualize a linha UM52 do `colaboracao/STATUS.md` para `ENTREGUE` e faça o commit com prefixo `[arte]`.
````

---

## UM53: Fundo do Instante: a Câmara do Hélix congelada

````markdown
**[UM53] Fundo do Instante: a Câmara do Hélix congelada**

Você é o diretor de arte do Warp Fracture. Siga a DA-01 (`colaboracao/entregas/00_padrao_visual/PADRAO_VISUAL_OFICIAL.md`), a régua **DA-02** (`DA-02_CONSISTENCIA.md`), a receita de cena **DA-03** (`DA-03_RECEITA_DE_CENA.md`) e a assinatura de estilo **DA-04** (`DA-04_ASSINATURA_DE_ESTILO.md`), todas na mesma pasta. Elas prevalecem sobre este pedido. Esta é uma peça de **produção**: vai direto para o jogo, então o desenho, as cores e o acabamento são os da ficha aprovada indicada abaixo, com bordas suaves e pintadas como a ficha oficial do Daymon (nada de polígono serrilhado nem pixel art). Use as **âncoras, cotas e hex medidos no ENTREGA.md da ficha aprovada**; se este pedido e a ficha divergirem num número, vale a ficha e você avisa no ENTREGA.md.

**Umbra (Fase 4, último universo):** o avesso do tecido da realidade, o espaço entre os universos por onde as fraturas passam. Não há sol: só um vazio violeta-escuro com ilhas de rocha negra flutuando e **pedaços de outros mundos** que caíram pelas fraturas (um cogumelo de Verdâmia, uma esteira do Deserto, uma estação de Nivária, um corredor do Hélix). **A luz ali é estrangeira e queima**: lâmpadas e faróis são o perigo, a sombra é o abrigo. A poeira do ambiente **sobe** em vez de cair. Zonas: **Margem do Vazio**, **Jardim de Faróis**, **O Instante** (a explosão do Hélix congelada no ar: destroços suspensos em volta do ponto zero) e **Coração de Umbra** (o ponto zero, onde está o 4º fragmento). Tom: estranhamento e medo controlado; no Instante, culpa. Roteiro: `docs/fases/umbra_final/roteiro_fase4_e_final.md` (branch `dev/fase-final`).

Régua DA-02 (resumo):
- **Escala (R1):** D = 400 px = altura do Daymon; no jogo o Daymon tem ~91 px (fator 0,2275), sempre em escala uniforme. Inimigos terrestres 0,55–1,00 D; voadores com A ≥ 0,55 D ou L ≥ 0,70 D; chefes 2,5–3,5 D; interativos 0,5–1,5 D.
- **Contorno (R3, R9):** em personagens e inimigos, traço escuro em no máximo 50% do perímetro externo, cedendo à luz de recorte; objetos inertes podem fechar a borda com traço fino. Só as amostras frias `#101923`, `#1D2A3C`, `#253045`, `#302389`, `#372E4C`, nunca preto. Espessura mediana ≤ 4 px e P90 ≤ 6 px na escala D = 400.
- **Tons e saturação (R4, R5):** 2–3 tons por material dominante, 1 em detalhes; até 12 cores efetivas por figura; volume por planos chapados, sem textura espalhada nem degradê; S médio 0,20–0,55; S > 0,80 em até 10% da área sólida, só em energia e perigo.
- **Cena (R6):** fundo jogável com luma média ≤ 0,20; figura com ≥ 0,10 de diferença de luma em ⅔ do contorno. **Em Umbra a luz é o perigo:** os halos dourados das luzes só aparecem nas próprias fontes e nos feixes, nunca espalhados pelo cenário.
- **Foco dos inimigos (R7):** região focal de 4–10% da silhueta, ≥ 0,20 de luma acima do entorno, em **vermelho de perigo #E0303A**, indicando para onde o inimigo ataca.
- **Construção (R10) e montagem (R11):** planos grandes, detalhe só onde há função, luz de recorte numa direção só; a peça é aprovada como entra no jogo.

**Paleta aprovada na UM00** (01/12/2026; valores exatos em `colaboracao/entregas/UM00/ENTREGA.md`): vazio e névoa #07060F / #120E24 / #2A1B4D; rocha-vazio #1A1730 / #2C2650 / #4A3F7A; Ponte de Sombra #1C1538 (corpo) com trama #3B2B70; membrana #8B5CF6 em transparência; aço congelado do Hélix #3A4A5E / #5B6B80 com recorte parado #9FD8FF; Verdâmia à deriva #18353B / #2B565B / #508487; Nivária à deriva #202B45 / #394C67 / #637894. **Cores de função** (cada uma com um só significado): **borda de apoio #B98CFF**, uma linha fina em **toda** superfície onde se pousa, **inclusive no teto** (o Espectro anda invertido); **luz que causa dano #FFE9A8 com halo #FFD27A**, só nas fontes e nos feixes, nunca espalhada pelo cenário (o dourado é perigo e nada mais); perigo dos inimigos **#E0303A**; destino Umbra e fraturas **#9D6BFF**; marca do Traje Âncora **#39E6FF** (só Daymon e Espectro); rachadura do Eco na luta final **#C04BFF**.

- **ID:** UM53
- **Arquivo(s):** `UM53_instante.png`, `UM53_anel.png`
- **Finalidade no jogo:** o fundo da zona O Instante: a Câmara Central do Hélix por dentro, no segundo da explosão, parada. O anel de luz é peça separada (o jogo o faz pulsar quando o tempo anda).
- **Ficha aprovada de referência:** UM00 aprovada (`colaboracao/entregas/UM00/`)
- **Escala:** fundo 3.200 × 1.440 px a 2× (a zona tem 2.800 px); anel 1.600 × 1.600 px
- **Orientação:** lateral, como o jogo
- **Âncora e pivô:** o **ponto zero** marcado no fundo (centro do anel)
- **Estados e quadros:** fundo 1 · anel 4 (pulso)
- **Dimensões e grade:** fundo 3.200 × 1.440; anel 4 × 1.600 × 1.600 (2 × 2)
- **Fundo:** opaco nas camadas de fundo; transparente nas peças de primeiro plano e de terreno.
- **Desenho:** o mesmo lugar da UM05 (a Câmara Central), mas **no instante da explosão**: o anel de luz rompendo, pedaços de parede parados no ar, faíscas paradas, o monitor de IRIS rachado. Tudo em azul-aço dessaturado e frio; o único brilho é o anel. Deve ser reconhecível como o mesmo lugar da luta final.
- **Antes de apresentar, confira:** monte a prancha de cena `UM53_cena.png` (1920 × 1080) com a peça montada no jogo ao lado de uma cena aprovada do Laboratório e de Verdâmia, com a silhueta do Espectro (ou do Daymon) a ~91 px; a luma média do fundo jogável ≤ 0,20; a figura se lê em ⅔ do contorno; parece o mesmo jogo.
- **Entrega:** apresente ao João Marcelo e **só suba depois da aprovação explícita dele**. Coloque os PNGs em `colaboracao/entregas/UM53/` com um `ENTREGA.md` (lista de quadros, âncoras medidas em pixels, cores por material, a tabela da DA-02 com meta e resultado, confirmação da aprovação, SHA-256 de cada PNG e o que não conseguiu cumprir). Atualize a linha UM53 do `colaboracao/STATUS.md` para `ENTREGUE` e faça o commit com prefixo `[arte]`.
````

---

## UM54: Fundo do Coração de Umbra (ponto zero)

````markdown
**[UM54] Fundo do Coração de Umbra (ponto zero)**

Você é o diretor de arte do Warp Fracture. Siga a DA-01 (`colaboracao/entregas/00_padrao_visual/PADRAO_VISUAL_OFICIAL.md`), a régua **DA-02** (`DA-02_CONSISTENCIA.md`), a receita de cena **DA-03** (`DA-03_RECEITA_DE_CENA.md`) e a assinatura de estilo **DA-04** (`DA-04_ASSINATURA_DE_ESTILO.md`), todas na mesma pasta. Elas prevalecem sobre este pedido. Esta é uma peça de **produção**: vai direto para o jogo, então o desenho, as cores e o acabamento são os da ficha aprovada indicada abaixo, com bordas suaves e pintadas como a ficha oficial do Daymon (nada de polígono serrilhado nem pixel art). Use as **âncoras, cotas e hex medidos no ENTREGA.md da ficha aprovada**; se este pedido e a ficha divergirem num número, vale a ficha e você avisa no ENTREGA.md.

**Umbra (Fase 4, último universo):** o avesso do tecido da realidade, o espaço entre os universos por onde as fraturas passam. Não há sol: só um vazio violeta-escuro com ilhas de rocha negra flutuando e **pedaços de outros mundos** que caíram pelas fraturas (um cogumelo de Verdâmia, uma esteira do Deserto, uma estação de Nivária, um corredor do Hélix). **A luz ali é estrangeira e queima**: lâmpadas e faróis são o perigo, a sombra é o abrigo. A poeira do ambiente **sobe** em vez de cair. Zonas: **Margem do Vazio**, **Jardim de Faróis**, **O Instante** (a explosão do Hélix congelada no ar: destroços suspensos em volta do ponto zero) e **Coração de Umbra** (o ponto zero, onde está o 4º fragmento). Tom: estranhamento e medo controlado; no Instante, culpa. Roteiro: `docs/fases/umbra_final/roteiro_fase4_e_final.md` (branch `dev/fase-final`).

Régua DA-02 (resumo):
- **Escala (R1):** D = 400 px = altura do Daymon; no jogo o Daymon tem ~91 px (fator 0,2275), sempre em escala uniforme. Inimigos terrestres 0,55–1,00 D; voadores com A ≥ 0,55 D ou L ≥ 0,70 D; chefes 2,5–3,5 D; interativos 0,5–1,5 D.
- **Contorno (R3, R9):** em personagens e inimigos, traço escuro em no máximo 50% do perímetro externo, cedendo à luz de recorte; objetos inertes podem fechar a borda com traço fino. Só as amostras frias `#101923`, `#1D2A3C`, `#253045`, `#302389`, `#372E4C`, nunca preto. Espessura mediana ≤ 4 px e P90 ≤ 6 px na escala D = 400.
- **Tons e saturação (R4, R5):** 2–3 tons por material dominante, 1 em detalhes; até 12 cores efetivas por figura; volume por planos chapados, sem textura espalhada nem degradê; S médio 0,20–0,55; S > 0,80 em até 10% da área sólida, só em energia e perigo.
- **Cena (R6):** fundo jogável com luma média ≤ 0,20; figura com ≥ 0,10 de diferença de luma em ⅔ do contorno. **Em Umbra a luz é o perigo:** os halos dourados das luzes só aparecem nas próprias fontes e nos feixes, nunca espalhados pelo cenário.
- **Foco dos inimigos (R7):** região focal de 4–10% da silhueta, ≥ 0,20 de luma acima do entorno, em **vermelho de perigo #E0303A**, indicando para onde o inimigo ataca.
- **Construção (R10) e montagem (R11):** planos grandes, detalhe só onde há função, luz de recorte numa direção só; a peça é aprovada como entra no jogo.

**Paleta aprovada na UM00** (01/12/2026; valores exatos em `colaboracao/entregas/UM00/ENTREGA.md`): vazio e névoa #07060F / #120E24 / #2A1B4D; rocha-vazio #1A1730 / #2C2650 / #4A3F7A; Ponte de Sombra #1C1538 (corpo) com trama #3B2B70; membrana #8B5CF6 em transparência; aço congelado do Hélix #3A4A5E / #5B6B80 com recorte parado #9FD8FF; Verdâmia à deriva #18353B / #2B565B / #508487; Nivária à deriva #202B45 / #394C67 / #637894. **Cores de função** (cada uma com um só significado): **borda de apoio #B98CFF**, uma linha fina em **toda** superfície onde se pousa, **inclusive no teto** (o Espectro anda invertido); **luz que causa dano #FFE9A8 com halo #FFD27A**, só nas fontes e nos feixes, nunca espalhada pelo cenário (o dourado é perigo e nada mais); perigo dos inimigos **#E0303A**; destino Umbra e fraturas **#9D6BFF**; marca do Traje Âncora **#39E6FF** (só Daymon e Espectro); rachadura do Eco na luta final **#C04BFF**.

- **ID:** UM54
- **Arquivo(s):** `UM54_coracao.png`
- **Finalidade no jogo:** camada de fundo do Coração e da perseguição.
- **Ficha aprovada de referência:** UM00 aprovada (`colaboracao/entregas/UM00/`)
- **Escala:** 3.200 × 1.440 px a 2×
- **Orientação:** lateral, como o jogo
- **Âncora e pivô:** centro da esfera de silêncio marcado
- **Estados e quadros:** 1
- **Dimensões e grade:** 3.200 × 1.440 px
- **Fundo:** opaco nas camadas de fundo; transparente nas peças de primeiro plano e de terreno.
- **Desenho:** o vazio fica quase sem cor perto do ponto zero (uma esfera onde até a névoa para), e as fraturas de todos os mundos convergem para lá como raios finos. É o lugar mais vazio do jogo: poucas formas, muito espaço.
- **Antes de apresentar, confira:** monte a prancha de cena `UM54_cena.png` (1920 × 1080) com a peça montada no jogo ao lado de uma cena aprovada do Laboratório e de Verdâmia, com a silhueta do Espectro (ou do Daymon) a ~91 px; a luma média do fundo jogável ≤ 0,20; a figura se lê em ⅔ do contorno; parece o mesmo jogo.
- **Entrega:** apresente ao João Marcelo e **só suba depois da aprovação explícita dele**. Coloque os PNGs em `colaboracao/entregas/UM54/` com um `ENTREGA.md` (lista de quadros, âncoras medidas em pixels, cores por material, a tabela da DA-02 com meta e resultado, confirmação da aprovação, SHA-256 de cada PNG e o que não conseguiu cumprir). Atualize a linha UM54 do `colaboracao/STATUS.md` para `ENTREGUE` e faça o commit com prefixo `[arte]`.
````

---

## UM55: Terreno completo de Umbra

````markdown
**[UM55] Terreno completo de Umbra**

Você é o diretor de arte do Warp Fracture. Siga a DA-01 (`colaboracao/entregas/00_padrao_visual/PADRAO_VISUAL_OFICIAL.md`), a régua **DA-02** (`DA-02_CONSISTENCIA.md`), a receita de cena **DA-03** (`DA-03_RECEITA_DE_CENA.md`) e a assinatura de estilo **DA-04** (`DA-04_ASSINATURA_DE_ESTILO.md`), todas na mesma pasta. Elas prevalecem sobre este pedido. Esta é uma peça de **produção**: vai direto para o jogo, então o desenho, as cores e o acabamento são os da ficha aprovada indicada abaixo, com bordas suaves e pintadas como a ficha oficial do Daymon (nada de polígono serrilhado nem pixel art). Use as **âncoras, cotas e hex medidos no ENTREGA.md da ficha aprovada**; se este pedido e a ficha divergirem num número, vale a ficha e você avisa no ENTREGA.md.

**Umbra (Fase 4, último universo):** o avesso do tecido da realidade, o espaço entre os universos por onde as fraturas passam. Não há sol: só um vazio violeta-escuro com ilhas de rocha negra flutuando e **pedaços de outros mundos** que caíram pelas fraturas (um cogumelo de Verdâmia, uma esteira do Deserto, uma estação de Nivária, um corredor do Hélix). **A luz ali é estrangeira e queima**: lâmpadas e faróis são o perigo, a sombra é o abrigo. A poeira do ambiente **sobe** em vez de cair. Zonas: **Margem do Vazio**, **Jardim de Faróis**, **O Instante** (a explosão do Hélix congelada no ar: destroços suspensos em volta do ponto zero) e **Coração de Umbra** (o ponto zero, onde está o 4º fragmento). Tom: estranhamento e medo controlado; no Instante, culpa. Roteiro: `docs/fases/umbra_final/roteiro_fase4_e_final.md` (branch `dev/fase-final`).

Régua DA-02 (resumo):
- **Escala (R1):** D = 400 px = altura do Daymon; no jogo o Daymon tem ~91 px (fator 0,2275), sempre em escala uniforme. Inimigos terrestres 0,55–1,00 D; voadores com A ≥ 0,55 D ou L ≥ 0,70 D; chefes 2,5–3,5 D; interativos 0,5–1,5 D.
- **Contorno (R3, R9):** em personagens e inimigos, traço escuro em no máximo 50% do perímetro externo, cedendo à luz de recorte; objetos inertes podem fechar a borda com traço fino. Só as amostras frias `#101923`, `#1D2A3C`, `#253045`, `#302389`, `#372E4C`, nunca preto. Espessura mediana ≤ 4 px e P90 ≤ 6 px na escala D = 400.
- **Tons e saturação (R4, R5):** 2–3 tons por material dominante, 1 em detalhes; até 12 cores efetivas por figura; volume por planos chapados, sem textura espalhada nem degradê; S médio 0,20–0,55; S > 0,80 em até 10% da área sólida, só em energia e perigo.
- **Cena (R6):** fundo jogável com luma média ≤ 0,20; figura com ≥ 0,10 de diferença de luma em ⅔ do contorno. **Em Umbra a luz é o perigo:** os halos dourados das luzes só aparecem nas próprias fontes e nos feixes, nunca espalhados pelo cenário.
- **Foco dos inimigos (R7):** região focal de 4–10% da silhueta, ≥ 0,20 de luma acima do entorno, em **vermelho de perigo #E0303A**, indicando para onde o inimigo ataca.
- **Construção (R10) e montagem (R11):** planos grandes, detalhe só onde há função, luz de recorte numa direção só; a peça é aprovada como entra no jogo.

**Paleta aprovada na UM00** (01/12/2026; valores exatos em `colaboracao/entregas/UM00/ENTREGA.md`): vazio e névoa #07060F / #120E24 / #2A1B4D; rocha-vazio #1A1730 / #2C2650 / #4A3F7A; Ponte de Sombra #1C1538 (corpo) com trama #3B2B70; membrana #8B5CF6 em transparência; aço congelado do Hélix #3A4A5E / #5B6B80 com recorte parado #9FD8FF; Verdâmia à deriva #18353B / #2B565B / #508487; Nivária à deriva #202B45 / #394C67 / #637894. **Cores de função** (cada uma com um só significado): **borda de apoio #B98CFF**, uma linha fina em **toda** superfície onde se pousa, **inclusive no teto** (o Espectro anda invertido); **luz que causa dano #FFE9A8 com halo #FFD27A**, só nas fontes e nos feixes, nunca espalhada pelo cenário (o dourado é perigo e nada mais); perigo dos inimigos **#E0303A**; destino Umbra e fraturas **#9D6BFF**; marca do Traje Âncora **#39E6FF** (só Daymon e Espectro); rachadura do Eco na luta final **#C04BFF**.

- **ID:** UM55
- **Arquivo(s):** `UM55_terreno.png` (folha de peças)
- **Finalidade no jogo:** as superfícies jogáveis: ilhas de rocha-vazio (chão e teto), equivalente ao conjunto de oito peças de Verdâmia (`assets/verdamia/terreno/`).
- **Ficha aprovada de referência:** UM00 aprovada (`colaboracao/entregas/UM00/`)
- **Escala:** no jogo, a borda violeta-clara do topo tem 4–6 px e a crosta 16–24 px; entregue a 2× da escala do jogo
- **Orientação:** lateral
- **Âncora e pivô:** linha do topo marcada em cada peça; peças de teto com a linha de baixo marcada; cantos com o ponto de encontro
- **Estados e quadros:** topo de ilha (repetível) · face/subsolo (repetível) · **base da ilha** (a parte de baixo, que afina e se desfaz em pedrinhas: as ilhas flutuam) · **teto** (a mesma ilha vista por baixo, com a borda violeta embaixo: o Espectro anda nela invertido) · cantos esquerdo e direito · ilha pequena inteira (3 tamanhos) · parede lateral · laje do Hélix caída (para o Instante). 12 peças
- **Dimensões e grade:** tiles de 512 × 256 (topo, teto), 512 × 512 (face), 512 × 384 (base, cantos), ilhas inteiras em 1.024 × 512
- **Fundo:** transparente (PNG RGBA), sem sombra projetada e sem texto.
- **Desenho:** o topo nunca é uma linha reta; a borda violeta é contínua em toda superfície onde se pousa (chão e teto) e **nunca** aparece no que não é jogável.
- **Antes de apresentar, confira:** a costura dos tiles não aparece a ~91 px de Daymon; cada quadro com a mesma escala e o mesmo ponto de apoio; nada cortado na borda da célula; a sequência lida em loop (quando for loop) sem salto; a mesma peça reduzida a ~91 px de Daymon continua legível sobre a faixa de cena de pior contraste da UM00.
- **Entrega:** apresente ao João Marcelo e **só suba depois da aprovação explícita dele**. Coloque os PNGs em `colaboracao/entregas/UM55/` com um `ENTREGA.md` (lista de quadros, âncoras medidas em pixels, cores por material, a tabela da DA-02 com meta e resultado, confirmação da aprovação, SHA-256 de cada PNG e o que não conseguiu cumprir). Atualize a linha UM55 do `colaboracao/STATUS.md` para `ENTREGUE` e faça o commit com prefixo `[arte]`.
````

---

## UM56: Decoração média e pequena

````markdown
**[UM56] Decoração média e pequena**

Você é o diretor de arte do Warp Fracture. Siga a DA-01 (`colaboracao/entregas/00_padrao_visual/PADRAO_VISUAL_OFICIAL.md`), a régua **DA-02** (`DA-02_CONSISTENCIA.md`), a receita de cena **DA-03** (`DA-03_RECEITA_DE_CENA.md`) e a assinatura de estilo **DA-04** (`DA-04_ASSINATURA_DE_ESTILO.md`), todas na mesma pasta. Elas prevalecem sobre este pedido. Esta é uma peça de **produção**: vai direto para o jogo, então o desenho, as cores e o acabamento são os da ficha aprovada indicada abaixo, com bordas suaves e pintadas como a ficha oficial do Daymon (nada de polígono serrilhado nem pixel art). Use as **âncoras, cotas e hex medidos no ENTREGA.md da ficha aprovada**; se este pedido e a ficha divergirem num número, vale a ficha e você avisa no ENTREGA.md.

**Umbra (Fase 4, último universo):** o avesso do tecido da realidade, o espaço entre os universos por onde as fraturas passam. Não há sol: só um vazio violeta-escuro com ilhas de rocha negra flutuando e **pedaços de outros mundos** que caíram pelas fraturas (um cogumelo de Verdâmia, uma esteira do Deserto, uma estação de Nivária, um corredor do Hélix). **A luz ali é estrangeira e queima**: lâmpadas e faróis são o perigo, a sombra é o abrigo. A poeira do ambiente **sobe** em vez de cair. Zonas: **Margem do Vazio**, **Jardim de Faróis**, **O Instante** (a explosão do Hélix congelada no ar: destroços suspensos em volta do ponto zero) e **Coração de Umbra** (o ponto zero, onde está o 4º fragmento). Tom: estranhamento e medo controlado; no Instante, culpa. Roteiro: `docs/fases/umbra_final/roteiro_fase4_e_final.md` (branch `dev/fase-final`).

Régua DA-02 (resumo):
- **Escala (R1):** D = 400 px = altura do Daymon; no jogo o Daymon tem ~91 px (fator 0,2275), sempre em escala uniforme. Inimigos terrestres 0,55–1,00 D; voadores com A ≥ 0,55 D ou L ≥ 0,70 D; chefes 2,5–3,5 D; interativos 0,5–1,5 D.
- **Contorno (R3, R9):** em personagens e inimigos, traço escuro em no máximo 50% do perímetro externo, cedendo à luz de recorte; objetos inertes podem fechar a borda com traço fino. Só as amostras frias `#101923`, `#1D2A3C`, `#253045`, `#302389`, `#372E4C`, nunca preto. Espessura mediana ≤ 4 px e P90 ≤ 6 px na escala D = 400.
- **Tons e saturação (R4, R5):** 2–3 tons por material dominante, 1 em detalhes; até 12 cores efetivas por figura; volume por planos chapados, sem textura espalhada nem degradê; S médio 0,20–0,55; S > 0,80 em até 10% da área sólida, só em energia e perigo.
- **Cena (R6):** fundo jogável com luma média ≤ 0,20; figura com ≥ 0,10 de diferença de luma em ⅔ do contorno. **Em Umbra a luz é o perigo:** os halos dourados das luzes só aparecem nas próprias fontes e nos feixes, nunca espalhados pelo cenário.
- **Foco dos inimigos (R7):** região focal de 4–10% da silhueta, ≥ 0,20 de luma acima do entorno, em **vermelho de perigo #E0303A**, indicando para onde o inimigo ataca.
- **Construção (R10) e montagem (R11):** planos grandes, detalhe só onde há função, luz de recorte numa direção só; a peça é aprovada como entra no jogo.

**Paleta aprovada na UM00** (01/12/2026; valores exatos em `colaboracao/entregas/UM00/ENTREGA.md`): vazio e névoa #07060F / #120E24 / #2A1B4D; rocha-vazio #1A1730 / #2C2650 / #4A3F7A; Ponte de Sombra #1C1538 (corpo) com trama #3B2B70; membrana #8B5CF6 em transparência; aço congelado do Hélix #3A4A5E / #5B6B80 com recorte parado #9FD8FF; Verdâmia à deriva #18353B / #2B565B / #508487; Nivária à deriva #202B45 / #394C67 / #637894. **Cores de função** (cada uma com um só significado): **borda de apoio #B98CFF**, uma linha fina em **toda** superfície onde se pousa, **inclusive no teto** (o Espectro anda invertido); **luz que causa dano #FFE9A8 com halo #FFD27A**, só nas fontes e nos feixes, nunca espalhada pelo cenário (o dourado é perigo e nada mais); perigo dos inimigos **#E0303A**; destino Umbra e fraturas **#9D6BFF**; marca do Traje Âncora **#39E6FF** (só Daymon e Espectro); rachadura do Eco na luta final **#C04BFF**.

- **ID:** UM56
- **Arquivo(s):** `UM56_decoracao.png`
- **Finalidade no jogo:** decoração em três escalas sobre as ilhas (DA-03): nada jogável.
- **Ficha aprovada de referência:** UM00 aprovada (`colaboracao/entregas/UM00/`)
- **Escala:** pequena 0,1–0,3 D; média 0,4–1,0 D
- **Orientação:** lateral
- **Âncora e pivô:** base de cada peça
- **Estados e quadros:** cristais negros, raízes secas de fratura, ossadas de pedra, pedestais quebrados do Jardim, pedaços pequenos de outros mundos (um cogumelo murcho, uma engrenagem, um pingente de gelo, um parafuso do Hélix), fios de fratura soltos. ~16 peças
- **Dimensões e grade:** células de 512 × 512 px, 4 × 4
- **Fundo:** transparente (PNG RGBA), sem sombra projetada e sem texto.
- **Antes de apresentar, confira:** cada quadro com a mesma escala e o mesmo ponto de apoio; nada cortado na borda da célula; a sequência lida em loop (quando for loop) sem salto; a mesma peça reduzida a ~91 px de Daymon continua legível sobre a faixa de cena de pior contraste da UM00.
- **Entrega:** apresente ao João Marcelo e **só suba depois da aprovação explícita dele**. Coloque os PNGs em `colaboracao/entregas/UM56/` com um `ENTREGA.md` (lista de quadros, âncoras medidas em pixels, cores por material, a tabela da DA-02 com meta e resultado, confirmação da aprovação, SHA-256 de cada PNG e o que não conseguiu cumprir). Atualize a linha UM56 do `colaboracao/STATUS.md` para `ENTREGUE` e faça o commit com prefixo `[arte]`.
````

---

## UM57: Moldura: o que desce do alto e o que sobe de baixo

````markdown
**[UM57] Moldura: o que desce do alto e o que sobe de baixo**

Você é o diretor de arte do Warp Fracture. Siga a DA-01 (`colaboracao/entregas/00_padrao_visual/PADRAO_VISUAL_OFICIAL.md`), a régua **DA-02** (`DA-02_CONSISTENCIA.md`), a receita de cena **DA-03** (`DA-03_RECEITA_DE_CENA.md`) e a assinatura de estilo **DA-04** (`DA-04_ASSINATURA_DE_ESTILO.md`), todas na mesma pasta. Elas prevalecem sobre este pedido. Esta é uma peça de **produção**: vai direto para o jogo, então o desenho, as cores e o acabamento são os da ficha aprovada indicada abaixo, com bordas suaves e pintadas como a ficha oficial do Daymon (nada de polígono serrilhado nem pixel art). Use as **âncoras, cotas e hex medidos no ENTREGA.md da ficha aprovada**; se este pedido e a ficha divergirem num número, vale a ficha e você avisa no ENTREGA.md.

**Umbra (Fase 4, último universo):** o avesso do tecido da realidade, o espaço entre os universos por onde as fraturas passam. Não há sol: só um vazio violeta-escuro com ilhas de rocha negra flutuando e **pedaços de outros mundos** que caíram pelas fraturas (um cogumelo de Verdâmia, uma esteira do Deserto, uma estação de Nivária, um corredor do Hélix). **A luz ali é estrangeira e queima**: lâmpadas e faróis são o perigo, a sombra é o abrigo. A poeira do ambiente **sobe** em vez de cair. Zonas: **Margem do Vazio**, **Jardim de Faróis**, **O Instante** (a explosão do Hélix congelada no ar: destroços suspensos em volta do ponto zero) e **Coração de Umbra** (o ponto zero, onde está o 4º fragmento). Tom: estranhamento e medo controlado; no Instante, culpa. Roteiro: `docs/fases/umbra_final/roteiro_fase4_e_final.md` (branch `dev/fase-final`).

Régua DA-02 (resumo):
- **Escala (R1):** D = 400 px = altura do Daymon; no jogo o Daymon tem ~91 px (fator 0,2275), sempre em escala uniforme. Inimigos terrestres 0,55–1,00 D; voadores com A ≥ 0,55 D ou L ≥ 0,70 D; chefes 2,5–3,5 D; interativos 0,5–1,5 D.
- **Contorno (R3, R9):** em personagens e inimigos, traço escuro em no máximo 50% do perímetro externo, cedendo à luz de recorte; objetos inertes podem fechar a borda com traço fino. Só as amostras frias `#101923`, `#1D2A3C`, `#253045`, `#302389`, `#372E4C`, nunca preto. Espessura mediana ≤ 4 px e P90 ≤ 6 px na escala D = 400.
- **Tons e saturação (R4, R5):** 2–3 tons por material dominante, 1 em detalhes; até 12 cores efetivas por figura; volume por planos chapados, sem textura espalhada nem degradê; S médio 0,20–0,55; S > 0,80 em até 10% da área sólida, só em energia e perigo.
- **Cena (R6):** fundo jogável com luma média ≤ 0,20; figura com ≥ 0,10 de diferença de luma em ⅔ do contorno. **Em Umbra a luz é o perigo:** os halos dourados das luzes só aparecem nas próprias fontes e nos feixes, nunca espalhados pelo cenário.
- **Foco dos inimigos (R7):** região focal de 4–10% da silhueta, ≥ 0,20 de luma acima do entorno, em **vermelho de perigo #E0303A**, indicando para onde o inimigo ataca.
- **Construção (R10) e montagem (R11):** planos grandes, detalhe só onde há função, luz de recorte numa direção só; a peça é aprovada como entra no jogo.

**Paleta aprovada na UM00** (01/12/2026; valores exatos em `colaboracao/entregas/UM00/ENTREGA.md`): vazio e névoa #07060F / #120E24 / #2A1B4D; rocha-vazio #1A1730 / #2C2650 / #4A3F7A; Ponte de Sombra #1C1538 (corpo) com trama #3B2B70; membrana #8B5CF6 em transparência; aço congelado do Hélix #3A4A5E / #5B6B80 com recorte parado #9FD8FF; Verdâmia à deriva #18353B / #2B565B / #508487; Nivária à deriva #202B45 / #394C67 / #637894. **Cores de função** (cada uma com um só significado): **borda de apoio #B98CFF**, uma linha fina em **toda** superfície onde se pousa, **inclusive no teto** (o Espectro anda invertido); **luz que causa dano #FFE9A8 com halo #FFD27A**, só nas fontes e nos feixes, nunca espalhada pelo cenário (o dourado é perigo e nada mais); perigo dos inimigos **#E0303A**; destino Umbra e fraturas **#9D6BFF**; marca do Traje Âncora **#39E6FF** (só Daymon e Espectro); rachadura do Eco na luta final **#C04BFF**.

- **ID:** UM57
- **Arquivo(s):** `UM57_moldura.png`
- **Finalidade no jogo:** moldura da tela (DA-03): fios de fratura e pontas de ilhas que entram pelas bordas de cima e **de baixo** (em Umbra as coisas também sobem).
- **Ficha aprovada de referência:** UM00 aprovada (`colaboracao/entregas/UM00/`)
- **Escala:** peças de 0,5–2 D
- **Orientação:** lateral
- **Âncora e pivô:** a borda que encosta na tela marcada
- **Estados e quadros:** 6 peças de cima, 6 de baixo
- **Dimensões e grade:** células de 1.024 × 512 px
- **Fundo:** transparente (PNG RGBA), sem sombra projetada e sem texto.
- **Antes de apresentar, confira:** cada quadro com a mesma escala e o mesmo ponto de apoio; nada cortado na borda da célula; a sequência lida em loop (quando for loop) sem salto; a mesma peça reduzida a ~91 px de Daymon continua legível sobre a faixa de cena de pior contraste da UM00.
- **Entrega:** apresente ao João Marcelo e **só suba depois da aprovação explícita dele**. Coloque os PNGs em `colaboracao/entregas/UM57/` com um `ENTREGA.md` (lista de quadros, âncoras medidas em pixels, cores por material, a tabela da DA-02 com meta e resultado, confirmação da aprovação, SHA-256 de cada PNG e o que não conseguiu cumprir). Atualize a linha UM57 do `colaboracao/STATUS.md` para `ENTREGUE` e faça o commit com prefixo `[arte]`.
````

---

## UM58: Primeiro plano

````markdown
**[UM58] Primeiro plano**

Você é o diretor de arte do Warp Fracture. Siga a DA-01 (`colaboracao/entregas/00_padrao_visual/PADRAO_VISUAL_OFICIAL.md`), a régua **DA-02** (`DA-02_CONSISTENCIA.md`), a receita de cena **DA-03** (`DA-03_RECEITA_DE_CENA.md`) e a assinatura de estilo **DA-04** (`DA-04_ASSINATURA_DE_ESTILO.md`), todas na mesma pasta. Elas prevalecem sobre este pedido. Esta é uma peça de **produção**: vai direto para o jogo, então o desenho, as cores e o acabamento são os da ficha aprovada indicada abaixo, com bordas suaves e pintadas como a ficha oficial do Daymon (nada de polígono serrilhado nem pixel art). Use as **âncoras, cotas e hex medidos no ENTREGA.md da ficha aprovada**; se este pedido e a ficha divergirem num número, vale a ficha e você avisa no ENTREGA.md.

**Umbra (Fase 4, último universo):** o avesso do tecido da realidade, o espaço entre os universos por onde as fraturas passam. Não há sol: só um vazio violeta-escuro com ilhas de rocha negra flutuando e **pedaços de outros mundos** que caíram pelas fraturas (um cogumelo de Verdâmia, uma esteira do Deserto, uma estação de Nivária, um corredor do Hélix). **A luz ali é estrangeira e queima**: lâmpadas e faróis são o perigo, a sombra é o abrigo. A poeira do ambiente **sobe** em vez de cair. Zonas: **Margem do Vazio**, **Jardim de Faróis**, **O Instante** (a explosão do Hélix congelada no ar: destroços suspensos em volta do ponto zero) e **Coração de Umbra** (o ponto zero, onde está o 4º fragmento). Tom: estranhamento e medo controlado; no Instante, culpa. Roteiro: `docs/fases/umbra_final/roteiro_fase4_e_final.md` (branch `dev/fase-final`).

Régua DA-02 (resumo):
- **Escala (R1):** D = 400 px = altura do Daymon; no jogo o Daymon tem ~91 px (fator 0,2275), sempre em escala uniforme. Inimigos terrestres 0,55–1,00 D; voadores com A ≥ 0,55 D ou L ≥ 0,70 D; chefes 2,5–3,5 D; interativos 0,5–1,5 D.
- **Contorno (R3, R9):** em personagens e inimigos, traço escuro em no máximo 50% do perímetro externo, cedendo à luz de recorte; objetos inertes podem fechar a borda com traço fino. Só as amostras frias `#101923`, `#1D2A3C`, `#253045`, `#302389`, `#372E4C`, nunca preto. Espessura mediana ≤ 4 px e P90 ≤ 6 px na escala D = 400.
- **Tons e saturação (R4, R5):** 2–3 tons por material dominante, 1 em detalhes; até 12 cores efetivas por figura; volume por planos chapados, sem textura espalhada nem degradê; S médio 0,20–0,55; S > 0,80 em até 10% da área sólida, só em energia e perigo.
- **Cena (R6):** fundo jogável com luma média ≤ 0,20; figura com ≥ 0,10 de diferença de luma em ⅔ do contorno. **Em Umbra a luz é o perigo:** os halos dourados das luzes só aparecem nas próprias fontes e nos feixes, nunca espalhados pelo cenário.
- **Foco dos inimigos (R7):** região focal de 4–10% da silhueta, ≥ 0,20 de luma acima do entorno, em **vermelho de perigo #E0303A**, indicando para onde o inimigo ataca.
- **Construção (R10) e montagem (R11):** planos grandes, detalhe só onde há função, luz de recorte numa direção só; a peça é aprovada como entra no jogo.

**Paleta aprovada na UM00** (01/12/2026; valores exatos em `colaboracao/entregas/UM00/ENTREGA.md`): vazio e névoa #07060F / #120E24 / #2A1B4D; rocha-vazio #1A1730 / #2C2650 / #4A3F7A; Ponte de Sombra #1C1538 (corpo) com trama #3B2B70; membrana #8B5CF6 em transparência; aço congelado do Hélix #3A4A5E / #5B6B80 com recorte parado #9FD8FF; Verdâmia à deriva #18353B / #2B565B / #508487; Nivária à deriva #202B45 / #394C67 / #637894. **Cores de função** (cada uma com um só significado): **borda de apoio #B98CFF**, uma linha fina em **toda** superfície onde se pousa, **inclusive no teto** (o Espectro anda invertido); **luz que causa dano #FFE9A8 com halo #FFD27A**, só nas fontes e nos feixes, nunca espalhada pelo cenário (o dourado é perigo e nada mais); perigo dos inimigos **#E0303A**; destino Umbra e fraturas **#9D6BFF**; marca do Traje Âncora **#39E6FF** (só Daymon e Espectro); rachadura do Eco na luta final **#C04BFF**.

- **ID:** UM58
- **Arquivo(s):** `UM58_primeiro_plano.png`
- **Finalidade no jogo:** silhuetas escuras entre a câmera e o jogo, com paralaxe rápida.
- **Ficha aprovada de referência:** UM00 aprovada (`colaboracao/entregas/UM00/`)
- **Escala:** 1–3 D
- **Orientação:** lateral
- **Âncora e pivô:** base de cada peça
- **Estados e quadros:** 6 silhuetas (pontas de ilha, um pedaço de farol, um destroço do Hélix), quase pretas (#07060F com borda #2A1B4D)
- **Dimensões e grade:** células de 1.024 × 1.024 px
- **Fundo:** transparente (PNG RGBA), sem sombra projetada e sem texto.
- **Antes de apresentar, confira:** cada quadro com a mesma escala e o mesmo ponto de apoio; nada cortado na borda da célula; a sequência lida em loop (quando for loop) sem salto; a mesma peça reduzida a ~91 px de Daymon continua legível sobre a faixa de cena de pior contraste da UM00.
- **Entrega:** apresente ao João Marcelo e **só suba depois da aprovação explícita dele**. Coloque os PNGs em `colaboracao/entregas/UM58/` com um `ENTREGA.md` (lista de quadros, âncoras medidas em pixels, cores por material, a tabela da DA-02 com meta e resultado, confirmação da aprovação, SHA-256 de cada PNG e o que não conseguiu cumprir). Atualize a linha UM58 do `colaboracao/STATUS.md` para `ENTREGUE` e faça o commit com prefixo `[arte]`.
````

---

## UM59: Efeitos de ambiente

````markdown
**[UM59] Efeitos de ambiente**

Você é o diretor de arte do Warp Fracture. Siga a DA-01 (`colaboracao/entregas/00_padrao_visual/PADRAO_VISUAL_OFICIAL.md`), a régua **DA-02** (`DA-02_CONSISTENCIA.md`), a receita de cena **DA-03** (`DA-03_RECEITA_DE_CENA.md`) e a assinatura de estilo **DA-04** (`DA-04_ASSINATURA_DE_ESTILO.md`), todas na mesma pasta. Elas prevalecem sobre este pedido. Esta é uma peça de **produção**: vai direto para o jogo, então o desenho, as cores e o acabamento são os da ficha aprovada indicada abaixo, com bordas suaves e pintadas como a ficha oficial do Daymon (nada de polígono serrilhado nem pixel art). Use as **âncoras, cotas e hex medidos no ENTREGA.md da ficha aprovada**; se este pedido e a ficha divergirem num número, vale a ficha e você avisa no ENTREGA.md.

**Umbra (Fase 4, último universo):** o avesso do tecido da realidade, o espaço entre os universos por onde as fraturas passam. Não há sol: só um vazio violeta-escuro com ilhas de rocha negra flutuando e **pedaços de outros mundos** que caíram pelas fraturas (um cogumelo de Verdâmia, uma esteira do Deserto, uma estação de Nivária, um corredor do Hélix). **A luz ali é estrangeira e queima**: lâmpadas e faróis são o perigo, a sombra é o abrigo. A poeira do ambiente **sobe** em vez de cair. Zonas: **Margem do Vazio**, **Jardim de Faróis**, **O Instante** (a explosão do Hélix congelada no ar: destroços suspensos em volta do ponto zero) e **Coração de Umbra** (o ponto zero, onde está o 4º fragmento). Tom: estranhamento e medo controlado; no Instante, culpa. Roteiro: `docs/fases/umbra_final/roteiro_fase4_e_final.md` (branch `dev/fase-final`).

Régua DA-02 (resumo):
- **Escala (R1):** D = 400 px = altura do Daymon; no jogo o Daymon tem ~91 px (fator 0,2275), sempre em escala uniforme. Inimigos terrestres 0,55–1,00 D; voadores com A ≥ 0,55 D ou L ≥ 0,70 D; chefes 2,5–3,5 D; interativos 0,5–1,5 D.
- **Contorno (R3, R9):** em personagens e inimigos, traço escuro em no máximo 50% do perímetro externo, cedendo à luz de recorte; objetos inertes podem fechar a borda com traço fino. Só as amostras frias `#101923`, `#1D2A3C`, `#253045`, `#302389`, `#372E4C`, nunca preto. Espessura mediana ≤ 4 px e P90 ≤ 6 px na escala D = 400.
- **Tons e saturação (R4, R5):** 2–3 tons por material dominante, 1 em detalhes; até 12 cores efetivas por figura; volume por planos chapados, sem textura espalhada nem degradê; S médio 0,20–0,55; S > 0,80 em até 10% da área sólida, só em energia e perigo.
- **Cena (R6):** fundo jogável com luma média ≤ 0,20; figura com ≥ 0,10 de diferença de luma em ⅔ do contorno. **Em Umbra a luz é o perigo:** os halos dourados das luzes só aparecem nas próprias fontes e nos feixes, nunca espalhados pelo cenário.
- **Foco dos inimigos (R7):** região focal de 4–10% da silhueta, ≥ 0,20 de luma acima do entorno, em **vermelho de perigo #E0303A**, indicando para onde o inimigo ataca.
- **Construção (R10) e montagem (R11):** planos grandes, detalhe só onde há função, luz de recorte numa direção só; a peça é aprovada como entra no jogo.

**Paleta aprovada na UM00** (01/12/2026; valores exatos em `colaboracao/entregas/UM00/ENTREGA.md`): vazio e névoa #07060F / #120E24 / #2A1B4D; rocha-vazio #1A1730 / #2C2650 / #4A3F7A; Ponte de Sombra #1C1538 (corpo) com trama #3B2B70; membrana #8B5CF6 em transparência; aço congelado do Hélix #3A4A5E / #5B6B80 com recorte parado #9FD8FF; Verdâmia à deriva #18353B / #2B565B / #508487; Nivária à deriva #202B45 / #394C67 / #637894. **Cores de função** (cada uma com um só significado): **borda de apoio #B98CFF**, uma linha fina em **toda** superfície onde se pousa, **inclusive no teto** (o Espectro anda invertido); **luz que causa dano #FFE9A8 com halo #FFD27A**, só nas fontes e nos feixes, nunca espalhada pelo cenário (o dourado é perigo e nada mais); perigo dos inimigos **#E0303A**; destino Umbra e fraturas **#9D6BFF**; marca do Traje Âncora **#39E6FF** (só Daymon e Espectro); rachadura do Eco na luta final **#C04BFF**.

- **ID:** UM59
- **Arquivo(s):** `UM59_ambiente.png`
- **Finalidade no jogo:** partículas e efeitos do lugar: **poeira que sobe**, fios de fratura que piscam, névoa lenta, faísca parada do Instante.
- **Ficha aprovada de referência:** UM00 aprovada (`colaboracao/entregas/UM00/`)
- **Escala:** partículas de 8–40 px de jogo (entregue a 2×)
- **Orientação:** —
- **Âncora e pivô:** centro
- **Estados e quadros:** poeira 4 · fio 4 · névoa 4 · faísca parada 4
- **Dimensões e grade:** 4 fileiras de 4 células de 256 × 256 px
- **Fundo:** transparente (PNG RGBA), sem sombra projetada e sem texto.
- **Antes de apresentar, confira:** cada quadro com a mesma escala e o mesmo ponto de apoio; nada cortado na borda da célula; a sequência lida em loop (quando for loop) sem salto; a mesma peça reduzida a ~91 px de Daymon continua legível sobre a faixa de cena de pior contraste da UM00.
- **Entrega:** apresente ao João Marcelo e **só suba depois da aprovação explícita dele**. Coloque os PNGs em `colaboracao/entregas/UM59/` com um `ENTREGA.md` (lista de quadros, âncoras medidas em pixels, cores por material, a tabela da DA-02 com meta e resultado, confirmação da aprovação, SHA-256 de cada PNG e o que não conseguiu cumprir). Atualize a linha UM59 do `colaboracao/STATUS.md` para `ENTREGUE` e faça o commit com prefixo `[arte]`.
````

---

## UM60: Pontes de Sombra (células)

````markdown
**[UM60] Pontes de Sombra (células)**

Você é o diretor de arte do Warp Fracture. Siga a DA-01 (`colaboracao/entregas/00_padrao_visual/PADRAO_VISUAL_OFICIAL.md`), a régua **DA-02** (`DA-02_CONSISTENCIA.md`), a receita de cena **DA-03** (`DA-03_RECEITA_DE_CENA.md`) e a assinatura de estilo **DA-04** (`DA-04_ASSINATURA_DE_ESTILO.md`), todas na mesma pasta. Elas prevalecem sobre este pedido. Esta é uma peça de **produção**: vai direto para o jogo, então o desenho, as cores e o acabamento são os da ficha aprovada indicada abaixo, com bordas suaves e pintadas como a ficha oficial do Daymon (nada de polígono serrilhado nem pixel art). Use as **âncoras, cotas e hex medidos no ENTREGA.md da ficha aprovada**; se este pedido e a ficha divergirem num número, vale a ficha e você avisa no ENTREGA.md.

**Umbra (Fase 4, último universo):** o avesso do tecido da realidade, o espaço entre os universos por onde as fraturas passam. Não há sol: só um vazio violeta-escuro com ilhas de rocha negra flutuando e **pedaços de outros mundos** que caíram pelas fraturas (um cogumelo de Verdâmia, uma esteira do Deserto, uma estação de Nivária, um corredor do Hélix). **A luz ali é estrangeira e queima**: lâmpadas e faróis são o perigo, a sombra é o abrigo. A poeira do ambiente **sobe** em vez de cair. Zonas: **Margem do Vazio**, **Jardim de Faróis**, **O Instante** (a explosão do Hélix congelada no ar: destroços suspensos em volta do ponto zero) e **Coração de Umbra** (o ponto zero, onde está o 4º fragmento). Tom: estranhamento e medo controlado; no Instante, culpa. Roteiro: `docs/fases/umbra_final/roteiro_fase4_e_final.md` (branch `dev/fase-final`).

Régua DA-02 (resumo):
- **Escala (R1):** D = 400 px = altura do Daymon; no jogo o Daymon tem ~91 px (fator 0,2275), sempre em escala uniforme. Inimigos terrestres 0,55–1,00 D; voadores com A ≥ 0,55 D ou L ≥ 0,70 D; chefes 2,5–3,5 D; interativos 0,5–1,5 D.
- **Contorno (R3, R9):** em personagens e inimigos, traço escuro em no máximo 50% do perímetro externo, cedendo à luz de recorte; objetos inertes podem fechar a borda com traço fino. Só as amostras frias `#101923`, `#1D2A3C`, `#253045`, `#302389`, `#372E4C`, nunca preto. Espessura mediana ≤ 4 px e P90 ≤ 6 px na escala D = 400.
- **Tons e saturação (R4, R5):** 2–3 tons por material dominante, 1 em detalhes; até 12 cores efetivas por figura; volume por planos chapados, sem textura espalhada nem degradê; S médio 0,20–0,55; S > 0,80 em até 10% da área sólida, só em energia e perigo.
- **Cena (R6):** fundo jogável com luma média ≤ 0,20; figura com ≥ 0,10 de diferença de luma em ⅔ do contorno. **Em Umbra a luz é o perigo:** os halos dourados das luzes só aparecem nas próprias fontes e nos feixes, nunca espalhados pelo cenário.
- **Foco dos inimigos (R7):** região focal de 4–10% da silhueta, ≥ 0,20 de luma acima do entorno, em **vermelho de perigo #E0303A**, indicando para onde o inimigo ataca.
- **Construção (R10) e montagem (R11):** planos grandes, detalhe só onde há função, luz de recorte numa direção só; a peça é aprovada como entra no jogo.

**Paleta aprovada na UM00** (01/12/2026; valores exatos em `colaboracao/entregas/UM00/ENTREGA.md`): vazio e névoa #07060F / #120E24 / #2A1B4D; rocha-vazio #1A1730 / #2C2650 / #4A3F7A; Ponte de Sombra #1C1538 (corpo) com trama #3B2B70; membrana #8B5CF6 em transparência; aço congelado do Hélix #3A4A5E / #5B6B80 com recorte parado #9FD8FF; Verdâmia à deriva #18353B / #2B565B / #508487; Nivária à deriva #202B45 / #394C67 / #637894. **Cores de função** (cada uma com um só significado): **borda de apoio #B98CFF**, uma linha fina em **toda** superfície onde se pousa, **inclusive no teto** (o Espectro anda invertido); **luz que causa dano #FFE9A8 com halo #FFD27A**, só nas fontes e nos feixes, nunca espalhada pelo cenário (o dourado é perigo e nada mais); perigo dos inimigos **#E0303A**; destino Umbra e fraturas **#9D6BFF**; marca do Traje Âncora **#39E6FF** (só Daymon e Espectro); rachadura do Eco na luta final **#C04BFF**.

- **ID:** UM60
- **Arquivo(s):** `UM60_ponte.png`
- **Finalidade no jogo:** faixas de tecido do vazio sólidas só onde a luz não bate, em **células de 24 px de jogo**: o jogo troca cada célula entre sólida, aviso e iluminada.
- **Ficha aprovada de referência:** UM04 aprovada (`colaboracao/entregas/UM04/`)
- **Escala:** célula de 24 × 22 px de jogo; entregue a 4× (96 × 88 px por célula)
- **Orientação:** horizontal
- **Âncora e pivô:** topo da célula (linha de apoio) marcado
- **Estados e quadros:** sólida 1 (+ variação 2) · aviso 2 (pisca) · iluminada 2 · formar 4 · abrir 4 · ponta esquerda e direita (sólidas)
- **Dimensões e grade:** células de 96 × 88 px numa folha de 8 × 3
- **Fundo:** transparente (PNG RGBA), sem sombra projetada e sem texto.
- **Antes de apresentar, confira:** células vizinhas se emendam sem costura; sólida e iluminada se distinguem em cinza; cada quadro com a mesma escala e o mesmo ponto de apoio; nada cortado na borda da célula; a sequência lida em loop (quando for loop) sem salto; a mesma peça reduzida a ~91 px de Daymon continua legível sobre a faixa de cena de pior contraste da UM00.
- **Entrega:** apresente ao João Marcelo e **só suba depois da aprovação explícita dele**. Coloque os PNGs em `colaboracao/entregas/UM60/` com um `ENTREGA.md` (lista de quadros, âncoras medidas em pixels, cores por material, a tabela da DA-02 com meta e resultado, confirmação da aprovação, SHA-256 de cada PNG e o que não conseguiu cumprir). Atualize a linha UM60 do `colaboracao/STATUS.md` para `ENTREGUE` e faça o commit com prefixo `[arte]`.
````

---

## UM61: Destroços do Instante (plataformas)

````markdown
**[UM61] Destroços do Instante (plataformas)**

Você é o diretor de arte do Warp Fracture. Siga a DA-01 (`colaboracao/entregas/00_padrao_visual/PADRAO_VISUAL_OFICIAL.md`), a régua **DA-02** (`DA-02_CONSISTENCIA.md`), a receita de cena **DA-03** (`DA-03_RECEITA_DE_CENA.md`) e a assinatura de estilo **DA-04** (`DA-04_ASSINATURA_DE_ESTILO.md`), todas na mesma pasta. Elas prevalecem sobre este pedido. Esta é uma peça de **produção**: vai direto para o jogo, então o desenho, as cores e o acabamento são os da ficha aprovada indicada abaixo, com bordas suaves e pintadas como a ficha oficial do Daymon (nada de polígono serrilhado nem pixel art). Use as **âncoras, cotas e hex medidos no ENTREGA.md da ficha aprovada**; se este pedido e a ficha divergirem num número, vale a ficha e você avisa no ENTREGA.md.

**Umbra (Fase 4, último universo):** o avesso do tecido da realidade, o espaço entre os universos por onde as fraturas passam. Não há sol: só um vazio violeta-escuro com ilhas de rocha negra flutuando e **pedaços de outros mundos** que caíram pelas fraturas (um cogumelo de Verdâmia, uma esteira do Deserto, uma estação de Nivária, um corredor do Hélix). **A luz ali é estrangeira e queima**: lâmpadas e faróis são o perigo, a sombra é o abrigo. A poeira do ambiente **sobe** em vez de cair. Zonas: **Margem do Vazio**, **Jardim de Faróis**, **O Instante** (a explosão do Hélix congelada no ar: destroços suspensos em volta do ponto zero) e **Coração de Umbra** (o ponto zero, onde está o 4º fragmento). Tom: estranhamento e medo controlado; no Instante, culpa. Roteiro: `docs/fases/umbra_final/roteiro_fase4_e_final.md` (branch `dev/fase-final`).

Régua DA-02 (resumo):
- **Escala (R1):** D = 400 px = altura do Daymon; no jogo o Daymon tem ~91 px (fator 0,2275), sempre em escala uniforme. Inimigos terrestres 0,55–1,00 D; voadores com A ≥ 0,55 D ou L ≥ 0,70 D; chefes 2,5–3,5 D; interativos 0,5–1,5 D.
- **Contorno (R3, R9):** em personagens e inimigos, traço escuro em no máximo 50% do perímetro externo, cedendo à luz de recorte; objetos inertes podem fechar a borda com traço fino. Só as amostras frias `#101923`, `#1D2A3C`, `#253045`, `#302389`, `#372E4C`, nunca preto. Espessura mediana ≤ 4 px e P90 ≤ 6 px na escala D = 400.
- **Tons e saturação (R4, R5):** 2–3 tons por material dominante, 1 em detalhes; até 12 cores efetivas por figura; volume por planos chapados, sem textura espalhada nem degradê; S médio 0,20–0,55; S > 0,80 em até 10% da área sólida, só em energia e perigo.
- **Cena (R6):** fundo jogável com luma média ≤ 0,20; figura com ≥ 0,10 de diferença de luma em ⅔ do contorno. **Em Umbra a luz é o perigo:** os halos dourados das luzes só aparecem nas próprias fontes e nos feixes, nunca espalhados pelo cenário.
- **Foco dos inimigos (R7):** região focal de 4–10% da silhueta, ≥ 0,20 de luma acima do entorno, em **vermelho de perigo #E0303A**, indicando para onde o inimigo ataca.
- **Construção (R10) e montagem (R11):** planos grandes, detalhe só onde há função, luz de recorte numa direção só; a peça é aprovada como entra no jogo.

**Paleta aprovada na UM00** (01/12/2026; valores exatos em `colaboracao/entregas/UM00/ENTREGA.md`): vazio e névoa #07060F / #120E24 / #2A1B4D; rocha-vazio #1A1730 / #2C2650 / #4A3F7A; Ponte de Sombra #1C1538 (corpo) com trama #3B2B70; membrana #8B5CF6 em transparência; aço congelado do Hélix #3A4A5E / #5B6B80 com recorte parado #9FD8FF; Verdâmia à deriva #18353B / #2B565B / #508487; Nivária à deriva #202B45 / #394C67 / #637894. **Cores de função** (cada uma com um só significado): **borda de apoio #B98CFF**, uma linha fina em **toda** superfície onde se pousa, **inclusive no teto** (o Espectro anda invertido); **luz que causa dano #FFE9A8 com halo #FFD27A**, só nas fontes e nos feixes, nunca espalhada pelo cenário (o dourado é perigo e nada mais); perigo dos inimigos **#E0303A**; destino Umbra e fraturas **#9D6BFF**; marca do Traje Âncora **#39E6FF** (só Daymon e Espectro); rachadura do Eco na luta final **#C04BFF**.

- **ID:** UM61
- **Arquivo(s):** `UM61_destrocos.png`
- **Finalidade no jogo:** os destroços da explosão que andam pela trajetória quando o tempo anda (Relógio e Ponteiro): são plataformas.
- **Ficha aprovada de referência:** UM04 aprovada (`colaboracao/entregas/UM04/`)
- **Escala:** de 90 × 24 px a 300 × 60 px de jogo; entregue a 4×
- **Orientação:** lateral, com o rastro de movimento congelado **separado** (o jogo o estica na direção da trajetória)
- **Âncora e pivô:** o topo plano de cada destroço (linha de apoio) e o centro
- **Estados e quadros:** 6 destroços (bancada, pedaço de parede com painel, monitor, tubo, porta de emergência, laje) × 2 estados (parado; andando, com a borda de luz mais forte) + 1 rastro repetível
- **Dimensões e grade:** células de 1.280 × 320 px
- **Fundo:** transparente (PNG RGBA), sem sombra projetada e sem texto.
- **Antes de apresentar, confira:** cada quadro com a mesma escala e o mesmo ponto de apoio; nada cortado na borda da célula; a sequência lida em loop (quando for loop) sem salto; a mesma peça reduzida a ~91 px de Daymon continua legível sobre a faixa de cena de pior contraste da UM00.
- **Entrega:** apresente ao João Marcelo e **só suba depois da aprovação explícita dele**. Coloque os PNGs em `colaboracao/entregas/UM61/` com um `ENTREGA.md` (lista de quadros, âncoras medidas em pixels, cores por material, a tabela da DA-02 com meta e resultado, confirmação da aprovação, SHA-256 de cada PNG e o que não conseguiu cumprir). Atualize a linha UM61 do `colaboracao/STATUS.md` para `ENTREGUE` e faça o commit com prefixo `[arte]`.
````

---

## UM62: Farol: torre e feixe

````markdown
**[UM62] Farol: torre e feixe**

Você é o diretor de arte do Warp Fracture. Siga a DA-01 (`colaboracao/entregas/00_padrao_visual/PADRAO_VISUAL_OFICIAL.md`), a régua **DA-02** (`DA-02_CONSISTENCIA.md`), a receita de cena **DA-03** (`DA-03_RECEITA_DE_CENA.md`) e a assinatura de estilo **DA-04** (`DA-04_ASSINATURA_DE_ESTILO.md`), todas na mesma pasta. Elas prevalecem sobre este pedido. Esta é uma peça de **produção**: vai direto para o jogo, então o desenho, as cores e o acabamento são os da ficha aprovada indicada abaixo, com bordas suaves e pintadas como a ficha oficial do Daymon (nada de polígono serrilhado nem pixel art). Use as **âncoras, cotas e hex medidos no ENTREGA.md da ficha aprovada**; se este pedido e a ficha divergirem num número, vale a ficha e você avisa no ENTREGA.md.

**Umbra (Fase 4, último universo):** o avesso do tecido da realidade, o espaço entre os universos por onde as fraturas passam. Não há sol: só um vazio violeta-escuro com ilhas de rocha negra flutuando e **pedaços de outros mundos** que caíram pelas fraturas (um cogumelo de Verdâmia, uma esteira do Deserto, uma estação de Nivária, um corredor do Hélix). **A luz ali é estrangeira e queima**: lâmpadas e faróis são o perigo, a sombra é o abrigo. A poeira do ambiente **sobe** em vez de cair. Zonas: **Margem do Vazio**, **Jardim de Faróis**, **O Instante** (a explosão do Hélix congelada no ar: destroços suspensos em volta do ponto zero) e **Coração de Umbra** (o ponto zero, onde está o 4º fragmento). Tom: estranhamento e medo controlado; no Instante, culpa. Roteiro: `docs/fases/umbra_final/roteiro_fase4_e_final.md` (branch `dev/fase-final`).

Régua DA-02 (resumo):
- **Escala (R1):** D = 400 px = altura do Daymon; no jogo o Daymon tem ~91 px (fator 0,2275), sempre em escala uniforme. Inimigos terrestres 0,55–1,00 D; voadores com A ≥ 0,55 D ou L ≥ 0,70 D; chefes 2,5–3,5 D; interativos 0,5–1,5 D.
- **Contorno (R3, R9):** em personagens e inimigos, traço escuro em no máximo 50% do perímetro externo, cedendo à luz de recorte; objetos inertes podem fechar a borda com traço fino. Só as amostras frias `#101923`, `#1D2A3C`, `#253045`, `#302389`, `#372E4C`, nunca preto. Espessura mediana ≤ 4 px e P90 ≤ 6 px na escala D = 400.
- **Tons e saturação (R4, R5):** 2–3 tons por material dominante, 1 em detalhes; até 12 cores efetivas por figura; volume por planos chapados, sem textura espalhada nem degradê; S médio 0,20–0,55; S > 0,80 em até 10% da área sólida, só em energia e perigo.
- **Cena (R6):** fundo jogável com luma média ≤ 0,20; figura com ≥ 0,10 de diferença de luma em ⅔ do contorno. **Em Umbra a luz é o perigo:** os halos dourados das luzes só aparecem nas próprias fontes e nos feixes, nunca espalhados pelo cenário.
- **Foco dos inimigos (R7):** região focal de 4–10% da silhueta, ≥ 0,20 de luma acima do entorno, em **vermelho de perigo #E0303A**, indicando para onde o inimigo ataca.
- **Construção (R10) e montagem (R11):** planos grandes, detalhe só onde há função, luz de recorte numa direção só; a peça é aprovada como entra no jogo.

**Paleta aprovada na UM00** (01/12/2026; valores exatos em `colaboracao/entregas/UM00/ENTREGA.md`): vazio e névoa #07060F / #120E24 / #2A1B4D; rocha-vazio #1A1730 / #2C2650 / #4A3F7A; Ponte de Sombra #1C1538 (corpo) com trama #3B2B70; membrana #8B5CF6 em transparência; aço congelado do Hélix #3A4A5E / #5B6B80 com recorte parado #9FD8FF; Verdâmia à deriva #18353B / #2B565B / #508487; Nivária à deriva #202B45 / #394C67 / #637894. **Cores de função** (cada uma com um só significado): **borda de apoio #B98CFF**, uma linha fina em **toda** superfície onde se pousa, **inclusive no teto** (o Espectro anda invertido); **luz que causa dano #FFE9A8 com halo #FFD27A**, só nas fontes e nos feixes, nunca espalhada pelo cenário (o dourado é perigo e nada mais); perigo dos inimigos **#E0303A**; destino Umbra e fraturas **#9D6BFF**; marca do Traje Âncora **#39E6FF** (só Daymon e Espectro); rachadura do Eco na luta final **#C04BFF**.

- **ID:** UM62
- **Arquivo(s):** `UM62_farol.png`, `UM62_feixe.png`
- **Finalidade no jogo:** o Farol do Jardim: a lente gira (período de 6 a 9 s) e o feixe é cortado por rochas; o jogo gira e recorta o feixe.
- **Ficha aprovada de referência:** UM04 aprovada (`colaboracao/entregas/UM04/`)
- **Escala:** torre ~2,5 D; feixe entregue a 1/2 da escala D, com 900 px de jogo de comprimento
- **Orientação:** feixe apontando para a direita, com a origem na borda esquerda
- **Âncora e pivô:** torre: base e **centro da lente**; feixe: a origem
- **Estados e quadros:** torre 1 + lente 8 (gira, loop) · feixe 4 (loop)
- **Dimensões e grade:** torre 1.024 × 1.280; lente 8 × 256 × 256; feixe 4 × 2.048 × 512
- **Fundo:** transparente (PNG RGBA), sem sombra projetada e sem texto.
- **Antes de apresentar, confira:** cada quadro com a mesma escala e o mesmo ponto de apoio; nada cortado na borda da célula; a sequência lida em loop (quando for loop) sem salto; a mesma peça reduzida a ~91 px de Daymon continua legível sobre a faixa de cena de pior contraste da UM00.
- **Entrega:** apresente ao João Marcelo e **só suba depois da aprovação explícita dele**. Coloque os PNGs em `colaboracao/entregas/UM62/` com um `ENTREGA.md` (lista de quadros, âncoras medidas em pixels, cores por material, a tabela da DA-02 com meta e resultado, confirmação da aprovação, SHA-256 de cada PNG e o que não conseguiu cumprir). Atualize a linha UM62 do `colaboracao/STATUS.md` para `ENTREGUE` e faça o commit com prefixo `[arte]`.
````

---

## UM63: Membrana e Rasgo (animados)

````markdown
**[UM63] Membrana e Rasgo (animados)**

Você é o diretor de arte do Warp Fracture. Siga a DA-01 (`colaboracao/entregas/00_padrao_visual/PADRAO_VISUAL_OFICIAL.md`), a régua **DA-02** (`DA-02_CONSISTENCIA.md`), a receita de cena **DA-03** (`DA-03_RECEITA_DE_CENA.md`) e a assinatura de estilo **DA-04** (`DA-04_ASSINATURA_DE_ESTILO.md`), todas na mesma pasta. Elas prevalecem sobre este pedido. Esta é uma peça de **produção**: vai direto para o jogo, então o desenho, as cores e o acabamento são os da ficha aprovada indicada abaixo, com bordas suaves e pintadas como a ficha oficial do Daymon (nada de polígono serrilhado nem pixel art). Use as **âncoras, cotas e hex medidos no ENTREGA.md da ficha aprovada**; se este pedido e a ficha divergirem num número, vale a ficha e você avisa no ENTREGA.md.

**Umbra (Fase 4, último universo):** o avesso do tecido da realidade, o espaço entre os universos por onde as fraturas passam. Não há sol: só um vazio violeta-escuro com ilhas de rocha negra flutuando e **pedaços de outros mundos** que caíram pelas fraturas (um cogumelo de Verdâmia, uma esteira do Deserto, uma estação de Nivária, um corredor do Hélix). **A luz ali é estrangeira e queima**: lâmpadas e faróis são o perigo, a sombra é o abrigo. A poeira do ambiente **sobe** em vez de cair. Zonas: **Margem do Vazio**, **Jardim de Faróis**, **O Instante** (a explosão do Hélix congelada no ar: destroços suspensos em volta do ponto zero) e **Coração de Umbra** (o ponto zero, onde está o 4º fragmento). Tom: estranhamento e medo controlado; no Instante, culpa. Roteiro: `docs/fases/umbra_final/roteiro_fase4_e_final.md` (branch `dev/fase-final`).

Régua DA-02 (resumo):
- **Escala (R1):** D = 400 px = altura do Daymon; no jogo o Daymon tem ~91 px (fator 0,2275), sempre em escala uniforme. Inimigos terrestres 0,55–1,00 D; voadores com A ≥ 0,55 D ou L ≥ 0,70 D; chefes 2,5–3,5 D; interativos 0,5–1,5 D.
- **Contorno (R3, R9):** em personagens e inimigos, traço escuro em no máximo 50% do perímetro externo, cedendo à luz de recorte; objetos inertes podem fechar a borda com traço fino. Só as amostras frias `#101923`, `#1D2A3C`, `#253045`, `#302389`, `#372E4C`, nunca preto. Espessura mediana ≤ 4 px e P90 ≤ 6 px na escala D = 400.
- **Tons e saturação (R4, R5):** 2–3 tons por material dominante, 1 em detalhes; até 12 cores efetivas por figura; volume por planos chapados, sem textura espalhada nem degradê; S médio 0,20–0,55; S > 0,80 em até 10% da área sólida, só em energia e perigo.
- **Cena (R6):** fundo jogável com luma média ≤ 0,20; figura com ≥ 0,10 de diferença de luma em ⅔ do contorno. **Em Umbra a luz é o perigo:** os halos dourados das luzes só aparecem nas próprias fontes e nos feixes, nunca espalhados pelo cenário.
- **Foco dos inimigos (R7):** região focal de 4–10% da silhueta, ≥ 0,20 de luma acima do entorno, em **vermelho de perigo #E0303A**, indicando para onde o inimigo ataca.
- **Construção (R10) e montagem (R11):** planos grandes, detalhe só onde há função, luz de recorte numa direção só; a peça é aprovada como entra no jogo.

**Paleta aprovada na UM00** (01/12/2026; valores exatos em `colaboracao/entregas/UM00/ENTREGA.md`): vazio e névoa #07060F / #120E24 / #2A1B4D; rocha-vazio #1A1730 / #2C2650 / #4A3F7A; Ponte de Sombra #1C1538 (corpo) com trama #3B2B70; membrana #8B5CF6 em transparência; aço congelado do Hélix #3A4A5E / #5B6B80 com recorte parado #9FD8FF; Verdâmia à deriva #18353B / #2B565B / #508487; Nivária à deriva #202B45 / #394C67 / #637894. **Cores de função** (cada uma com um só significado): **borda de apoio #B98CFF**, uma linha fina em **toda** superfície onde se pousa, **inclusive no teto** (o Espectro anda invertido); **luz que causa dano #FFE9A8 com halo #FFD27A**, só nas fontes e nos feixes, nunca espalhada pelo cenário (o dourado é perigo e nada mais); perigo dos inimigos **#E0303A**; destino Umbra e fraturas **#9D6BFF**; marca do Traje Âncora **#39E6FF** (só Daymon e Espectro); rachadura do Eco na luta final **#C04BFF**.

- **ID:** UM63
- **Arquivo(s):** `UM63_membrana.png`
- **Finalidade no jogo:** parede fina de fratura que o Atravessar passa; sempre a mesma em todo o jogo.
- **Ficha aprovada de referência:** UM04 aprovada (`colaboracao/entregas/UM04/`)
- **Escala:** segmentos de 24 × 96 px de jogo, empilháveis na vertical e na horizontal; entregue a 4×
- **Orientação:** vertical (o jogo gira para a horizontal)
- **Âncora e pivô:** centro
- **Estados e quadros:** parada 4 (loop) · ondular ao ser atravessada 6 · ponta de cima e de baixo
- **Dimensões e grade:** células de 96 × 384 px
- **Fundo:** transparente (PNG RGBA), sem sombra projetada e sem texto.
- **Antes de apresentar, confira:** cada quadro com a mesma escala e o mesmo ponto de apoio; nada cortado na borda da célula; a sequência lida em loop (quando for loop) sem salto; a mesma peça reduzida a ~91 px de Daymon continua legível sobre a faixa de cena de pior contraste da UM00.
- **Entrega:** apresente ao João Marcelo e **só suba depois da aprovação explícita dele**. Coloque os PNGs em `colaboracao/entregas/UM63/` com um `ENTREGA.md` (lista de quadros, âncoras medidas em pixels, cores por material, a tabela da DA-02 com meta e resultado, confirmação da aprovação, SHA-256 de cada PNG e o que não conseguiu cumprir). Atualize a linha UM63 do `colaboracao/STATUS.md` para `ENTREGUE` e faça o commit com prefixo `[arte]`.
````

---

## UM70: Objetos de Umbra animados (perigos)

````markdown
**[UM70] Objetos de Umbra animados (perigos)**

Você é o diretor de arte do Warp Fracture. Siga a DA-01 (`colaboracao/entregas/00_padrao_visual/PADRAO_VISUAL_OFICIAL.md`), a régua **DA-02** (`DA-02_CONSISTENCIA.md`), a receita de cena **DA-03** (`DA-03_RECEITA_DE_CENA.md`) e a assinatura de estilo **DA-04** (`DA-04_ASSINATURA_DE_ESTILO.md`), todas na mesma pasta. Elas prevalecem sobre este pedido. Esta é uma peça de **produção**: vai direto para o jogo, então o desenho, as cores e o acabamento são os da ficha aprovada indicada abaixo, com bordas suaves e pintadas como a ficha oficial do Daymon (nada de polígono serrilhado nem pixel art). Use as **âncoras, cotas e hex medidos no ENTREGA.md da ficha aprovada**; se este pedido e a ficha divergirem num número, vale a ficha e você avisa no ENTREGA.md.

**Umbra (Fase 4, último universo):** o avesso do tecido da realidade, o espaço entre os universos por onde as fraturas passam. Não há sol: só um vazio violeta-escuro com ilhas de rocha negra flutuando e **pedaços de outros mundos** que caíram pelas fraturas (um cogumelo de Verdâmia, uma esteira do Deserto, uma estação de Nivária, um corredor do Hélix). **A luz ali é estrangeira e queima**: lâmpadas e faróis são o perigo, a sombra é o abrigo. A poeira do ambiente **sobe** em vez de cair. Zonas: **Margem do Vazio**, **Jardim de Faróis**, **O Instante** (a explosão do Hélix congelada no ar: destroços suspensos em volta do ponto zero) e **Coração de Umbra** (o ponto zero, onde está o 4º fragmento). Tom: estranhamento e medo controlado; no Instante, culpa. Roteiro: `docs/fases/umbra_final/roteiro_fase4_e_final.md` (branch `dev/fase-final`).

Régua DA-02 (resumo):
- **Escala (R1):** D = 400 px = altura do Daymon; no jogo o Daymon tem ~91 px (fator 0,2275), sempre em escala uniforme. Inimigos terrestres 0,55–1,00 D; voadores com A ≥ 0,55 D ou L ≥ 0,70 D; chefes 2,5–3,5 D; interativos 0,5–1,5 D.
- **Contorno (R3, R9):** em personagens e inimigos, traço escuro em no máximo 50% do perímetro externo, cedendo à luz de recorte; objetos inertes podem fechar a borda com traço fino. Só as amostras frias `#101923`, `#1D2A3C`, `#253045`, `#302389`, `#372E4C`, nunca preto. Espessura mediana ≤ 4 px e P90 ≤ 6 px na escala D = 400.
- **Tons e saturação (R4, R5):** 2–3 tons por material dominante, 1 em detalhes; até 12 cores efetivas por figura; volume por planos chapados, sem textura espalhada nem degradê; S médio 0,20–0,55; S > 0,80 em até 10% da área sólida, só em energia e perigo.
- **Cena (R6):** fundo jogável com luma média ≤ 0,20; figura com ≥ 0,10 de diferença de luma em ⅔ do contorno. **Em Umbra a luz é o perigo:** os halos dourados das luzes só aparecem nas próprias fontes e nos feixes, nunca espalhados pelo cenário.
- **Foco dos inimigos (R7):** região focal de 4–10% da silhueta, ≥ 0,20 de luma acima do entorno, em **vermelho de perigo #E0303A**, indicando para onde o inimigo ataca.
- **Construção (R10) e montagem (R11):** planos grandes, detalhe só onde há função, luz de recorte numa direção só; a peça é aprovada como entra no jogo.

**Paleta aprovada na UM00** (01/12/2026; valores exatos em `colaboracao/entregas/UM00/ENTREGA.md`): vazio e névoa #07060F / #120E24 / #2A1B4D; rocha-vazio #1A1730 / #2C2650 / #4A3F7A; Ponte de Sombra #1C1538 (corpo) com trama #3B2B70; membrana #8B5CF6 em transparência; aço congelado do Hélix #3A4A5E / #5B6B80 com recorte parado #9FD8FF; Verdâmia à deriva #18353B / #2B565B / #508487; Nivária à deriva #202B45 / #394C67 / #637894. **Cores de função** (cada uma com um só significado): **borda de apoio #B98CFF**, uma linha fina em **toda** superfície onde se pousa, **inclusive no teto** (o Espectro anda invertido); **luz que causa dano #FFE9A8 com halo #FFD27A**, só nas fontes e nos feixes, nunca espalhada pelo cenário (o dourado é perigo e nada mais); perigo dos inimigos **#E0303A**; destino Umbra e fraturas **#9D6BFF**; marca do Traje Âncora **#39E6FF** (só Daymon e Espectro); rachadura do Eco na luta final **#C04BFF**.

- **ID:** UM70
- **Arquivo(s):** `UM70_lampada.png`, `UM70_onda.png`
- **Finalidade no jogo:** Lâmpada de Fase (acende, apaga drenada por 6 s, pisca 1 s antes de voltar; a luz é desenhada por código a partir da fonte) e a onda de choque do Instante (frente vertical que atravessa a tela).
- **Ficha aprovada de referência:** UM04 aprovada (`colaboracao/entregas/UM04/`)
- **Escala:** lâmpada ~0,4 D com o suporte; onda com 720 px de jogo de altura (entregue a 2×)
- **Orientação:** lateral
- **Âncora e pivô:** lâmpada: ponto de fixação e **centro da luz**; onda: a frente (borda direita) no meio da altura
- **Estados e quadros:** lâmpada: acesa 4 (loop) · apagar 4 · apagada 1 · piscar 4 · acender 3 · onda: 6 (loop)
- **Dimensões e grade:** lâmpada: células de 384 × 512; onda: 6 × 512 × 1.440
- **Fundo:** transparente (PNG RGBA), sem sombra projetada e sem texto.
- **Antes de apresentar, confira:** cada quadro com a mesma escala e o mesmo ponto de apoio; nada cortado na borda da célula; a sequência lida em loop (quando for loop) sem salto; a mesma peça reduzida a ~91 px de Daymon continua legível sobre a faixa de cena de pior contraste da UM00.
- **Entrega:** apresente ao João Marcelo e **só suba depois da aprovação explícita dele**. Coloque os PNGs em `colaboracao/entregas/UM70/` com um `ENTREGA.md` (lista de quadros, âncoras medidas em pixels, cores por material, a tabela da DA-02 com meta e resultado, confirmação da aprovação, SHA-256 de cada PNG e o que não conseguiu cumprir). Atualize a linha UM70 do `colaboracao/STATUS.md` para `ENTREGUE` e faça o commit com prefixo `[arte]`.
````

---

## UM71: Objetos de Umbra animados (interação e coletáveis)

````markdown
**[UM71] Objetos de Umbra animados (interação e coletáveis)**

Você é o diretor de arte do Warp Fracture. Siga a DA-01 (`colaboracao/entregas/00_padrao_visual/PADRAO_VISUAL_OFICIAL.md`), a régua **DA-02** (`DA-02_CONSISTENCIA.md`), a receita de cena **DA-03** (`DA-03_RECEITA_DE_CENA.md`) e a assinatura de estilo **DA-04** (`DA-04_ASSINATURA_DE_ESTILO.md`), todas na mesma pasta. Elas prevalecem sobre este pedido. Esta é uma peça de **produção**: vai direto para o jogo, então o desenho, as cores e o acabamento são os da ficha aprovada indicada abaixo, com bordas suaves e pintadas como a ficha oficial do Daymon (nada de polígono serrilhado nem pixel art). Use as **âncoras, cotas e hex medidos no ENTREGA.md da ficha aprovada**; se este pedido e a ficha divergirem num número, vale a ficha e você avisa no ENTREGA.md.

**Umbra (Fase 4, último universo):** o avesso do tecido da realidade, o espaço entre os universos por onde as fraturas passam. Não há sol: só um vazio violeta-escuro com ilhas de rocha negra flutuando e **pedaços de outros mundos** que caíram pelas fraturas (um cogumelo de Verdâmia, uma esteira do Deserto, uma estação de Nivária, um corredor do Hélix). **A luz ali é estrangeira e queima**: lâmpadas e faróis são o perigo, a sombra é o abrigo. A poeira do ambiente **sobe** em vez de cair. Zonas: **Margem do Vazio**, **Jardim de Faróis**, **O Instante** (a explosão do Hélix congelada no ar: destroços suspensos em volta do ponto zero) e **Coração de Umbra** (o ponto zero, onde está o 4º fragmento). Tom: estranhamento e medo controlado; no Instante, culpa. Roteiro: `docs/fases/umbra_final/roteiro_fase4_e_final.md` (branch `dev/fase-final`).

Régua DA-02 (resumo):
- **Escala (R1):** D = 400 px = altura do Daymon; no jogo o Daymon tem ~91 px (fator 0,2275), sempre em escala uniforme. Inimigos terrestres 0,55–1,00 D; voadores com A ≥ 0,55 D ou L ≥ 0,70 D; chefes 2,5–3,5 D; interativos 0,5–1,5 D.
- **Contorno (R3, R9):** em personagens e inimigos, traço escuro em no máximo 50% do perímetro externo, cedendo à luz de recorte; objetos inertes podem fechar a borda com traço fino. Só as amostras frias `#101923`, `#1D2A3C`, `#253045`, `#302389`, `#372E4C`, nunca preto. Espessura mediana ≤ 4 px e P90 ≤ 6 px na escala D = 400.
- **Tons e saturação (R4, R5):** 2–3 tons por material dominante, 1 em detalhes; até 12 cores efetivas por figura; volume por planos chapados, sem textura espalhada nem degradê; S médio 0,20–0,55; S > 0,80 em até 10% da área sólida, só em energia e perigo.
- **Cena (R6):** fundo jogável com luma média ≤ 0,20; figura com ≥ 0,10 de diferença de luma em ⅔ do contorno. **Em Umbra a luz é o perigo:** os halos dourados das luzes só aparecem nas próprias fontes e nos feixes, nunca espalhados pelo cenário.
- **Foco dos inimigos (R7):** região focal de 4–10% da silhueta, ≥ 0,20 de luma acima do entorno, em **vermelho de perigo #E0303A**, indicando para onde o inimigo ataca.
- **Construção (R10) e montagem (R11):** planos grandes, detalhe só onde há função, luz de recorte numa direção só; a peça é aprovada como entra no jogo.

**Paleta aprovada na UM00** (01/12/2026; valores exatos em `colaboracao/entregas/UM00/ENTREGA.md`): vazio e névoa #07060F / #120E24 / #2A1B4D; rocha-vazio #1A1730 / #2C2650 / #4A3F7A; Ponte de Sombra #1C1538 (corpo) com trama #3B2B70; membrana #8B5CF6 em transparência; aço congelado do Hélix #3A4A5E / #5B6B80 com recorte parado #9FD8FF; Verdâmia à deriva #18353B / #2B565B / #508487; Nivária à deriva #202B45 / #394C67 / #637894. **Cores de função** (cada uma com um só significado): **borda de apoio #B98CFF**, uma linha fina em **toda** superfície onde se pousa, **inclusive no teto** (o Espectro anda invertido); **luz que causa dano #FFE9A8 com halo #FFD27A**, só nas fontes e nos feixes, nunca espalhada pelo cenário (o dourado é perigo e nada mais); perigo dos inimigos **#E0303A**; destino Umbra e fraturas **#9D6BFF**; marca do Traje Âncora **#39E6FF** (só Daymon e Espectro); rachadura do Eco na luta final **#C04BFF**.

- **ID:** UM71
- **Arquivo(s):** `UM71_lanterna.png`, `UM71_espelho.png`, `UM71_relogio.png`, `UM71_ponteiro.png`, `UM71_coletaveis.png`
- **Finalidade no jogo:** Lanterna Negra (checkpoint), Espelho de Fase (gravar 5 s / reproduzir), Relógio do Instante (terminal), Ponteiro (item), Núcleo de Integridade, Registro e Célula na versão de Umbra.
- **Ficha aprovada de referência:** UM04 aprovada (`colaboracao/entregas/UM04/`)
- **Escala:** lanterna ~0,9 D; espelho 1,2 D de largura; relógio ~1,0 D; ponteiro ~0,3 D; coletáveis como os de Verdâmia
- **Orientação:** lateral
- **Âncora e pivô:** base de cada objeto; centro dos coletáveis
- **Estados e quadros:** lanterna: apagada 1 · acender 6 · acesa 6 (loop, o halo escuro respira) · espelho: parado 1 · gravando 6 (loop, com contagem de 5 marcas) · reproduzindo 6 (loop) · relógio: parado 1 · em uso 6 (o ponteiro gira) · ponteiro: 6 (loop) · núcleo 6 · registro 4 · célula 6
- **Dimensões e grade:** células de 512 × 512 px, uma fileira por objeto
- **Fundo:** transparente (PNG RGBA), sem sombra projetada e sem texto.
- **Antes de apresentar, confira:** cada quadro com a mesma escala e o mesmo ponto de apoio; nada cortado na borda da célula; a sequência lida em loop (quando for loop) sem salto; a mesma peça reduzida a ~91 px de Daymon continua legível sobre a faixa de cena de pior contraste da UM00.
- **Entrega:** apresente ao João Marcelo e **só suba depois da aprovação explícita dele**. Coloque os PNGs em `colaboracao/entregas/UM71/` com um `ENTREGA.md` (lista de quadros, âncoras medidas em pixels, cores por material, a tabela da DA-02 com meta e resultado, confirmação da aprovação, SHA-256 de cada PNG e o que não conseguiu cumprir). Atualize a linha UM71 do `colaboracao/STATUS.md` para `ENTREGUE` e faça o commit com prefixo `[arte]`.
````

---

## UM72: Fragmento 4 e a esfera de silêncio

````markdown
**[UM72] Fragmento 4 e a esfera de silêncio**

Você é o diretor de arte do Warp Fracture. Siga a DA-01 (`colaboracao/entregas/00_padrao_visual/PADRAO_VISUAL_OFICIAL.md`), a régua **DA-02** (`DA-02_CONSISTENCIA.md`), a receita de cena **DA-03** (`DA-03_RECEITA_DE_CENA.md`) e a assinatura de estilo **DA-04** (`DA-04_ASSINATURA_DE_ESTILO.md`), todas na mesma pasta. Elas prevalecem sobre este pedido. Esta é uma peça de **produção**: vai direto para o jogo, então o desenho, as cores e o acabamento são os da ficha aprovada indicada abaixo, com bordas suaves e pintadas como a ficha oficial do Daymon (nada de polígono serrilhado nem pixel art). Use as **âncoras, cotas e hex medidos no ENTREGA.md da ficha aprovada**; se este pedido e a ficha divergirem num número, vale a ficha e você avisa no ENTREGA.md.

**Umbra (Fase 4, último universo):** o avesso do tecido da realidade, o espaço entre os universos por onde as fraturas passam. Não há sol: só um vazio violeta-escuro com ilhas de rocha negra flutuando e **pedaços de outros mundos** que caíram pelas fraturas (um cogumelo de Verdâmia, uma esteira do Deserto, uma estação de Nivária, um corredor do Hélix). **A luz ali é estrangeira e queima**: lâmpadas e faróis são o perigo, a sombra é o abrigo. A poeira do ambiente **sobe** em vez de cair. Zonas: **Margem do Vazio**, **Jardim de Faróis**, **O Instante** (a explosão do Hélix congelada no ar: destroços suspensos em volta do ponto zero) e **Coração de Umbra** (o ponto zero, onde está o 4º fragmento). Tom: estranhamento e medo controlado; no Instante, culpa. Roteiro: `docs/fases/umbra_final/roteiro_fase4_e_final.md` (branch `dev/fase-final`).

Régua DA-02 (resumo):
- **Escala (R1):** D = 400 px = altura do Daymon; no jogo o Daymon tem ~91 px (fator 0,2275), sempre em escala uniforme. Inimigos terrestres 0,55–1,00 D; voadores com A ≥ 0,55 D ou L ≥ 0,70 D; chefes 2,5–3,5 D; interativos 0,5–1,5 D.
- **Contorno (R3, R9):** em personagens e inimigos, traço escuro em no máximo 50% do perímetro externo, cedendo à luz de recorte; objetos inertes podem fechar a borda com traço fino. Só as amostras frias `#101923`, `#1D2A3C`, `#253045`, `#302389`, `#372E4C`, nunca preto. Espessura mediana ≤ 4 px e P90 ≤ 6 px na escala D = 400.
- **Tons e saturação (R4, R5):** 2–3 tons por material dominante, 1 em detalhes; até 12 cores efetivas por figura; volume por planos chapados, sem textura espalhada nem degradê; S médio 0,20–0,55; S > 0,80 em até 10% da área sólida, só em energia e perigo.
- **Cena (R6):** fundo jogável com luma média ≤ 0,20; figura com ≥ 0,10 de diferença de luma em ⅔ do contorno. **Em Umbra a luz é o perigo:** os halos dourados das luzes só aparecem nas próprias fontes e nos feixes, nunca espalhados pelo cenário.
- **Foco dos inimigos (R7):** região focal de 4–10% da silhueta, ≥ 0,20 de luma acima do entorno, em **vermelho de perigo #E0303A**, indicando para onde o inimigo ataca.
- **Construção (R10) e montagem (R11):** planos grandes, detalhe só onde há função, luz de recorte numa direção só; a peça é aprovada como entra no jogo.

**Paleta aprovada na UM00** (01/12/2026; valores exatos em `colaboracao/entregas/UM00/ENTREGA.md`): vazio e névoa #07060F / #120E24 / #2A1B4D; rocha-vazio #1A1730 / #2C2650 / #4A3F7A; Ponte de Sombra #1C1538 (corpo) com trama #3B2B70; membrana #8B5CF6 em transparência; aço congelado do Hélix #3A4A5E / #5B6B80 com recorte parado #9FD8FF; Verdâmia à deriva #18353B / #2B565B / #508487; Nivária à deriva #202B45 / #394C67 / #637894. **Cores de função** (cada uma com um só significado): **borda de apoio #B98CFF**, uma linha fina em **toda** superfície onde se pousa, **inclusive no teto** (o Espectro anda invertido); **luz que causa dano #FFE9A8 com halo #FFD27A**, só nas fontes e nos feixes, nunca espalhada pelo cenário (o dourado é perigo e nada mais); perigo dos inimigos **#E0303A**; destino Umbra e fraturas **#9D6BFF**; marca do Traje Âncora **#39E6FF** (só Daymon e Espectro); rachadura do Eco na luta final **#C04BFF**.

- **ID:** UM72
- **Arquivo(s):** `UM72_fragmento.png`, `UM72_esfera.png`
- **Finalidade no jogo:** o 4º fragmento no ponto zero (cena C4: o Eco o arranca) e depois no HUD e no Receptáculo.
- **Ficha aprovada de referência:** UM04 aprovada (`colaboracao/entregas/UM04/`)
- **Escala:** fragmento ~0,35 D; esfera com 300 px de jogo de diâmetro (entregue a 2×)
- **Orientação:** frontal
- **Âncora e pivô:** centro
- **Estados e quadros:** fragmento: girar 8 (loop) · esfera: 6 (loop, quase imóvel) · romper 6 (quando o Eco o arranca)
- **Dimensões e grade:** fragmento 8 × 384 × 384; esfera 12 × 640 × 640
- **Fundo:** transparente (PNG RGBA), sem sombra projetada e sem texto.
- **Antes de apresentar, confira:** cada quadro com a mesma escala e o mesmo ponto de apoio; nada cortado na borda da célula; a sequência lida em loop (quando for loop) sem salto; a mesma peça reduzida a ~91 px de Daymon continua legível sobre a faixa de cena de pior contraste da UM00.
- **Entrega:** apresente ao João Marcelo e **só suba depois da aprovação explícita dele**. Coloque os PNGs em `colaboracao/entregas/UM72/` com um `ENTREGA.md` (lista de quadros, âncoras medidas em pixels, cores por material, a tabela da DA-02 com meta e resultado, confirmação da aprovação, SHA-256 de cada PNG e o que não conseguiu cumprir). Atualize a linha UM72 do `colaboracao/STATUS.md` para `ENTREGUE` e faça o commit com prefixo `[arte]`.
````

---

## UM90: Glifo de Umbra no Arco e ícone de Exposição

````markdown
**[UM90] Glifo de Umbra no Arco e ícone de Exposição**

Você é o diretor de arte do Warp Fracture. Siga a DA-01 (`colaboracao/entregas/00_padrao_visual/PADRAO_VISUAL_OFICIAL.md`), a régua **DA-02** (`DA-02_CONSISTENCIA.md`), a receita de cena **DA-03** (`DA-03_RECEITA_DE_CENA.md`) e a assinatura de estilo **DA-04** (`DA-04_ASSINATURA_DE_ESTILO.md`), todas na mesma pasta. Elas prevalecem sobre este pedido. Esta é uma peça de **produção**: vai direto para o jogo, então o desenho, as cores e o acabamento são os da ficha aprovada indicada abaixo, com bordas suaves e pintadas como a ficha oficial do Daymon (nada de polígono serrilhado nem pixel art). Use as **âncoras, cotas e hex medidos no ENTREGA.md da ficha aprovada**; se este pedido e a ficha divergirem num número, vale a ficha e você avisa no ENTREGA.md.

**Umbra (Fase 4, último universo):** o avesso do tecido da realidade, o espaço entre os universos por onde as fraturas passam. Não há sol: só um vazio violeta-escuro com ilhas de rocha negra flutuando e **pedaços de outros mundos** que caíram pelas fraturas (um cogumelo de Verdâmia, uma esteira do Deserto, uma estação de Nivária, um corredor do Hélix). **A luz ali é estrangeira e queima**: lâmpadas e faróis são o perigo, a sombra é o abrigo. A poeira do ambiente **sobe** em vez de cair. Zonas: **Margem do Vazio**, **Jardim de Faróis**, **O Instante** (a explosão do Hélix congelada no ar: destroços suspensos em volta do ponto zero) e **Coração de Umbra** (o ponto zero, onde está o 4º fragmento). Tom: estranhamento e medo controlado; no Instante, culpa. Roteiro: `docs/fases/umbra_final/roteiro_fase4_e_final.md` (branch `dev/fase-final`).

Régua DA-02 (resumo):
- **Escala (R1):** D = 400 px = altura do Daymon; no jogo o Daymon tem ~91 px (fator 0,2275), sempre em escala uniforme. Inimigos terrestres 0,55–1,00 D; voadores com A ≥ 0,55 D ou L ≥ 0,70 D; chefes 2,5–3,5 D; interativos 0,5–1,5 D.
- **Contorno (R3, R9):** em personagens e inimigos, traço escuro em no máximo 50% do perímetro externo, cedendo à luz de recorte; objetos inertes podem fechar a borda com traço fino. Só as amostras frias `#101923`, `#1D2A3C`, `#253045`, `#302389`, `#372E4C`, nunca preto. Espessura mediana ≤ 4 px e P90 ≤ 6 px na escala D = 400.
- **Tons e saturação (R4, R5):** 2–3 tons por material dominante, 1 em detalhes; até 12 cores efetivas por figura; volume por planos chapados, sem textura espalhada nem degradê; S médio 0,20–0,55; S > 0,80 em até 10% da área sólida, só em energia e perigo.
- **Cena (R6):** fundo jogável com luma média ≤ 0,20; figura com ≥ 0,10 de diferença de luma em ⅔ do contorno. **Em Umbra a luz é o perigo:** os halos dourados das luzes só aparecem nas próprias fontes e nos feixes, nunca espalhados pelo cenário.
- **Foco dos inimigos (R7):** região focal de 4–10% da silhueta, ≥ 0,20 de luma acima do entorno, em **vermelho de perigo #E0303A**, indicando para onde o inimigo ataca.
- **Construção (R10) e montagem (R11):** planos grandes, detalhe só onde há função, luz de recorte numa direção só; a peça é aprovada como entra no jogo.

**Paleta aprovada na UM00** (01/12/2026; valores exatos em `colaboracao/entregas/UM00/ENTREGA.md`): vazio e névoa #07060F / #120E24 / #2A1B4D; rocha-vazio #1A1730 / #2C2650 / #4A3F7A; Ponte de Sombra #1C1538 (corpo) com trama #3B2B70; membrana #8B5CF6 em transparência; aço congelado do Hélix #3A4A5E / #5B6B80 com recorte parado #9FD8FF; Verdâmia à deriva #18353B / #2B565B / #508487; Nivária à deriva #202B45 / #394C67 / #637894. **Cores de função** (cada uma com um só significado): **borda de apoio #B98CFF**, uma linha fina em **toda** superfície onde se pousa, **inclusive no teto** (o Espectro anda invertido); **luz que causa dano #FFE9A8 com halo #FFD27A**, só nas fontes e nos feixes, nunca espalhada pelo cenário (o dourado é perigo e nada mais); perigo dos inimigos **#E0303A**; destino Umbra e fraturas **#9D6BFF**; marca do Traje Âncora **#39E6FF** (só Daymon e Espectro); rachadura do Eco na luta final **#C04BFF**.

- **ID:** UM90
- **Arquivo(s):** `UM90_glifo.png`, `UM90_exposicao.png`
- **Finalidade no jogo:** o glifo do destino Umbra no Arco de Dobra (como os da PT13 e de Nivária) e o ícone da Exposição no HUD (um olho com três pétalas que se enchem de branco).
- **Ficha aprovada de referência:** UM00 aprovada (`colaboracao/entregas/UM00/`)
- **Escala:** glifo numa célula de **192 × 256 px** (a mesma das PT13: o jogo desenha com 140 px de altura); ícone 64 × 64 px
- **Orientação:** frontal
- **Âncora e pivô:** centro
- **Estados e quadros:** glifo: apagado e aceso · ícone: vazio, 1, 2 e 3 pétalas, e piscando (cheio)
- **Dimensões e grade:** glifo 2 × 192 × 256; ícone 5 × 64 × 64
- **Fundo:** transparente (PNG RGBA), sem sombra projetada e sem texto.
- **Desenho:** o glifo de Umbra é uma **onda invertida** (o pico para baixo), o mesmo sinal da calibração do portal.
- **Antes de apresentar, confira:** cada quadro com a mesma escala e o mesmo ponto de apoio; nada cortado na borda da célula; a sequência lida em loop (quando for loop) sem salto; a mesma peça reduzida a ~91 px de Daymon continua legível sobre a faixa de cena de pior contraste da UM00.
- **Entrega:** apresente ao João Marcelo e **só suba depois da aprovação explícita dele**. Coloque os PNGs em `colaboracao/entregas/UM90/` com um `ENTREGA.md` (lista de quadros, âncoras medidas em pixels, cores por material, a tabela da DA-02 com meta e resultado, confirmação da aprovação, SHA-256 de cada PNG e o que não conseguiu cumprir). Atualize a linha UM90 do `colaboracao/STATUS.md` para `ENTREGUE` e faça o commit com prefixo `[arte]`.
````

---
