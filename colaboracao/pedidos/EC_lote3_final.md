# Pedido EC/CC (lote 3): o Eco e a Câmara Central

**Lote 3: a final.** ([roteiro](../../docs/fases/umbra_final/roteiro_fase4_e_final.md), seções 7–9.)
**Estado:** **ABERTO** (UM03 e UM05 aprovadas em 01/12/2026). Ordem sugerida: **EC100 → EC101–EC104 → EC105 → EC106 → CC50–CC55 → CC60 → EC107 → CC70–CC72**. As folhas EC101–EC104 usam a grade das folhas de cada forma de Daymon, e a EC104 usa a UM10: mande a EC104 depois da UM10 aprovada.
**Para:** diretor de arte · **De:** Claude (desenvolvimento) · 01/12/2026

Ordem sugerida: **CC50 → CC51 → CC52 → CC54 → CC53 → EC100 → EC106 → EC101 → EC102 → EC103 → EC104 → EC105 → EC107 → CC55 → CC60 → CC70 → CC71 → CC72**. As formas do Eco (EC101–EC104) usam **a mesma grade das formas de Daymon**, para o jogo trocar a forma sem mexer no rig.

Cada bloco é um prompt completo. Copie **um por vez** e mande o seguinte só depois de aprovar o anterior.

| ID | Peça |
|---|---|
| EC100 | Eco base: folhas da luta final |
| EC101 | Eco-Lince: folha de animação |
| EC102 | Eco-Autômato: folha de animação |
| EC103 | Eco-Yeti: folha de animação |
| EC104 | Eco-Espectro: folha de animação |
| EC105 | Eco no topo do Poço (colosso do Ato III) |
| EC106 | Efeitos da luta final |
| EC107 | Final: A Inversão |
| CC50 | Fundo da Câmara Central |
| CC51 | Máquina de Dobra animada |
| CC52 | Arena: chão e plataformas nas quatro dobras |
| CC53 | Poço da Máquina |
| CC54 | Corredor do Hélix fraturado |
| CC55 | HUD da final: Seletor de Dobra, ciclo e barras |
| CC60 | Daymon nas cenas da Câmara |
| CC70 | Quadros de história de Umbra |
| CC71 | Quadros de história da Inversão |
| CC72 | Epílogo e créditos |

---

## EC100: Eco base: folhas da luta final

````markdown
**[EC100] Eco base: folhas da luta final**

Você é o diretor de arte do Warp Fracture. Siga a DA-01 (`colaboracao/entregas/00_padrao_visual/PADRAO_VISUAL_OFICIAL.md`), a régua **DA-02** (`DA-02_CONSISTENCIA.md`), a receita de cena **DA-03** (`DA-03_RECEITA_DE_CENA.md`) e a assinatura de estilo **DA-04** (`DA-04_ASSINATURA_DE_ESTILO.md`), todas na mesma pasta. Elas prevalecem sobre este pedido. Esta é uma peça de **produção**: vai direto para o jogo, então o desenho, as cores e o acabamento são os da ficha aprovada indicada abaixo, com bordas suaves e pintadas como a ficha oficial do Daymon (nada de polígono serrilhado nem pixel art). Use as **âncoras, cotas e hex medidos no ENTREGA.md da ficha aprovada**; se este pedido e a ficha divergirem num número, vale a ficha e você avisa no ENTREGA.md.

**Final: Câmara Central do Hélix.** Daymon volta ao laboratório com os quatro fragmentos. O Hélix está tomado pelas fraturas: rachaduras roxas atravessam o teto e **ilhas negras de Umbra flutuam dentro dos corredores**. A Câmara é uma sala circular em volta da **Máquina de Dobra** (um anel vertical de ~700 px de jogo com quatro soquetes: Verdâmia lima, Ferrumgrado âmbar, Nivária rosa, Umbra violeta). Ali o jogador enfrenta o **Eco**, a cópia de Daymon que ficou presa em Umbra, trocando livremente entre as cinco formas (humano, Lince-Vagalume, Autômato, Yeti e Espectro). No Ato II a arena **se dobra** em cada universo; no Ato III o jogador sobe pelo **Poço da Máquina**. Tom: clímax, depois alívio e esperança. Roteiro: `docs/fases/umbra_final/roteiro_fase4_e_final.md` (branch `dev/fase-final`).

Régua DA-02 (resumo):
- **Escala (R1):** D = 400 px = altura do Daymon; no jogo o Daymon tem ~91 px (fator 0,2275), sempre em escala uniforme. Inimigos terrestres 0,55–1,00 D; voadores com A ≥ 0,55 D ou L ≥ 0,70 D; chefes 2,5–3,5 D; interativos 0,5–1,5 D.
- **Contorno (R3, R9):** em personagens e inimigos, traço escuro em no máximo 50% do perímetro externo, cedendo à luz de recorte; objetos inertes podem fechar a borda com traço fino. Só as amostras frias `#101923`, `#1D2A3C`, `#253045`, `#302389`, `#372E4C`, nunca preto. Espessura mediana ≤ 4 px e P90 ≤ 6 px na escala D = 400.
- **Tons e saturação (R4, R5):** 2–3 tons por material dominante, 1 em detalhes; até 12 cores efetivas por figura; volume por planos chapados, sem textura espalhada nem degradê; S médio 0,20–0,55; S > 0,80 em até 10% da área sólida, só em energia e perigo.
- **Cena (R6):** fundo jogável com luma média ≤ 0,20; figura com ≥ 0,10 de diferença de luma em ⅔ do contorno. **Em Umbra a luz é o perigo:** os halos dourados das luzes só aparecem nas próprias fontes e nos feixes, nunca espalhados pelo cenário.
- **Foco dos inimigos (R7):** região focal de 4–10% da silhueta, ≥ 0,20 de luma acima do entorno, em **vermelho de perigo #E0303A**, indicando para onde o inimigo ataca.
- **Construção (R10) e montagem (R11):** planos grandes, detalhe só onde há função, luz de recorte numa direção só; a peça é aprovada como entra no jogo.

Paleta da final: o Hélix da Prancha de Elementos (azul-aço #0A1220, #141B26, #1E2A3A, #3A4A5E; luz #E8F4FF; ciano #2EC7E6) com as fraturas roxas mais fortes (#6B2FA8 → #B26CEB) e as ilhas de Umbra (#1A1730 / #2C2650, borda #B98CFF). Cores dos soquetes e das dobras: **Verdâmia lima #A6E05A**, **Ferrumgrado âmbar #F2B24C**, **Nivária rosa #FF8FD0**, **Umbra violeta #9D6BFF**. **O Eco no final** (UM03 aprovada) é roxo-grafite (#1E1430, #2E1F4A, #4A3270) com recorte frio #715C92, olhos e centro #F2E9FF e a rachadura **magenta #C04BFF** (decisão D13); o Daymon e as formas dele mantêm o **ciano #39E6FF**. Os dois nunca dividem a mesma cor de acento. Na Câmara (UM05 aprovada): aço #141B26, luz do Hélix #E8F4FF, fratura #B26CEB, borda de apoio de Umbra #B98CFF.

- **ID:** EC100
- **Arquivo(s):** `EC100_idle.png`, `EC100_flutuar.png`, `EC100_copiar.png`, `EC100_abraco.png`, `EC100_dano.png`, `EC100_grito.png`
- **Finalidade no jogo:** o Eco humanoide nos Atos I e II (entre as formas).
- **Ficha aprovada de referência:** UM03 aprovada (`colaboracao/entregas/UM03/`: ficha do Eco, formas e colosso)
- **Escala:** 1,0 D, como o Daymon (UM03)
- **Orientação:** de perfil, olhando para a **direita** (o jogo espelha)
- **Âncora e pivô:** o apoio dos pés no mesmo lugar de cada célula (x 256, y 496) e o **núcleo** marcado em cada quadro
- **Estados e quadros:** idle 6 (loop; a rachadura magenta pulsa) · flutuar 6 (loop) · **copiar forma** 8 (o corpo se desfaz e refaz: é a transição para qualquer forma; o anel da janela é a EC106) · abraço: aviso 3 + agarrar 4 · dano 2 · grito (fim de ato) 8
- **Dimensões e grade:** uma fileira por animação, células de **512 × 512 px**
- **Fundo:** transparente (PNG RGBA), sem sombra projetada e sem texto.
- **Antes de apresentar, confira:** cada quadro com a mesma escala e o mesmo ponto de apoio; nada cortado na borda da célula; a sequência lida em loop (quando for loop) sem salto; a mesma peça reduzida a ~91 px de Daymon continua legível sobre a faixa de cena de pior contraste da UM05.
- **Entrega:** apresente ao João Marcelo e **só suba depois da aprovação explícita dele**. Coloque os PNGs em `colaboracao/entregas/EC100/` com um `ENTREGA.md` (lista de quadros, âncoras medidas em pixels, cores por material, a tabela da DA-02 com meta e resultado, confirmação da aprovação, SHA-256 de cada PNG e o que não conseguiu cumprir). Atualize a linha EC100 do `colaboracao/STATUS.md` para `ENTREGUE` e faça o commit com prefixo `[arte]`.
````

---

## EC101: Eco-Lince: folha de animação

````markdown
**[EC101] Eco-Lince: folha de animação**

Você é o diretor de arte do Warp Fracture. Siga a DA-01 (`colaboracao/entregas/00_padrao_visual/PADRAO_VISUAL_OFICIAL.md`), a régua **DA-02** (`DA-02_CONSISTENCIA.md`), a receita de cena **DA-03** (`DA-03_RECEITA_DE_CENA.md`) e a assinatura de estilo **DA-04** (`DA-04_ASSINATURA_DE_ESTILO.md`), todas na mesma pasta. Elas prevalecem sobre este pedido. Esta é uma peça de **produção**: vai direto para o jogo, então o desenho, as cores e o acabamento são os da ficha aprovada indicada abaixo, com bordas suaves e pintadas como a ficha oficial do Daymon (nada de polígono serrilhado nem pixel art). Use as **âncoras, cotas e hex medidos no ENTREGA.md da ficha aprovada**; se este pedido e a ficha divergirem num número, vale a ficha e você avisa no ENTREGA.md.

**Final: Câmara Central do Hélix.** Daymon volta ao laboratório com os quatro fragmentos. O Hélix está tomado pelas fraturas: rachaduras roxas atravessam o teto e **ilhas negras de Umbra flutuam dentro dos corredores**. A Câmara é uma sala circular em volta da **Máquina de Dobra** (um anel vertical de ~700 px de jogo com quatro soquetes: Verdâmia lima, Ferrumgrado âmbar, Nivária rosa, Umbra violeta). Ali o jogador enfrenta o **Eco**, a cópia de Daymon que ficou presa em Umbra, trocando livremente entre as cinco formas (humano, Lince-Vagalume, Autômato, Yeti e Espectro). No Ato II a arena **se dobra** em cada universo; no Ato III o jogador sobe pelo **Poço da Máquina**. Tom: clímax, depois alívio e esperança. Roteiro: `docs/fases/umbra_final/roteiro_fase4_e_final.md` (branch `dev/fase-final`).

Régua DA-02 (resumo):
- **Escala (R1):** D = 400 px = altura do Daymon; no jogo o Daymon tem ~91 px (fator 0,2275), sempre em escala uniforme. Inimigos terrestres 0,55–1,00 D; voadores com A ≥ 0,55 D ou L ≥ 0,70 D; chefes 2,5–3,5 D; interativos 0,5–1,5 D.
- **Contorno (R3, R9):** em personagens e inimigos, traço escuro em no máximo 50% do perímetro externo, cedendo à luz de recorte; objetos inertes podem fechar a borda com traço fino. Só as amostras frias `#101923`, `#1D2A3C`, `#253045`, `#302389`, `#372E4C`, nunca preto. Espessura mediana ≤ 4 px e P90 ≤ 6 px na escala D = 400.
- **Tons e saturação (R4, R5):** 2–3 tons por material dominante, 1 em detalhes; até 12 cores efetivas por figura; volume por planos chapados, sem textura espalhada nem degradê; S médio 0,20–0,55; S > 0,80 em até 10% da área sólida, só em energia e perigo.
- **Cena (R6):** fundo jogável com luma média ≤ 0,20; figura com ≥ 0,10 de diferença de luma em ⅔ do contorno. **Em Umbra a luz é o perigo:** os halos dourados das luzes só aparecem nas próprias fontes e nos feixes, nunca espalhados pelo cenário.
- **Foco dos inimigos (R7):** região focal de 4–10% da silhueta, ≥ 0,20 de luma acima do entorno, em **vermelho de perigo #E0303A**, indicando para onde o inimigo ataca.
- **Construção (R10) e montagem (R11):** planos grandes, detalhe só onde há função, luz de recorte numa direção só; a peça é aprovada como entra no jogo.

Paleta da final: o Hélix da Prancha de Elementos (azul-aço #0A1220, #141B26, #1E2A3A, #3A4A5E; luz #E8F4FF; ciano #2EC7E6) com as fraturas roxas mais fortes (#6B2FA8 → #B26CEB) e as ilhas de Umbra (#1A1730 / #2C2650, borda #B98CFF). Cores dos soquetes e das dobras: **Verdâmia lima #A6E05A**, **Ferrumgrado âmbar #F2B24C**, **Nivária rosa #FF8FD0**, **Umbra violeta #9D6BFF**. **O Eco no final** (UM03 aprovada) é roxo-grafite (#1E1430, #2E1F4A, #4A3270) com recorte frio #715C92, olhos e centro #F2E9FF e a rachadura **magenta #C04BFF** (decisão D13); o Daymon e as formas dele mantêm o **ciano #39E6FF**. Os dois nunca dividem a mesma cor de acento. Na Câmara (UM05 aprovada): aço #141B26, luz do Hélix #E8F4FF, fratura #B26CEB, borda de apoio de Umbra #B98CFF.

- **ID:** EC101
- **Arquivo(s):** `EC101_lince.png`
- **Finalidade no jogo:** o Eco na forma copiada (Ato I) e na dobra do seu universo (Ato II), com o golpe-assinatura daquele mundo.
- **Ficha aprovada de referência:** UM03 aprovada (`colaboracao/entregas/UM03/`: ficha do Eco, formas e colosso) (prancha 2)
- **Escala:** a mesma escala da forma de Daymon correspondente; mesma silhueta da UM03, paleta do Eco e rachadura magenta
- **Orientação:** de perfil, olhando para a **direita** (o jogo espelha)
- **Âncora e pivô:** **o mesmo apoio e a mesma grade** das folhas do Lince (`colaboracao/entregas/VD_verdamia/D_lince_*.png`), para o jogo trocar a forma sem mexer no rig; núcleo marcado
- **Estados e quadros:** idle 6 (loop) · salto na parede 4 · mergulho com quique 4 · preso nas raízes 4 (loop) · núcleo exposto 4 (loop)
- **Dimensões e grade:** a mesma célula das folhas do Lince (`colaboracao/entregas/VD_verdamia/D_lince_*.png`); uma fileira por animação
- **Fundo:** transparente (PNG RGBA), sem sombra projetada e sem texto.
- **Antes de apresentar, confira:** cada quadro com a mesma escala e o mesmo ponto de apoio; nada cortado na borda da célula; a sequência lida em loop (quando for loop) sem salto; a mesma peça reduzida a ~91 px de Daymon continua legível sobre a faixa de cena de pior contraste da UM05.
- **Entrega:** apresente ao João Marcelo e **só suba depois da aprovação explícita dele**. Coloque os PNGs em `colaboracao/entregas/EC101/` com um `ENTREGA.md` (lista de quadros, âncoras medidas em pixels, cores por material, a tabela da DA-02 com meta e resultado, confirmação da aprovação, SHA-256 de cada PNG e o que não conseguiu cumprir). Atualize a linha EC101 do `colaboracao/STATUS.md` para `ENTREGUE` e faça o commit com prefixo `[arte]`.
````

---

## EC102: Eco-Autômato: folha de animação

````markdown
**[EC102] Eco-Autômato: folha de animação**

Você é o diretor de arte do Warp Fracture. Siga a DA-01 (`colaboracao/entregas/00_padrao_visual/PADRAO_VISUAL_OFICIAL.md`), a régua **DA-02** (`DA-02_CONSISTENCIA.md`), a receita de cena **DA-03** (`DA-03_RECEITA_DE_CENA.md`) e a assinatura de estilo **DA-04** (`DA-04_ASSINATURA_DE_ESTILO.md`), todas na mesma pasta. Elas prevalecem sobre este pedido. Esta é uma peça de **produção**: vai direto para o jogo, então o desenho, as cores e o acabamento são os da ficha aprovada indicada abaixo, com bordas suaves e pintadas como a ficha oficial do Daymon (nada de polígono serrilhado nem pixel art). Use as **âncoras, cotas e hex medidos no ENTREGA.md da ficha aprovada**; se este pedido e a ficha divergirem num número, vale a ficha e você avisa no ENTREGA.md.

**Final: Câmara Central do Hélix.** Daymon volta ao laboratório com os quatro fragmentos. O Hélix está tomado pelas fraturas: rachaduras roxas atravessam o teto e **ilhas negras de Umbra flutuam dentro dos corredores**. A Câmara é uma sala circular em volta da **Máquina de Dobra** (um anel vertical de ~700 px de jogo com quatro soquetes: Verdâmia lima, Ferrumgrado âmbar, Nivária rosa, Umbra violeta). Ali o jogador enfrenta o **Eco**, a cópia de Daymon que ficou presa em Umbra, trocando livremente entre as cinco formas (humano, Lince-Vagalume, Autômato, Yeti e Espectro). No Ato II a arena **se dobra** em cada universo; no Ato III o jogador sobe pelo **Poço da Máquina**. Tom: clímax, depois alívio e esperança. Roteiro: `docs/fases/umbra_final/roteiro_fase4_e_final.md` (branch `dev/fase-final`).

Régua DA-02 (resumo):
- **Escala (R1):** D = 400 px = altura do Daymon; no jogo o Daymon tem ~91 px (fator 0,2275), sempre em escala uniforme. Inimigos terrestres 0,55–1,00 D; voadores com A ≥ 0,55 D ou L ≥ 0,70 D; chefes 2,5–3,5 D; interativos 0,5–1,5 D.
- **Contorno (R3, R9):** em personagens e inimigos, traço escuro em no máximo 50% do perímetro externo, cedendo à luz de recorte; objetos inertes podem fechar a borda com traço fino. Só as amostras frias `#101923`, `#1D2A3C`, `#253045`, `#302389`, `#372E4C`, nunca preto. Espessura mediana ≤ 4 px e P90 ≤ 6 px na escala D = 400.
- **Tons e saturação (R4, R5):** 2–3 tons por material dominante, 1 em detalhes; até 12 cores efetivas por figura; volume por planos chapados, sem textura espalhada nem degradê; S médio 0,20–0,55; S > 0,80 em até 10% da área sólida, só em energia e perigo.
- **Cena (R6):** fundo jogável com luma média ≤ 0,20; figura com ≥ 0,10 de diferença de luma em ⅔ do contorno. **Em Umbra a luz é o perigo:** os halos dourados das luzes só aparecem nas próprias fontes e nos feixes, nunca espalhados pelo cenário.
- **Foco dos inimigos (R7):** região focal de 4–10% da silhueta, ≥ 0,20 de luma acima do entorno, em **vermelho de perigo #E0303A**, indicando para onde o inimigo ataca.
- **Construção (R10) e montagem (R11):** planos grandes, detalhe só onde há função, luz de recorte numa direção só; a peça é aprovada como entra no jogo.

Paleta da final: o Hélix da Prancha de Elementos (azul-aço #0A1220, #141B26, #1E2A3A, #3A4A5E; luz #E8F4FF; ciano #2EC7E6) com as fraturas roxas mais fortes (#6B2FA8 → #B26CEB) e as ilhas de Umbra (#1A1730 / #2C2650, borda #B98CFF). Cores dos soquetes e das dobras: **Verdâmia lima #A6E05A**, **Ferrumgrado âmbar #F2B24C**, **Nivária rosa #FF8FD0**, **Umbra violeta #9D6BFF**. **O Eco no final** (UM03 aprovada) é roxo-grafite (#1E1430, #2E1F4A, #4A3270) com recorte frio #715C92, olhos e centro #F2E9FF e a rachadura **magenta #C04BFF** (decisão D13); o Daymon e as formas dele mantêm o **ciano #39E6FF**. Os dois nunca dividem a mesma cor de acento. Na Câmara (UM05 aprovada): aço #141B26, luz do Hélix #E8F4FF, fratura #B26CEB, borda de apoio de Umbra #B98CFF.

- **ID:** EC102
- **Arquivo(s):** `EC102_automato.png`
- **Finalidade no jogo:** o Eco na forma copiada (Ato I) e na dobra do seu universo (Ato II), com o golpe-assinatura daquele mundo.
- **Ficha aprovada de referência:** UM03 aprovada (`colaboracao/entregas/UM03/`: ficha do Eco, formas e colosso) (prancha 2)
- **Escala:** a mesma escala da forma de Daymon correspondente; mesma silhueta da UM03, paleta do Eco e rachadura magenta
- **Orientação:** de perfil, olhando para a **direita** (o jogo espelha)
- **Âncora e pivô:** **o mesmo apoio e a mesma grade** das folhas do Autômato (`colaboracao/entregas/DF87` a `DF99`, só a forma), para o jogo trocar a forma sem mexer no rig; núcleo marcado
- **Estados e quadros:** idle 6 (loop) · chamar os martelos 6 · placa arrancada 4 · núcleo exposto 4 (loop); **placa do peito** em peça separada (1 quadro + 4 girando no ar, puxada pelo ímã)
- **Dimensões e grade:** a mesma célula das folhas do Autômato (`colaboracao/entregas/DF87` a `DF99`, só a forma); uma fileira por animação
- **Fundo:** transparente (PNG RGBA), sem sombra projetada e sem texto.
- **Antes de apresentar, confira:** cada quadro com a mesma escala e o mesmo ponto de apoio; nada cortado na borda da célula; a sequência lida em loop (quando for loop) sem salto; a mesma peça reduzida a ~91 px de Daymon continua legível sobre a faixa de cena de pior contraste da UM05.
- **Entrega:** apresente ao João Marcelo e **só suba depois da aprovação explícita dele**. Coloque os PNGs em `colaboracao/entregas/EC102/` com um `ENTREGA.md` (lista de quadros, âncoras medidas em pixels, cores por material, a tabela da DA-02 com meta e resultado, confirmação da aprovação, SHA-256 de cada PNG e o que não conseguiu cumprir). Atualize a linha EC102 do `colaboracao/STATUS.md` para `ENTREGUE` e faça o commit com prefixo `[arte]`.
````

---

## EC103: Eco-Yeti: folha de animação

````markdown
**[EC103] Eco-Yeti: folha de animação**

Você é o diretor de arte do Warp Fracture. Siga a DA-01 (`colaboracao/entregas/00_padrao_visual/PADRAO_VISUAL_OFICIAL.md`), a régua **DA-02** (`DA-02_CONSISTENCIA.md`), a receita de cena **DA-03** (`DA-03_RECEITA_DE_CENA.md`) e a assinatura de estilo **DA-04** (`DA-04_ASSINATURA_DE_ESTILO.md`), todas na mesma pasta. Elas prevalecem sobre este pedido. Esta é uma peça de **produção**: vai direto para o jogo, então o desenho, as cores e o acabamento são os da ficha aprovada indicada abaixo, com bordas suaves e pintadas como a ficha oficial do Daymon (nada de polígono serrilhado nem pixel art). Use as **âncoras, cotas e hex medidos no ENTREGA.md da ficha aprovada**; se este pedido e a ficha divergirem num número, vale a ficha e você avisa no ENTREGA.md.

**Final: Câmara Central do Hélix.** Daymon volta ao laboratório com os quatro fragmentos. O Hélix está tomado pelas fraturas: rachaduras roxas atravessam o teto e **ilhas negras de Umbra flutuam dentro dos corredores**. A Câmara é uma sala circular em volta da **Máquina de Dobra** (um anel vertical de ~700 px de jogo com quatro soquetes: Verdâmia lima, Ferrumgrado âmbar, Nivária rosa, Umbra violeta). Ali o jogador enfrenta o **Eco**, a cópia de Daymon que ficou presa em Umbra, trocando livremente entre as cinco formas (humano, Lince-Vagalume, Autômato, Yeti e Espectro). No Ato II a arena **se dobra** em cada universo; no Ato III o jogador sobe pelo **Poço da Máquina**. Tom: clímax, depois alívio e esperança. Roteiro: `docs/fases/umbra_final/roteiro_fase4_e_final.md` (branch `dev/fase-final`).

Régua DA-02 (resumo):
- **Escala (R1):** D = 400 px = altura do Daymon; no jogo o Daymon tem ~91 px (fator 0,2275), sempre em escala uniforme. Inimigos terrestres 0,55–1,00 D; voadores com A ≥ 0,55 D ou L ≥ 0,70 D; chefes 2,5–3,5 D; interativos 0,5–1,5 D.
- **Contorno (R3, R9):** em personagens e inimigos, traço escuro em no máximo 50% do perímetro externo, cedendo à luz de recorte; objetos inertes podem fechar a borda com traço fino. Só as amostras frias `#101923`, `#1D2A3C`, `#253045`, `#302389`, `#372E4C`, nunca preto. Espessura mediana ≤ 4 px e P90 ≤ 6 px na escala D = 400.
- **Tons e saturação (R4, R5):** 2–3 tons por material dominante, 1 em detalhes; até 12 cores efetivas por figura; volume por planos chapados, sem textura espalhada nem degradê; S médio 0,20–0,55; S > 0,80 em até 10% da área sólida, só em energia e perigo.
- **Cena (R6):** fundo jogável com luma média ≤ 0,20; figura com ≥ 0,10 de diferença de luma em ⅔ do contorno. **Em Umbra a luz é o perigo:** os halos dourados das luzes só aparecem nas próprias fontes e nos feixes, nunca espalhados pelo cenário.
- **Foco dos inimigos (R7):** região focal de 4–10% da silhueta, ≥ 0,20 de luma acima do entorno, em **vermelho de perigo #E0303A**, indicando para onde o inimigo ataca.
- **Construção (R10) e montagem (R11):** planos grandes, detalhe só onde há função, luz de recorte numa direção só; a peça é aprovada como entra no jogo.

Paleta da final: o Hélix da Prancha de Elementos (azul-aço #0A1220, #141B26, #1E2A3A, #3A4A5E; luz #E8F4FF; ciano #2EC7E6) com as fraturas roxas mais fortes (#6B2FA8 → #B26CEB) e as ilhas de Umbra (#1A1730 / #2C2650, borda #B98CFF). Cores dos soquetes e das dobras: **Verdâmia lima #A6E05A**, **Ferrumgrado âmbar #F2B24C**, **Nivária rosa #FF8FD0**, **Umbra violeta #9D6BFF**. **O Eco no final** (UM03 aprovada) é roxo-grafite (#1E1430, #2E1F4A, #4A3270) com recorte frio #715C92, olhos e centro #F2E9FF e a rachadura **magenta #C04BFF** (decisão D13); o Daymon e as formas dele mantêm o **ciano #39E6FF**. Os dois nunca dividem a mesma cor de acento. Na Câmara (UM05 aprovada): aço #141B26, luz do Hélix #E8F4FF, fratura #B26CEB, borda de apoio de Umbra #B98CFF.

- **ID:** EC103
- **Arquivo(s):** `EC103_yeti.png`
- **Finalidade no jogo:** o Eco na forma copiada (Ato I) e na dobra do seu universo (Ato II), com o golpe-assinatura daquele mundo.
- **Ficha aprovada de referência:** UM03 aprovada (`colaboracao/entregas/UM03/`: ficha do Eco, formas e colosso) (prancha 2)
- **Escala:** a mesma escala da forma de Daymon correspondente; mesma silhueta da UM03, paleta do Eco e rachadura magenta
- **Orientação:** de perfil, olhando para a **direita** (o jogo espelha)
- **Âncora e pivô:** **o mesmo apoio e a mesma grade** das folhas do Yeti (`assets/nivaria/yeti/yeti_sheet.png`, branch `dev/neve-fase`), para o jogo trocar a forma sem mexer no rig; núcleo marcado
- **Estados e quadros:** idle 6 (loop) · rolar bola 6 · atingido pela bola 4 · núcleo exposto 4 (loop); a **bola de neve gigante** do Eco em peça separada (rolar 6, loop; quebrar 6), roxa por dentro
- **Dimensões e grade:** a mesma célula das folhas do Yeti (`assets/nivaria/yeti/yeti_sheet.png`, branch `dev/neve-fase`); uma fileira por animação
- **Fundo:** transparente (PNG RGBA), sem sombra projetada e sem texto.
- **Antes de apresentar, confira:** cada quadro com a mesma escala e o mesmo ponto de apoio; nada cortado na borda da célula; a sequência lida em loop (quando for loop) sem salto; a mesma peça reduzida a ~91 px de Daymon continua legível sobre a faixa de cena de pior contraste da UM05.
- **Entrega:** apresente ao João Marcelo e **só suba depois da aprovação explícita dele**. Coloque os PNGs em `colaboracao/entregas/EC103/` com um `ENTREGA.md` (lista de quadros, âncoras medidas em pixels, cores por material, a tabela da DA-02 com meta e resultado, confirmação da aprovação, SHA-256 de cada PNG e o que não conseguiu cumprir). Atualize a linha EC103 do `colaboracao/STATUS.md` para `ENTREGUE` e faça o commit com prefixo `[arte]`.
````

---

## EC104: Eco-Espectro: folha de animação

````markdown
**[EC104] Eco-Espectro: folha de animação**

Você é o diretor de arte do Warp Fracture. Siga a DA-01 (`colaboracao/entregas/00_padrao_visual/PADRAO_VISUAL_OFICIAL.md`), a régua **DA-02** (`DA-02_CONSISTENCIA.md`), a receita de cena **DA-03** (`DA-03_RECEITA_DE_CENA.md`) e a assinatura de estilo **DA-04** (`DA-04_ASSINATURA_DE_ESTILO.md`), todas na mesma pasta. Elas prevalecem sobre este pedido. Esta é uma peça de **produção**: vai direto para o jogo, então o desenho, as cores e o acabamento são os da ficha aprovada indicada abaixo, com bordas suaves e pintadas como a ficha oficial do Daymon (nada de polígono serrilhado nem pixel art). Use as **âncoras, cotas e hex medidos no ENTREGA.md da ficha aprovada**; se este pedido e a ficha divergirem num número, vale a ficha e você avisa no ENTREGA.md.

**Final: Câmara Central do Hélix.** Daymon volta ao laboratório com os quatro fragmentos. O Hélix está tomado pelas fraturas: rachaduras roxas atravessam o teto e **ilhas negras de Umbra flutuam dentro dos corredores**. A Câmara é uma sala circular em volta da **Máquina de Dobra** (um anel vertical de ~700 px de jogo com quatro soquetes: Verdâmia lima, Ferrumgrado âmbar, Nivária rosa, Umbra violeta). Ali o jogador enfrenta o **Eco**, a cópia de Daymon que ficou presa em Umbra, trocando livremente entre as cinco formas (humano, Lince-Vagalume, Autômato, Yeti e Espectro). No Ato II a arena **se dobra** em cada universo; no Ato III o jogador sobe pelo **Poço da Máquina**. Tom: clímax, depois alívio e esperança. Roteiro: `docs/fases/umbra_final/roteiro_fase4_e_final.md` (branch `dev/fase-final`).

Régua DA-02 (resumo):
- **Escala (R1):** D = 400 px = altura do Daymon; no jogo o Daymon tem ~91 px (fator 0,2275), sempre em escala uniforme. Inimigos terrestres 0,55–1,00 D; voadores com A ≥ 0,55 D ou L ≥ 0,70 D; chefes 2,5–3,5 D; interativos 0,5–1,5 D.
- **Contorno (R3, R9):** em personagens e inimigos, traço escuro em no máximo 50% do perímetro externo, cedendo à luz de recorte; objetos inertes podem fechar a borda com traço fino. Só as amostras frias `#101923`, `#1D2A3C`, `#253045`, `#302389`, `#372E4C`, nunca preto. Espessura mediana ≤ 4 px e P90 ≤ 6 px na escala D = 400.
- **Tons e saturação (R4, R5):** 2–3 tons por material dominante, 1 em detalhes; até 12 cores efetivas por figura; volume por planos chapados, sem textura espalhada nem degradê; S médio 0,20–0,55; S > 0,80 em até 10% da área sólida, só em energia e perigo.
- **Cena (R6):** fundo jogável com luma média ≤ 0,20; figura com ≥ 0,10 de diferença de luma em ⅔ do contorno. **Em Umbra a luz é o perigo:** os halos dourados das luzes só aparecem nas próprias fontes e nos feixes, nunca espalhados pelo cenário.
- **Foco dos inimigos (R7):** região focal de 4–10% da silhueta, ≥ 0,20 de luma acima do entorno, em **vermelho de perigo #E0303A**, indicando para onde o inimigo ataca.
- **Construção (R10) e montagem (R11):** planos grandes, detalhe só onde há função, luz de recorte numa direção só; a peça é aprovada como entra no jogo.

Paleta da final: o Hélix da Prancha de Elementos (azul-aço #0A1220, #141B26, #1E2A3A, #3A4A5E; luz #E8F4FF; ciano #2EC7E6) com as fraturas roxas mais fortes (#6B2FA8 → #B26CEB) e as ilhas de Umbra (#1A1730 / #2C2650, borda #B98CFF). Cores dos soquetes e das dobras: **Verdâmia lima #A6E05A**, **Ferrumgrado âmbar #F2B24C**, **Nivária rosa #FF8FD0**, **Umbra violeta #9D6BFF**. **O Eco no final** (UM03 aprovada) é roxo-grafite (#1E1430, #2E1F4A, #4A3270) com recorte frio #715C92, olhos e centro #F2E9FF e a rachadura **magenta #C04BFF** (decisão D13); o Daymon e as formas dele mantêm o **ciano #39E6FF**. Os dois nunca dividem a mesma cor de acento. Na Câmara (UM05 aprovada): aço #141B26, luz do Hélix #E8F4FF, fratura #B26CEB, borda de apoio de Umbra #B98CFF.

- **ID:** EC104
- **Arquivo(s):** `EC104_espectro.png`
- **Finalidade no jogo:** o Eco na forma copiada (Ato I) e na dobra do seu universo (Ato II), com o golpe-assinatura daquele mundo.
- **Ficha aprovada de referência:** UM03 aprovada (`colaboracao/entregas/UM03/`: ficha do Eco, formas e colosso) (prancha 2)
- **Escala:** a mesma escala da forma de Daymon correspondente; mesma silhueta da UM03, paleta do Eco e rachadura magenta
- **Orientação:** de perfil, olhando para a **direita** (o jogo espelha)
- **Âncora e pivô:** **o mesmo apoio e a mesma grade** das folhas do Espectro (UM10), para o jogo trocar a forma sem mexer no rig; núcleo marcado
- **Estados e quadros:** idle 8 (loop) · sumir na sombra 6 · bote da sombra 4 · revelado (pelo Eclipse ou pelo clarão) 4 · núcleo exposto 4 (loop)
- **Dimensões e grade:** a mesma célula das folhas do Espectro (UM10); uma fileira por animação
- **Fundo:** transparente (PNG RGBA), sem sombra projetada e sem texto.
- **Antes de apresentar, confira:** cada quadro com a mesma escala e o mesmo ponto de apoio; nada cortado na borda da célula; a sequência lida em loop (quando for loop) sem salto; a mesma peça reduzida a ~91 px de Daymon continua legível sobre a faixa de cena de pior contraste da UM05.
- **Entrega:** apresente ao João Marcelo e **só suba depois da aprovação explícita dele**. Coloque os PNGs em `colaboracao/entregas/EC104/` com um `ENTREGA.md` (lista de quadros, âncoras medidas em pixels, cores por material, a tabela da DA-02 com meta e resultado, confirmação da aprovação, SHA-256 de cada PNG e o que não conseguiu cumprir). Atualize a linha EC104 do `colaboracao/STATUS.md` para `ENTREGUE` e faça o commit com prefixo `[arte]`.
````

---

## EC105: Eco no topo do Poço (colosso do Ato III)

````markdown
**[EC105] Eco no topo do Poço (colosso do Ato III)**

Você é o diretor de arte do Warp Fracture. Siga a DA-01 (`colaboracao/entregas/00_padrao_visual/PADRAO_VISUAL_OFICIAL.md`), a régua **DA-02** (`DA-02_CONSISTENCIA.md`), a receita de cena **DA-03** (`DA-03_RECEITA_DE_CENA.md`) e a assinatura de estilo **DA-04** (`DA-04_ASSINATURA_DE_ESTILO.md`), todas na mesma pasta. Elas prevalecem sobre este pedido. Esta é uma peça de **produção**: vai direto para o jogo, então o desenho, as cores e o acabamento são os da ficha aprovada indicada abaixo, com bordas suaves e pintadas como a ficha oficial do Daymon (nada de polígono serrilhado nem pixel art). Use as **âncoras, cotas e hex medidos no ENTREGA.md da ficha aprovada**; se este pedido e a ficha divergirem num número, vale a ficha e você avisa no ENTREGA.md.

**Final: Câmara Central do Hélix.** Daymon volta ao laboratório com os quatro fragmentos. O Hélix está tomado pelas fraturas: rachaduras roxas atravessam o teto e **ilhas negras de Umbra flutuam dentro dos corredores**. A Câmara é uma sala circular em volta da **Máquina de Dobra** (um anel vertical de ~700 px de jogo com quatro soquetes: Verdâmia lima, Ferrumgrado âmbar, Nivária rosa, Umbra violeta). Ali o jogador enfrenta o **Eco**, a cópia de Daymon que ficou presa em Umbra, trocando livremente entre as cinco formas (humano, Lince-Vagalume, Autômato, Yeti e Espectro). No Ato II a arena **se dobra** em cada universo; no Ato III o jogador sobe pelo **Poço da Máquina**. Tom: clímax, depois alívio e esperança. Roteiro: `docs/fases/umbra_final/roteiro_fase4_e_final.md` (branch `dev/fase-final`).

Régua DA-02 (resumo):
- **Escala (R1):** D = 400 px = altura do Daymon; no jogo o Daymon tem ~91 px (fator 0,2275), sempre em escala uniforme. Inimigos terrestres 0,55–1,00 D; voadores com A ≥ 0,55 D ou L ≥ 0,70 D; chefes 2,5–3,5 D; interativos 0,5–1,5 D.
- **Contorno (R3, R9):** em personagens e inimigos, traço escuro em no máximo 50% do perímetro externo, cedendo à luz de recorte; objetos inertes podem fechar a borda com traço fino. Só as amostras frias `#101923`, `#1D2A3C`, `#253045`, `#302389`, `#372E4C`, nunca preto. Espessura mediana ≤ 4 px e P90 ≤ 6 px na escala D = 400.
- **Tons e saturação (R4, R5):** 2–3 tons por material dominante, 1 em detalhes; até 12 cores efetivas por figura; volume por planos chapados, sem textura espalhada nem degradê; S médio 0,20–0,55; S > 0,80 em até 10% da área sólida, só em energia e perigo.
- **Cena (R6):** fundo jogável com luma média ≤ 0,20; figura com ≥ 0,10 de diferença de luma em ⅔ do contorno. **Em Umbra a luz é o perigo:** os halos dourados das luzes só aparecem nas próprias fontes e nos feixes, nunca espalhados pelo cenário.
- **Foco dos inimigos (R7):** região focal de 4–10% da silhueta, ≥ 0,20 de luma acima do entorno, em **vermelho de perigo #E0303A**, indicando para onde o inimigo ataca.
- **Construção (R10) e montagem (R11):** planos grandes, detalhe só onde há função, luz de recorte numa direção só; a peça é aprovada como entra no jogo.

Paleta da final: o Hélix da Prancha de Elementos (azul-aço #0A1220, #141B26, #1E2A3A, #3A4A5E; luz #E8F4FF; ciano #2EC7E6) com as fraturas roxas mais fortes (#6B2FA8 → #B26CEB) e as ilhas de Umbra (#1A1730 / #2C2650, borda #B98CFF). Cores dos soquetes e das dobras: **Verdâmia lima #A6E05A**, **Ferrumgrado âmbar #F2B24C**, **Nivária rosa #FF8FD0**, **Umbra violeta #9D6BFF**. **O Eco no final** (UM03 aprovada) é roxo-grafite (#1E1430, #2E1F4A, #4A3270) com recorte frio #715C92, olhos e centro #F2E9FF e a rachadura **magenta #C04BFF** (decisão D13); o Daymon e as formas dele mantêm o **ciano #39E6FF**. Os dois nunca dividem a mesma cor de acento. Na Câmara (UM05 aprovada): aço #141B26, luz do Hélix #E8F4FF, fratura #B26CEB, borda de apoio de Umbra #B98CFF.

- **ID:** EC105
- **Arquivo(s):** `EC105_colosso.png`
- **Finalidade no jogo:** o Eco saindo do topo da Máquina no fim do Poço: joga destroços enquanto o jogador sobe; no alto, cai sobre a máquina e expõe o núcleo para os 6 tiros finais.
- **Ficha aprovada de referência:** UM03 aprovada (`colaboracao/entregas/UM03/`: ficha do Eco, formas e colosso)
- **Escala:** 2,5 D (torso, braços e cabeça)
- **Orientação:** frontal (o jogador está embaixo)
- **Âncora e pivô:** a linha em que o torso sai do anel da máquina e o núcleo marcados
- **Estados e quadros:** flutuar 6 (loop) · arremessar 6 (quadro 4 = soltar) · cair sobre a máquina 6 · núcleo exposto 6 (loop) · tiro recebido 4 (um por cor: lima, âmbar, rosa, violeta)
- **Dimensões e grade:** células de **1.280 × 1.280 px**
- **Fundo:** transparente (PNG RGBA), sem sombra projetada e sem texto.
- **Antes de apresentar, confira:** cada quadro com a mesma escala e o mesmo ponto de apoio; nada cortado na borda da célula; a sequência lida em loop (quando for loop) sem salto; a mesma peça reduzida a ~91 px de Daymon continua legível sobre a faixa de cena de pior contraste da UM05.
- **Entrega:** apresente ao João Marcelo e **só suba depois da aprovação explícita dele**. Coloque os PNGs em `colaboracao/entregas/EC105/` com um `ENTREGA.md` (lista de quadros, âncoras medidas em pixels, cores por material, a tabela da DA-02 com meta e resultado, confirmação da aprovação, SHA-256 de cada PNG e o que não conseguiu cumprir). Atualize a linha EC105 do `colaboracao/STATUS.md` para `ENTREGUE` e faça o commit com prefixo `[arte]`.
````

---

## EC106: Efeitos da luta final

````markdown
**[EC106] Efeitos da luta final**

Você é o diretor de arte do Warp Fracture. Siga a DA-01 (`colaboracao/entregas/00_padrao_visual/PADRAO_VISUAL_OFICIAL.md`), a régua **DA-02** (`DA-02_CONSISTENCIA.md`), a receita de cena **DA-03** (`DA-03_RECEITA_DE_CENA.md`) e a assinatura de estilo **DA-04** (`DA-04_ASSINATURA_DE_ESTILO.md`), todas na mesma pasta. Elas prevalecem sobre este pedido. Esta é uma peça de **produção**: vai direto para o jogo, então o desenho, as cores e o acabamento são os da ficha aprovada indicada abaixo, com bordas suaves e pintadas como a ficha oficial do Daymon (nada de polígono serrilhado nem pixel art). Use as **âncoras, cotas e hex medidos no ENTREGA.md da ficha aprovada**; se este pedido e a ficha divergirem num número, vale a ficha e você avisa no ENTREGA.md.

**Final: Câmara Central do Hélix.** Daymon volta ao laboratório com os quatro fragmentos. O Hélix está tomado pelas fraturas: rachaduras roxas atravessam o teto e **ilhas negras de Umbra flutuam dentro dos corredores**. A Câmara é uma sala circular em volta da **Máquina de Dobra** (um anel vertical de ~700 px de jogo com quatro soquetes: Verdâmia lima, Ferrumgrado âmbar, Nivária rosa, Umbra violeta). Ali o jogador enfrenta o **Eco**, a cópia de Daymon que ficou presa em Umbra, trocando livremente entre as cinco formas (humano, Lince-Vagalume, Autômato, Yeti e Espectro). No Ato II a arena **se dobra** em cada universo; no Ato III o jogador sobe pelo **Poço da Máquina**. Tom: clímax, depois alívio e esperança. Roteiro: `docs/fases/umbra_final/roteiro_fase4_e_final.md` (branch `dev/fase-final`).

Régua DA-02 (resumo):
- **Escala (R1):** D = 400 px = altura do Daymon; no jogo o Daymon tem ~91 px (fator 0,2275), sempre em escala uniforme. Inimigos terrestres 0,55–1,00 D; voadores com A ≥ 0,55 D ou L ≥ 0,70 D; chefes 2,5–3,5 D; interativos 0,5–1,5 D.
- **Contorno (R3, R9):** em personagens e inimigos, traço escuro em no máximo 50% do perímetro externo, cedendo à luz de recorte; objetos inertes podem fechar a borda com traço fino. Só as amostras frias `#101923`, `#1D2A3C`, `#253045`, `#302389`, `#372E4C`, nunca preto. Espessura mediana ≤ 4 px e P90 ≤ 6 px na escala D = 400.
- **Tons e saturação (R4, R5):** 2–3 tons por material dominante, 1 em detalhes; até 12 cores efetivas por figura; volume por planos chapados, sem textura espalhada nem degradê; S médio 0,20–0,55; S > 0,80 em até 10% da área sólida, só em energia e perigo.
- **Cena (R6):** fundo jogável com luma média ≤ 0,20; figura com ≥ 0,10 de diferença de luma em ⅔ do contorno. **Em Umbra a luz é o perigo:** os halos dourados das luzes só aparecem nas próprias fontes e nos feixes, nunca espalhados pelo cenário.
- **Foco dos inimigos (R7):** região focal de 4–10% da silhueta, ≥ 0,20 de luma acima do entorno, em **vermelho de perigo #E0303A**, indicando para onde o inimigo ataca.
- **Construção (R10) e montagem (R11):** planos grandes, detalhe só onde há função, luz de recorte numa direção só; a peça é aprovada como entra no jogo.

Paleta da final: o Hélix da Prancha de Elementos (azul-aço #0A1220, #141B26, #1E2A3A, #3A4A5E; luz #E8F4FF; ciano #2EC7E6) com as fraturas roxas mais fortes (#6B2FA8 → #B26CEB) e as ilhas de Umbra (#1A1730 / #2C2650, borda #B98CFF). Cores dos soquetes e das dobras: **Verdâmia lima #A6E05A**, **Ferrumgrado âmbar #F2B24C**, **Nivária rosa #FF8FD0**, **Umbra violeta #9D6BFF**. **O Eco no final** (UM03 aprovada) é roxo-grafite (#1E1430, #2E1F4A, #4A3270) com recorte frio #715C92, olhos e centro #F2E9FF e a rachadura **magenta #C04BFF** (decisão D13); o Daymon e as formas dele mantêm o **ciano #39E6FF**. Os dois nunca dividem a mesma cor de acento. Na Câmara (UM05 aprovada): aço #141B26, luz do Hélix #E8F4FF, fratura #B26CEB, borda de apoio de Umbra #B98CFF.

- **ID:** EC106
- **Arquivo(s):** `EC106_janela.png`, `EC106_reflexo.png`, `EC106_nucleo.png`, `EC106_dobra.png`, `EC106_troca.png`, `EC106_tiro.png`, `EC106_vazio.png`, `EC106_aviso.png`
- **Finalidade no jogo:** o anel da janela de 0,8 s (Ato I), o tiro espelhado (Reflexo), o brilho do núcleo exposto, as fendas da dobra da arena (Ato II), o flash de troca de forma (uma cor por forma), o tiro carregado de quatro cores, o vazio subindo (Ato III) e a sombra de aviso dos destroços.
- **Ficha aprovada de referência:** UM03 aprovada (`colaboracao/entregas/UM03/`: ficha do Eco, formas e colosso)
- **Escala:** anel 1,4 D; flash 1,2 D; fendas na altura da tela (720 px de jogo, a 2×); vazio repetível na horizontal (900 px de jogo, a 2×)
- **Orientação:** —
- **Âncora e pivô:** centro (anel, núcleo, flash, tiro, aviso); borda de cima (vazio); borda esquerda (fendas)
- **Estados e quadros:** janela 8 (fecha em 0,8 s) · reflexo 4 · núcleo 6 (loop) · dobra 8 · troca 6 × 5 formas (ciano no humano; lima, âmbar, rosa, violeta) · tiro 4 × 4 cores · vazio 6 (loop) · aviso 4 (loop)
- **Dimensões e grade:** células de 512 × 512 px (fendas e vazio em 1.800 × 1.440), uma fileira por efeito
- **Fundo:** transparente (PNG RGBA), sem sombra projetada e sem texto.
- **Antes de apresentar, confira:** cada quadro com a mesma escala e o mesmo ponto de apoio; nada cortado na borda da célula; a sequência lida em loop (quando for loop) sem salto; a mesma peça reduzida a ~91 px de Daymon continua legível sobre a faixa de cena de pior contraste da UM05.
- **Entrega:** apresente ao João Marcelo e **só suba depois da aprovação explícita dele**. Coloque os PNGs em `colaboracao/entregas/EC106/` com um `ENTREGA.md` (lista de quadros, âncoras medidas em pixels, cores por material, a tabela da DA-02 com meta e resultado, confirmação da aprovação, SHA-256 de cada PNG e o que não conseguiu cumprir). Atualize a linha EC106 do `colaboracao/STATUS.md` para `ENTREGUE` e faça o commit com prefixo `[arte]`.
````

---

## EC107: Final: A Inversão

````markdown
**[EC107] Final: A Inversão**

Você é o diretor de arte do Warp Fracture. Siga a DA-01 (`colaboracao/entregas/00_padrao_visual/PADRAO_VISUAL_OFICIAL.md`), a régua **DA-02** (`DA-02_CONSISTENCIA.md`), a receita de cena **DA-03** (`DA-03_RECEITA_DE_CENA.md`) e a assinatura de estilo **DA-04** (`DA-04_ASSINATURA_DE_ESTILO.md`), todas na mesma pasta. Elas prevalecem sobre este pedido. Esta é uma peça de **produção**: vai direto para o jogo, então o desenho, as cores e o acabamento são os da ficha aprovada indicada abaixo, com bordas suaves e pintadas como a ficha oficial do Daymon (nada de polígono serrilhado nem pixel art). Use as **âncoras, cotas e hex medidos no ENTREGA.md da ficha aprovada**; se este pedido e a ficha divergirem num número, vale a ficha e você avisa no ENTREGA.md.

**Final: Câmara Central do Hélix.** Daymon volta ao laboratório com os quatro fragmentos. O Hélix está tomado pelas fraturas: rachaduras roxas atravessam o teto e **ilhas negras de Umbra flutuam dentro dos corredores**. A Câmara é uma sala circular em volta da **Máquina de Dobra** (um anel vertical de ~700 px de jogo com quatro soquetes: Verdâmia lima, Ferrumgrado âmbar, Nivária rosa, Umbra violeta). Ali o jogador enfrenta o **Eco**, a cópia de Daymon que ficou presa em Umbra, trocando livremente entre as cinco formas (humano, Lince-Vagalume, Autômato, Yeti e Espectro). No Ato II a arena **se dobra** em cada universo; no Ato III o jogador sobe pelo **Poço da Máquina**. Tom: clímax, depois alívio e esperança. Roteiro: `docs/fases/umbra_final/roteiro_fase4_e_final.md` (branch `dev/fase-final`).

Régua DA-02 (resumo):
- **Escala (R1):** D = 400 px = altura do Daymon; no jogo o Daymon tem ~91 px (fator 0,2275), sempre em escala uniforme. Inimigos terrestres 0,55–1,00 D; voadores com A ≥ 0,55 D ou L ≥ 0,70 D; chefes 2,5–3,5 D; interativos 0,5–1,5 D.
- **Contorno (R3, R9):** em personagens e inimigos, traço escuro em no máximo 50% do perímetro externo, cedendo à luz de recorte; objetos inertes podem fechar a borda com traço fino. Só as amostras frias `#101923`, `#1D2A3C`, `#253045`, `#302389`, `#372E4C`, nunca preto. Espessura mediana ≤ 4 px e P90 ≤ 6 px na escala D = 400.
- **Tons e saturação (R4, R5):** 2–3 tons por material dominante, 1 em detalhes; até 12 cores efetivas por figura; volume por planos chapados, sem textura espalhada nem degradê; S médio 0,20–0,55; S > 0,80 em até 10% da área sólida, só em energia e perigo.
- **Cena (R6):** fundo jogável com luma média ≤ 0,20; figura com ≥ 0,10 de diferença de luma em ⅔ do contorno. **Em Umbra a luz é o perigo:** os halos dourados das luzes só aparecem nas próprias fontes e nos feixes, nunca espalhados pelo cenário.
- **Foco dos inimigos (R7):** região focal de 4–10% da silhueta, ≥ 0,20 de luma acima do entorno, em **vermelho de perigo #E0303A**, indicando para onde o inimigo ataca.
- **Construção (R10) e montagem (R11):** planos grandes, detalhe só onde há função, luz de recorte numa direção só; a peça é aprovada como entra no jogo.

Paleta da final: o Hélix da Prancha de Elementos (azul-aço #0A1220, #141B26, #1E2A3A, #3A4A5E; luz #E8F4FF; ciano #2EC7E6) com as fraturas roxas mais fortes (#6B2FA8 → #B26CEB) e as ilhas de Umbra (#1A1730 / #2C2650, borda #B98CFF). Cores dos soquetes e das dobras: **Verdâmia lima #A6E05A**, **Ferrumgrado âmbar #F2B24C**, **Nivária rosa #FF8FD0**, **Umbra violeta #9D6BFF**. **O Eco no final** (UM03 aprovada) é roxo-grafite (#1E1430, #2E1F4A, #4A3270) com recorte frio #715C92, olhos e centro #F2E9FF e a rachadura **magenta #C04BFF** (decisão D13); o Daymon e as formas dele mantêm o **ciano #39E6FF**. Os dois nunca dividem a mesma cor de acento. Na Câmara (UM05 aprovada): aço #141B26, luz do Hélix #E8F4FF, fratura #B26CEB, borda de apoio de Umbra #B98CFF.

- **ID:** EC107
- **Arquivo(s):** `EC107_agarrar.png`, `EC107_espelho.png`, `EC107_mao.png`, `EC107_dissolver.png`
- **Finalidade no jogo:** a cena interativa do fim: o Eco agarra Daymon pelas costas; tela dividida (o Eco espelhado no escuro); as mãos se tocam; o Eco se desfaz em fumaça que entra nas faixas do traje (que ficam violeta por um instante e voltam ao ciano).
- **Ficha aprovada de referência:** UM03 aprovada (`colaboracao/entregas/UM03/`: ficha do Eco, formas e colosso)
- **Escala:** 1,0 D (Daymon e Eco juntos)
- **Orientação:** de perfil, olhando para a **direita** (o jogo espelha)
- **Âncora e pivô:** o apoio dos pés do Daymon fixo em todas as células (x 384, y 496)
- **Estados e quadros:** agarrar 6 · espelho 6 (loop; o Eco no escuro, refletido) · estender a mão 6 (Daymon e Eco, em células separadas) · dissolver 10 (inclui as faixas do traje violeta → ciano)
- **Dimensões e grade:** células de **768 × 512 px**
- **Fundo:** transparente (PNG RGBA), sem sombra projetada e sem texto.
- **Antes de apresentar, confira:** cada quadro com a mesma escala e o mesmo ponto de apoio; nada cortado na borda da célula; a sequência lida em loop (quando for loop) sem salto; a mesma peça reduzida a ~91 px de Daymon continua legível sobre a faixa de cena de pior contraste da UM05.
- **Entrega:** apresente ao João Marcelo e **só suba depois da aprovação explícita dele**. Coloque os PNGs em `colaboracao/entregas/EC107/` com um `ENTREGA.md` (lista de quadros, âncoras medidas em pixels, cores por material, a tabela da DA-02 com meta e resultado, confirmação da aprovação, SHA-256 de cada PNG e o que não conseguiu cumprir). Atualize a linha EC107 do `colaboracao/STATUS.md` para `ENTREGUE` e faça o commit com prefixo `[arte]`.
````

---

## CC50: Fundo da Câmara Central

````markdown
**[CC50] Fundo da Câmara Central**

Você é o diretor de arte do Warp Fracture. Siga a DA-01 (`colaboracao/entregas/00_padrao_visual/PADRAO_VISUAL_OFICIAL.md`), a régua **DA-02** (`DA-02_CONSISTENCIA.md`), a receita de cena **DA-03** (`DA-03_RECEITA_DE_CENA.md`) e a assinatura de estilo **DA-04** (`DA-04_ASSINATURA_DE_ESTILO.md`), todas na mesma pasta. Elas prevalecem sobre este pedido. Esta é uma peça de **produção**: vai direto para o jogo, então o desenho, as cores e o acabamento são os da ficha aprovada indicada abaixo, com bordas suaves e pintadas como a ficha oficial do Daymon (nada de polígono serrilhado nem pixel art). Use as **âncoras, cotas e hex medidos no ENTREGA.md da ficha aprovada**; se este pedido e a ficha divergirem num número, vale a ficha e você avisa no ENTREGA.md.

**Final: Câmara Central do Hélix.** Daymon volta ao laboratório com os quatro fragmentos. O Hélix está tomado pelas fraturas: rachaduras roxas atravessam o teto e **ilhas negras de Umbra flutuam dentro dos corredores**. A Câmara é uma sala circular em volta da **Máquina de Dobra** (um anel vertical de ~700 px de jogo com quatro soquetes: Verdâmia lima, Ferrumgrado âmbar, Nivária rosa, Umbra violeta). Ali o jogador enfrenta o **Eco**, a cópia de Daymon que ficou presa em Umbra, trocando livremente entre as cinco formas (humano, Lince-Vagalume, Autômato, Yeti e Espectro). No Ato II a arena **se dobra** em cada universo; no Ato III o jogador sobe pelo **Poço da Máquina**. Tom: clímax, depois alívio e esperança. Roteiro: `docs/fases/umbra_final/roteiro_fase4_e_final.md` (branch `dev/fase-final`).

Régua DA-02 (resumo):
- **Escala (R1):** D = 400 px = altura do Daymon; no jogo o Daymon tem ~91 px (fator 0,2275), sempre em escala uniforme. Inimigos terrestres 0,55–1,00 D; voadores com A ≥ 0,55 D ou L ≥ 0,70 D; chefes 2,5–3,5 D; interativos 0,5–1,5 D.
- **Contorno (R3, R9):** em personagens e inimigos, traço escuro em no máximo 50% do perímetro externo, cedendo à luz de recorte; objetos inertes podem fechar a borda com traço fino. Só as amostras frias `#101923`, `#1D2A3C`, `#253045`, `#302389`, `#372E4C`, nunca preto. Espessura mediana ≤ 4 px e P90 ≤ 6 px na escala D = 400.
- **Tons e saturação (R4, R5):** 2–3 tons por material dominante, 1 em detalhes; até 12 cores efetivas por figura; volume por planos chapados, sem textura espalhada nem degradê; S médio 0,20–0,55; S > 0,80 em até 10% da área sólida, só em energia e perigo.
- **Cena (R6):** fundo jogável com luma média ≤ 0,20; figura com ≥ 0,10 de diferença de luma em ⅔ do contorno. **Em Umbra a luz é o perigo:** os halos dourados das luzes só aparecem nas próprias fontes e nos feixes, nunca espalhados pelo cenário.
- **Foco dos inimigos (R7):** região focal de 4–10% da silhueta, ≥ 0,20 de luma acima do entorno, em **vermelho de perigo #E0303A**, indicando para onde o inimigo ataca.
- **Construção (R10) e montagem (R11):** planos grandes, detalhe só onde há função, luz de recorte numa direção só; a peça é aprovada como entra no jogo.

Paleta da final: o Hélix da Prancha de Elementos (azul-aço #0A1220, #141B26, #1E2A3A, #3A4A5E; luz #E8F4FF; ciano #2EC7E6) com as fraturas roxas mais fortes (#6B2FA8 → #B26CEB) e as ilhas de Umbra (#1A1730 / #2C2650, borda #B98CFF). Cores dos soquetes e das dobras: **Verdâmia lima #A6E05A**, **Ferrumgrado âmbar #F2B24C**, **Nivária rosa #FF8FD0**, **Umbra violeta #9D6BFF**. **O Eco no final** (UM03 aprovada) é roxo-grafite (#1E1430, #2E1F4A, #4A3270) com recorte frio #715C92, olhos e centro #F2E9FF e a rachadura **magenta #C04BFF** (decisão D13); o Daymon e as formas dele mantêm o **ciano #39E6FF**. Os dois nunca dividem a mesma cor de acento. Na Câmara (UM05 aprovada): aço #141B26, luz do Hélix #E8F4FF, fratura #B26CEB, borda de apoio de Umbra #B98CFF.

- **ID:** CC50
- **Arquivo(s):** `CC50_*.png` (um PNG por peça, nomes descritivos)
- **Finalidade no jogo:** Fundo da Câmara Central (Câmara Central, seção 7 do roteiro). Substitui o placeholder desenhado por código.
- **Ficha aprovada de referência:** UM05 aprovada (`colaboracao/entregas/UM05/`: prancha da Câmara e **`UM05_esquema_arena.png`, com as cotas da arena e do Poço que o jogo usa**)
- **Escala:** medidas de jogo na UM05; entregue a 2× da escala de jogo
- **Orientação:** lateral
- **Âncora e pivô:** linha de apoio e bordas de encaixe marcadas em cada peça
- **Estados e quadros:** camadas 1–3 da DA-03: o salão circular, as paredes do Hélix com fraturas, cabos e passarelas ao fundo; uma variação **escurecida** para o Ato III
- **Dimensões e grade:** fundo 3.200 × 1.800 px a 2×, duas variações
- **Fundo:** opaco (é a camada de fundo), sem texto.
- **Antes de apresentar, confira:** monte a prancha de cena `CC50_cena.png` (1920 × 1080) com a peça montada no jogo ao lado de uma cena aprovada do Laboratório e de Verdâmia, com a silhueta do Espectro (ou do Daymon) a ~91 px; a luma média do fundo jogável ≤ 0,20; a figura se lê em ⅔ do contorno; parece o mesmo jogo.
- **Entrega:** apresente ao João Marcelo e **só suba depois da aprovação explícita dele**. Coloque os PNGs em `colaboracao/entregas/CC50/` com um `ENTREGA.md` (lista de quadros, âncoras medidas em pixels, cores por material, a tabela da DA-02 com meta e resultado, confirmação da aprovação, SHA-256 de cada PNG e o que não conseguiu cumprir). Atualize a linha CC50 do `colaboracao/STATUS.md` para `ENTREGUE` e faça o commit com prefixo `[arte]`.
````

---

## CC51: Máquina de Dobra animada

````markdown
**[CC51] Máquina de Dobra animada**

Você é o diretor de arte do Warp Fracture. Siga a DA-01 (`colaboracao/entregas/00_padrao_visual/PADRAO_VISUAL_OFICIAL.md`), a régua **DA-02** (`DA-02_CONSISTENCIA.md`), a receita de cena **DA-03** (`DA-03_RECEITA_DE_CENA.md`) e a assinatura de estilo **DA-04** (`DA-04_ASSINATURA_DE_ESTILO.md`), todas na mesma pasta. Elas prevalecem sobre este pedido. Esta é uma peça de **produção**: vai direto para o jogo, então o desenho, as cores e o acabamento são os da ficha aprovada indicada abaixo, com bordas suaves e pintadas como a ficha oficial do Daymon (nada de polígono serrilhado nem pixel art). Use as **âncoras, cotas e hex medidos no ENTREGA.md da ficha aprovada**; se este pedido e a ficha divergirem num número, vale a ficha e você avisa no ENTREGA.md.

**Final: Câmara Central do Hélix.** Daymon volta ao laboratório com os quatro fragmentos. O Hélix está tomado pelas fraturas: rachaduras roxas atravessam o teto e **ilhas negras de Umbra flutuam dentro dos corredores**. A Câmara é uma sala circular em volta da **Máquina de Dobra** (um anel vertical de ~700 px de jogo com quatro soquetes: Verdâmia lima, Ferrumgrado âmbar, Nivária rosa, Umbra violeta). Ali o jogador enfrenta o **Eco**, a cópia de Daymon que ficou presa em Umbra, trocando livremente entre as cinco formas (humano, Lince-Vagalume, Autômato, Yeti e Espectro). No Ato II a arena **se dobra** em cada universo; no Ato III o jogador sobe pelo **Poço da Máquina**. Tom: clímax, depois alívio e esperança. Roteiro: `docs/fases/umbra_final/roteiro_fase4_e_final.md` (branch `dev/fase-final`).

Régua DA-02 (resumo):
- **Escala (R1):** D = 400 px = altura do Daymon; no jogo o Daymon tem ~91 px (fator 0,2275), sempre em escala uniforme. Inimigos terrestres 0,55–1,00 D; voadores com A ≥ 0,55 D ou L ≥ 0,70 D; chefes 2,5–3,5 D; interativos 0,5–1,5 D.
- **Contorno (R3, R9):** em personagens e inimigos, traço escuro em no máximo 50% do perímetro externo, cedendo à luz de recorte; objetos inertes podem fechar a borda com traço fino. Só as amostras frias `#101923`, `#1D2A3C`, `#253045`, `#302389`, `#372E4C`, nunca preto. Espessura mediana ≤ 4 px e P90 ≤ 6 px na escala D = 400.
- **Tons e saturação (R4, R5):** 2–3 tons por material dominante, 1 em detalhes; até 12 cores efetivas por figura; volume por planos chapados, sem textura espalhada nem degradê; S médio 0,20–0,55; S > 0,80 em até 10% da área sólida, só em energia e perigo.
- **Cena (R6):** fundo jogável com luma média ≤ 0,20; figura com ≥ 0,10 de diferença de luma em ⅔ do contorno. **Em Umbra a luz é o perigo:** os halos dourados das luzes só aparecem nas próprias fontes e nos feixes, nunca espalhados pelo cenário.
- **Foco dos inimigos (R7):** região focal de 4–10% da silhueta, ≥ 0,20 de luma acima do entorno, em **vermelho de perigo #E0303A**, indicando para onde o inimigo ataca.
- **Construção (R10) e montagem (R11):** planos grandes, detalhe só onde há função, luz de recorte numa direção só; a peça é aprovada como entra no jogo.

Paleta da final: o Hélix da Prancha de Elementos (azul-aço #0A1220, #141B26, #1E2A3A, #3A4A5E; luz #E8F4FF; ciano #2EC7E6) com as fraturas roxas mais fortes (#6B2FA8 → #B26CEB) e as ilhas de Umbra (#1A1730 / #2C2650, borda #B98CFF). Cores dos soquetes e das dobras: **Verdâmia lima #A6E05A**, **Ferrumgrado âmbar #F2B24C**, **Nivária rosa #FF8FD0**, **Umbra violeta #9D6BFF**. **O Eco no final** (UM03 aprovada) é roxo-grafite (#1E1430, #2E1F4A, #4A3270) com recorte frio #715C92, olhos e centro #F2E9FF e a rachadura **magenta #C04BFF** (decisão D13); o Daymon e as formas dele mantêm o **ciano #39E6FF**. Os dois nunca dividem a mesma cor de acento. Na Câmara (UM05 aprovada): aço #141B26, luz do Hélix #E8F4FF, fratura #B26CEB, borda de apoio de Umbra #B98CFF.

- **ID:** CC51
- **Arquivo(s):** `CC51_*.png` (um PNG por peça, nomes descritivos)
- **Finalidade no jogo:** Máquina de Dobra animada (Câmara Central, seção 7 do roteiro). Substitui o placeholder desenhado por código.
- **Ficha aprovada de referência:** UM05 aprovada (`colaboracao/entregas/UM05/`: prancha da Câmara e **`UM05_esquema_arena.png`, com as cotas da arena e do Poço que o jogo usa**)
- **Escala:** medidas de jogo na UM05; entregue a 2× da escala de jogo
- **Orientação:** lateral
- **Âncora e pivô:** linha de apoio e bordas de encaixe marcadas em cada peça
- **Estados e quadros:** anel parado 1 · soquete acendendo 6 × 4 cores · núcleo rasgando 8 · rasgo aberto 6 (loop) · inversão 10 (o anel gira ao contrário e se fecha)
- **Dimensões e grade:** anel 1.600 × 1.600 a 2×; soquetes 256 × 256
- **Fundo:** transparente (PNG RGBA), sem sombra projetada e sem texto.
- **Antes de apresentar, confira:** cada quadro com a mesma escala e o mesmo ponto de apoio; nada cortado na borda da célula; a sequência lida em loop (quando for loop) sem salto; a mesma peça reduzida a ~91 px de Daymon continua legível sobre a faixa de cena de pior contraste da UM05.
- **Entrega:** apresente ao João Marcelo e **só suba depois da aprovação explícita dele**. Coloque os PNGs em `colaboracao/entregas/CC51/` com um `ENTREGA.md` (lista de quadros, âncoras medidas em pixels, cores por material, a tabela da DA-02 com meta e resultado, confirmação da aprovação, SHA-256 de cada PNG e o que não conseguiu cumprir). Atualize a linha CC51 do `colaboracao/STATUS.md` para `ENTREGUE` e faça o commit com prefixo `[arte]`.
````

---

## CC52: Arena: chão e plataformas nas quatro dobras

````markdown
**[CC52] Arena: chão e plataformas nas quatro dobras**

Você é o diretor de arte do Warp Fracture. Siga a DA-01 (`colaboracao/entregas/00_padrao_visual/PADRAO_VISUAL_OFICIAL.md`), a régua **DA-02** (`DA-02_CONSISTENCIA.md`), a receita de cena **DA-03** (`DA-03_RECEITA_DE_CENA.md`) e a assinatura de estilo **DA-04** (`DA-04_ASSINATURA_DE_ESTILO.md`), todas na mesma pasta. Elas prevalecem sobre este pedido. Esta é uma peça de **produção**: vai direto para o jogo, então o desenho, as cores e o acabamento são os da ficha aprovada indicada abaixo, com bordas suaves e pintadas como a ficha oficial do Daymon (nada de polígono serrilhado nem pixel art). Use as **âncoras, cotas e hex medidos no ENTREGA.md da ficha aprovada**; se este pedido e a ficha divergirem num número, vale a ficha e você avisa no ENTREGA.md.

**Final: Câmara Central do Hélix.** Daymon volta ao laboratório com os quatro fragmentos. O Hélix está tomado pelas fraturas: rachaduras roxas atravessam o teto e **ilhas negras de Umbra flutuam dentro dos corredores**. A Câmara é uma sala circular em volta da **Máquina de Dobra** (um anel vertical de ~700 px de jogo com quatro soquetes: Verdâmia lima, Ferrumgrado âmbar, Nivária rosa, Umbra violeta). Ali o jogador enfrenta o **Eco**, a cópia de Daymon que ficou presa em Umbra, trocando livremente entre as cinco formas (humano, Lince-Vagalume, Autômato, Yeti e Espectro). No Ato II a arena **se dobra** em cada universo; no Ato III o jogador sobe pelo **Poço da Máquina**. Tom: clímax, depois alívio e esperança. Roteiro: `docs/fases/umbra_final/roteiro_fase4_e_final.md` (branch `dev/fase-final`).

Régua DA-02 (resumo):
- **Escala (R1):** D = 400 px = altura do Daymon; no jogo o Daymon tem ~91 px (fator 0,2275), sempre em escala uniforme. Inimigos terrestres 0,55–1,00 D; voadores com A ≥ 0,55 D ou L ≥ 0,70 D; chefes 2,5–3,5 D; interativos 0,5–1,5 D.
- **Contorno (R3, R9):** em personagens e inimigos, traço escuro em no máximo 50% do perímetro externo, cedendo à luz de recorte; objetos inertes podem fechar a borda com traço fino. Só as amostras frias `#101923`, `#1D2A3C`, `#253045`, `#302389`, `#372E4C`, nunca preto. Espessura mediana ≤ 4 px e P90 ≤ 6 px na escala D = 400.
- **Tons e saturação (R4, R5):** 2–3 tons por material dominante, 1 em detalhes; até 12 cores efetivas por figura; volume por planos chapados, sem textura espalhada nem degradê; S médio 0,20–0,55; S > 0,80 em até 10% da área sólida, só em energia e perigo.
- **Cena (R6):** fundo jogável com luma média ≤ 0,20; figura com ≥ 0,10 de diferença de luma em ⅔ do contorno. **Em Umbra a luz é o perigo:** os halos dourados das luzes só aparecem nas próprias fontes e nos feixes, nunca espalhados pelo cenário.
- **Foco dos inimigos (R7):** região focal de 4–10% da silhueta, ≥ 0,20 de luma acima do entorno, em **vermelho de perigo #E0303A**, indicando para onde o inimigo ataca.
- **Construção (R10) e montagem (R11):** planos grandes, detalhe só onde há função, luz de recorte numa direção só; a peça é aprovada como entra no jogo.

Paleta da final: o Hélix da Prancha de Elementos (azul-aço #0A1220, #141B26, #1E2A3A, #3A4A5E; luz #E8F4FF; ciano #2EC7E6) com as fraturas roxas mais fortes (#6B2FA8 → #B26CEB) e as ilhas de Umbra (#1A1730 / #2C2650, borda #B98CFF). Cores dos soquetes e das dobras: **Verdâmia lima #A6E05A**, **Ferrumgrado âmbar #F2B24C**, **Nivária rosa #FF8FD0**, **Umbra violeta #9D6BFF**. **O Eco no final** (UM03 aprovada) é roxo-grafite (#1E1430, #2E1F4A, #4A3270) com recorte frio #715C92, olhos e centro #F2E9FF e a rachadura **magenta #C04BFF** (decisão D13); o Daymon e as formas dele mantêm o **ciano #39E6FF**. Os dois nunca dividem a mesma cor de acento. Na Câmara (UM05 aprovada): aço #141B26, luz do Hélix #E8F4FF, fratura #B26CEB, borda de apoio de Umbra #B98CFF.

- **ID:** CC52
- **Arquivo(s):** `CC52_*.png` (um PNG por peça, nomes descritivos)
- **Finalidade no jogo:** Arena: chão e plataformas nas quatro dobras (Câmara Central, seção 7 do roteiro). Substitui o placeholder desenhado por código.
- **Ficha aprovada de referência:** UM05 aprovada (`colaboracao/entregas/UM05/`: prancha da Câmara e **`UM05_esquema_arena.png`, com as cotas da arena e do Poço que o jogo usa**)
- **Escala:** medidas de jogo na UM05; entregue a 2× da escala de jogo
- **Orientação:** lateral
- **Âncora e pivô:** linha de apoio e bordas de encaixe marcadas em cada peça
- **Estados e quadros:** para cada dobra (Hélix base, Verdâmia, Ferrumgrado, Nivária, Umbra): chão (tile repetível), plataforma suspensa de 200 px de jogo, borda de parede; mais a **costura** entre duas dobras (8 quadros, anda) e as peças de dobra: paredes de cogumelo, esteira (8, loop), prensa, estalactites, ilhas de teto, lâmpada
- **Dimensões e grade:** tiles 512 × 256; plataformas 1.024 × 192; peças em células de 512 × 512 a 1.024 × 1.024
- **Fundo:** transparente (PNG RGBA), sem sombra projetada e sem texto.
- **Antes de apresentar, confira:** monte a prancha de cena `CC52_cena.png` (1920 × 1080) com a peça montada no jogo ao lado de uma cena aprovada do Laboratório e de Verdâmia, com a silhueta do Espectro (ou do Daymon) a ~91 px; a luma média do fundo jogável ≤ 0,20; a figura se lê em ⅔ do contorno; parece o mesmo jogo.
- **Entrega:** apresente ao João Marcelo e **só suba depois da aprovação explícita dele**. Coloque os PNGs em `colaboracao/entregas/CC52/` com um `ENTREGA.md` (lista de quadros, âncoras medidas em pixels, cores por material, a tabela da DA-02 com meta e resultado, confirmação da aprovação, SHA-256 de cada PNG e o que não conseguiu cumprir). Atualize a linha CC52 do `colaboracao/STATUS.md` para `ENTREGUE` e faça o commit com prefixo `[arte]`.
````

---

## CC53: Poço da Máquina

````markdown
**[CC53] Poço da Máquina**

Você é o diretor de arte do Warp Fracture. Siga a DA-01 (`colaboracao/entregas/00_padrao_visual/PADRAO_VISUAL_OFICIAL.md`), a régua **DA-02** (`DA-02_CONSISTENCIA.md`), a receita de cena **DA-03** (`DA-03_RECEITA_DE_CENA.md`) e a assinatura de estilo **DA-04** (`DA-04_ASSINATURA_DE_ESTILO.md`), todas na mesma pasta. Elas prevalecem sobre este pedido. Esta é uma peça de **produção**: vai direto para o jogo, então o desenho, as cores e o acabamento são os da ficha aprovada indicada abaixo, com bordas suaves e pintadas como a ficha oficial do Daymon (nada de polígono serrilhado nem pixel art). Use as **âncoras, cotas e hex medidos no ENTREGA.md da ficha aprovada**; se este pedido e a ficha divergirem num número, vale a ficha e você avisa no ENTREGA.md.

**Final: Câmara Central do Hélix.** Daymon volta ao laboratório com os quatro fragmentos. O Hélix está tomado pelas fraturas: rachaduras roxas atravessam o teto e **ilhas negras de Umbra flutuam dentro dos corredores**. A Câmara é uma sala circular em volta da **Máquina de Dobra** (um anel vertical de ~700 px de jogo com quatro soquetes: Verdâmia lima, Ferrumgrado âmbar, Nivária rosa, Umbra violeta). Ali o jogador enfrenta o **Eco**, a cópia de Daymon que ficou presa em Umbra, trocando livremente entre as cinco formas (humano, Lince-Vagalume, Autômato, Yeti e Espectro). No Ato II a arena **se dobra** em cada universo; no Ato III o jogador sobe pelo **Poço da Máquina**. Tom: clímax, depois alívio e esperança. Roteiro: `docs/fases/umbra_final/roteiro_fase4_e_final.md` (branch `dev/fase-final`).

Régua DA-02 (resumo):
- **Escala (R1):** D = 400 px = altura do Daymon; no jogo o Daymon tem ~91 px (fator 0,2275), sempre em escala uniforme. Inimigos terrestres 0,55–1,00 D; voadores com A ≥ 0,55 D ou L ≥ 0,70 D; chefes 2,5–3,5 D; interativos 0,5–1,5 D.
- **Contorno (R3, R9):** em personagens e inimigos, traço escuro em no máximo 50% do perímetro externo, cedendo à luz de recorte; objetos inertes podem fechar a borda com traço fino. Só as amostras frias `#101923`, `#1D2A3C`, `#253045`, `#302389`, `#372E4C`, nunca preto. Espessura mediana ≤ 4 px e P90 ≤ 6 px na escala D = 400.
- **Tons e saturação (R4, R5):** 2–3 tons por material dominante, 1 em detalhes; até 12 cores efetivas por figura; volume por planos chapados, sem textura espalhada nem degradê; S médio 0,20–0,55; S > 0,80 em até 10% da área sólida, só em energia e perigo.
- **Cena (R6):** fundo jogável com luma média ≤ 0,20; figura com ≥ 0,10 de diferença de luma em ⅔ do contorno. **Em Umbra a luz é o perigo:** os halos dourados das luzes só aparecem nas próprias fontes e nos feixes, nunca espalhados pelo cenário.
- **Foco dos inimigos (R7):** região focal de 4–10% da silhueta, ≥ 0,20 de luma acima do entorno, em **vermelho de perigo #E0303A**, indicando para onde o inimigo ataca.
- **Construção (R10) e montagem (R11):** planos grandes, detalhe só onde há função, luz de recorte numa direção só; a peça é aprovada como entra no jogo.

Paleta da final: o Hélix da Prancha de Elementos (azul-aço #0A1220, #141B26, #1E2A3A, #3A4A5E; luz #E8F4FF; ciano #2EC7E6) com as fraturas roxas mais fortes (#6B2FA8 → #B26CEB) e as ilhas de Umbra (#1A1730 / #2C2650, borda #B98CFF). Cores dos soquetes e das dobras: **Verdâmia lima #A6E05A**, **Ferrumgrado âmbar #F2B24C**, **Nivária rosa #FF8FD0**, **Umbra violeta #9D6BFF**. **O Eco no final** (UM03 aprovada) é roxo-grafite (#1E1430, #2E1F4A, #4A3270) com recorte frio #715C92, olhos e centro #F2E9FF e a rachadura **magenta #C04BFF** (decisão D13); o Daymon e as formas dele mantêm o **ciano #39E6FF**. Os dois nunca dividem a mesma cor de acento. Na Câmara (UM05 aprovada): aço #141B26, luz do Hélix #E8F4FF, fratura #B26CEB, borda de apoio de Umbra #B98CFF.

- **ID:** CC53
- **Arquivo(s):** `CC53_*.png` (um PNG por peça, nomes descritivos)
- **Finalidade no jogo:** Poço da Máquina (Câmara Central, seção 7 do roteiro). Substitui o placeholder desenhado por código.
- **Ficha aprovada de referência:** UM05 aprovada (`colaboracao/entregas/UM05/`: prancha da Câmara e **`UM05_esquema_arena.png`, com as cotas da arena e do Poço que o jogo usa**)
- **Escala:** medidas de jogo na UM05; entregue a 2× da escala de jogo
- **Orientação:** lateral
- **Âncora e pivô:** linha de apoio e bordas de encaixe marcadas em cada peça
- **Estados e quadros:** quatro trechos tileáveis na vertical (Verdâmia: paredes de cogumelo paralelas; Ferrumgrado: trilhos magnéticos no teto; Nivária: ganchos de gelo; Umbra: ilhas alternadas de chão e teto), as paredes do poço por dentro da máquina e a transição entre trechos
- **Dimensões e grade:** trechos de 1.800 × 1.600 px a 2× (900 × 800 de jogo), repetíveis na vertical
- **Fundo:** transparente (PNG RGBA), sem sombra projetada e sem texto.
- **Antes de apresentar, confira:** monte a prancha de cena `CC53_cena.png` (1920 × 1080) com a peça montada no jogo ao lado de uma cena aprovada do Laboratório e de Verdâmia, com a silhueta do Espectro (ou do Daymon) a ~91 px; a luma média do fundo jogável ≤ 0,20; a figura se lê em ⅔ do contorno; parece o mesmo jogo.
- **Entrega:** apresente ao João Marcelo e **só suba depois da aprovação explícita dele**. Coloque os PNGs em `colaboracao/entregas/CC53/` com um `ENTREGA.md` (lista de quadros, âncoras medidas em pixels, cores por material, a tabela da DA-02 com meta e resultado, confirmação da aprovação, SHA-256 de cada PNG e o que não conseguiu cumprir). Atualize a linha CC53 do `colaboracao/STATUS.md` para `ENTREGUE` e faça o commit com prefixo `[arte]`.
````

---

## CC54: Corredor do Hélix fraturado

````markdown
**[CC54] Corredor do Hélix fraturado**

Você é o diretor de arte do Warp Fracture. Siga a DA-01 (`colaboracao/entregas/00_padrao_visual/PADRAO_VISUAL_OFICIAL.md`), a régua **DA-02** (`DA-02_CONSISTENCIA.md`), a receita de cena **DA-03** (`DA-03_RECEITA_DE_CENA.md`) e a assinatura de estilo **DA-04** (`DA-04_ASSINATURA_DE_ESTILO.md`), todas na mesma pasta. Elas prevalecem sobre este pedido. Esta é uma peça de **produção**: vai direto para o jogo, então o desenho, as cores e o acabamento são os da ficha aprovada indicada abaixo, com bordas suaves e pintadas como a ficha oficial do Daymon (nada de polígono serrilhado nem pixel art). Use as **âncoras, cotas e hex medidos no ENTREGA.md da ficha aprovada**; se este pedido e a ficha divergirem num número, vale a ficha e você avisa no ENTREGA.md.

**Final: Câmara Central do Hélix.** Daymon volta ao laboratório com os quatro fragmentos. O Hélix está tomado pelas fraturas: rachaduras roxas atravessam o teto e **ilhas negras de Umbra flutuam dentro dos corredores**. A Câmara é uma sala circular em volta da **Máquina de Dobra** (um anel vertical de ~700 px de jogo com quatro soquetes: Verdâmia lima, Ferrumgrado âmbar, Nivária rosa, Umbra violeta). Ali o jogador enfrenta o **Eco**, a cópia de Daymon que ficou presa em Umbra, trocando livremente entre as cinco formas (humano, Lince-Vagalume, Autômato, Yeti e Espectro). No Ato II a arena **se dobra** em cada universo; no Ato III o jogador sobe pelo **Poço da Máquina**. Tom: clímax, depois alívio e esperança. Roteiro: `docs/fases/umbra_final/roteiro_fase4_e_final.md` (branch `dev/fase-final`).

Régua DA-02 (resumo):
- **Escala (R1):** D = 400 px = altura do Daymon; no jogo o Daymon tem ~91 px (fator 0,2275), sempre em escala uniforme. Inimigos terrestres 0,55–1,00 D; voadores com A ≥ 0,55 D ou L ≥ 0,70 D; chefes 2,5–3,5 D; interativos 0,5–1,5 D.
- **Contorno (R3, R9):** em personagens e inimigos, traço escuro em no máximo 50% do perímetro externo, cedendo à luz de recorte; objetos inertes podem fechar a borda com traço fino. Só as amostras frias `#101923`, `#1D2A3C`, `#253045`, `#302389`, `#372E4C`, nunca preto. Espessura mediana ≤ 4 px e P90 ≤ 6 px na escala D = 400.
- **Tons e saturação (R4, R5):** 2–3 tons por material dominante, 1 em detalhes; até 12 cores efetivas por figura; volume por planos chapados, sem textura espalhada nem degradê; S médio 0,20–0,55; S > 0,80 em até 10% da área sólida, só em energia e perigo.
- **Cena (R6):** fundo jogável com luma média ≤ 0,20; figura com ≥ 0,10 de diferença de luma em ⅔ do contorno. **Em Umbra a luz é o perigo:** os halos dourados das luzes só aparecem nas próprias fontes e nos feixes, nunca espalhados pelo cenário.
- **Foco dos inimigos (R7):** região focal de 4–10% da silhueta, ≥ 0,20 de luma acima do entorno, em **vermelho de perigo #E0303A**, indicando para onde o inimigo ataca.
- **Construção (R10) e montagem (R11):** planos grandes, detalhe só onde há função, luz de recorte numa direção só; a peça é aprovada como entra no jogo.

Paleta da final: o Hélix da Prancha de Elementos (azul-aço #0A1220, #141B26, #1E2A3A, #3A4A5E; luz #E8F4FF; ciano #2EC7E6) com as fraturas roxas mais fortes (#6B2FA8 → #B26CEB) e as ilhas de Umbra (#1A1730 / #2C2650, borda #B98CFF). Cores dos soquetes e das dobras: **Verdâmia lima #A6E05A**, **Ferrumgrado âmbar #F2B24C**, **Nivária rosa #FF8FD0**, **Umbra violeta #9D6BFF**. **O Eco no final** (UM03 aprovada) é roxo-grafite (#1E1430, #2E1F4A, #4A3270) com recorte frio #715C92, olhos e centro #F2E9FF e a rachadura **magenta #C04BFF** (decisão D13); o Daymon e as formas dele mantêm o **ciano #39E6FF**. Os dois nunca dividem a mesma cor de acento. Na Câmara (UM05 aprovada): aço #141B26, luz do Hélix #E8F4FF, fratura #B26CEB, borda de apoio de Umbra #B98CFF.

- **ID:** CC54
- **Arquivo(s):** `CC54_*.png` (um PNG por peça, nomes descritivos)
- **Finalidade no jogo:** Corredor do Hélix fraturado (Câmara Central, seção 7 do roteiro). Substitui o placeholder desenhado por código.
- **Ficha aprovada de referência:** UM05 aprovada (`colaboracao/entregas/UM05/`: prancha da Câmara e **`UM05_esquema_arena.png`, com as cotas da arena e do Poço que o jogo usa**)
- **Escala:** medidas de jogo na UM05; entregue a 2× da escala de jogo
- **Orientação:** lateral
- **Âncora e pivô:** linha de apoio e bordas de encaixe marcadas em cada peça
- **Estados e quadros:** peças para montar o corredor de chegada: paredes e teto do Hélix com rachaduras roxas fortes, ilhas de Umbra flutuando **dentro** do laboratório (3 tamanhos), o Receptáculo com 4 fragmentos, a porta da Câmara
- **Dimensões e grade:** células de 512 × 512 a 1.024 × 1.024
- **Fundo:** transparente (PNG RGBA), sem sombra projetada e sem texto.
- **Antes de apresentar, confira:** monte a prancha de cena `CC54_cena.png` (1920 × 1080) com a peça montada no jogo ao lado de uma cena aprovada do Laboratório e de Verdâmia, com a silhueta do Espectro (ou do Daymon) a ~91 px; a luma média do fundo jogável ≤ 0,20; a figura se lê em ⅔ do contorno; parece o mesmo jogo.
- **Entrega:** apresente ao João Marcelo e **só suba depois da aprovação explícita dele**. Coloque os PNGs em `colaboracao/entregas/CC54/` com um `ENTREGA.md` (lista de quadros, âncoras medidas em pixels, cores por material, a tabela da DA-02 com meta e resultado, confirmação da aprovação, SHA-256 de cada PNG e o que não conseguiu cumprir). Atualize a linha CC54 do `colaboracao/STATUS.md` para `ENTREGUE` e faça o commit com prefixo `[arte]`.
````

---

## CC55: HUD da final: Seletor de Dobra, ciclo e barras

````markdown
**[CC55] HUD da final: Seletor de Dobra, ciclo e barras**

Você é o diretor de arte do Warp Fracture. Siga a DA-01 (`colaboracao/entregas/00_padrao_visual/PADRAO_VISUAL_OFICIAL.md`), a régua **DA-02** (`DA-02_CONSISTENCIA.md`), a receita de cena **DA-03** (`DA-03_RECEITA_DE_CENA.md`) e a assinatura de estilo **DA-04** (`DA-04_ASSINATURA_DE_ESTILO.md`), todas na mesma pasta. Elas prevalecem sobre este pedido. Esta é uma peça de **produção**: vai direto para o jogo, então o desenho, as cores e o acabamento são os da ficha aprovada indicada abaixo, com bordas suaves e pintadas como a ficha oficial do Daymon (nada de polígono serrilhado nem pixel art). Use as **âncoras, cotas e hex medidos no ENTREGA.md da ficha aprovada**; se este pedido e a ficha divergirem num número, vale a ficha e você avisa no ENTREGA.md.

**Final: Câmara Central do Hélix.** Daymon volta ao laboratório com os quatro fragmentos. O Hélix está tomado pelas fraturas: rachaduras roxas atravessam o teto e **ilhas negras de Umbra flutuam dentro dos corredores**. A Câmara é uma sala circular em volta da **Máquina de Dobra** (um anel vertical de ~700 px de jogo com quatro soquetes: Verdâmia lima, Ferrumgrado âmbar, Nivária rosa, Umbra violeta). Ali o jogador enfrenta o **Eco**, a cópia de Daymon que ficou presa em Umbra, trocando livremente entre as cinco formas (humano, Lince-Vagalume, Autômato, Yeti e Espectro). No Ato II a arena **se dobra** em cada universo; no Ato III o jogador sobe pelo **Poço da Máquina**. Tom: clímax, depois alívio e esperança. Roteiro: `docs/fases/umbra_final/roteiro_fase4_e_final.md` (branch `dev/fase-final`).

Régua DA-02 (resumo):
- **Escala (R1):** D = 400 px = altura do Daymon; no jogo o Daymon tem ~91 px (fator 0,2275), sempre em escala uniforme. Inimigos terrestres 0,55–1,00 D; voadores com A ≥ 0,55 D ou L ≥ 0,70 D; chefes 2,5–3,5 D; interativos 0,5–1,5 D.
- **Contorno (R3, R9):** em personagens e inimigos, traço escuro em no máximo 50% do perímetro externo, cedendo à luz de recorte; objetos inertes podem fechar a borda com traço fino. Só as amostras frias `#101923`, `#1D2A3C`, `#253045`, `#302389`, `#372E4C`, nunca preto. Espessura mediana ≤ 4 px e P90 ≤ 6 px na escala D = 400.
- **Tons e saturação (R4, R5):** 2–3 tons por material dominante, 1 em detalhes; até 12 cores efetivas por figura; volume por planos chapados, sem textura espalhada nem degradê; S médio 0,20–0,55; S > 0,80 em até 10% da área sólida, só em energia e perigo.
- **Cena (R6):** fundo jogável com luma média ≤ 0,20; figura com ≥ 0,10 de diferença de luma em ⅔ do contorno. **Em Umbra a luz é o perigo:** os halos dourados das luzes só aparecem nas próprias fontes e nos feixes, nunca espalhados pelo cenário.
- **Foco dos inimigos (R7):** região focal de 4–10% da silhueta, ≥ 0,20 de luma acima do entorno, em **vermelho de perigo #E0303A**, indicando para onde o inimigo ataca.
- **Construção (R10) e montagem (R11):** planos grandes, detalhe só onde há função, luz de recorte numa direção só; a peça é aprovada como entra no jogo.

Paleta da final: o Hélix da Prancha de Elementos (azul-aço #0A1220, #141B26, #1E2A3A, #3A4A5E; luz #E8F4FF; ciano #2EC7E6) com as fraturas roxas mais fortes (#6B2FA8 → #B26CEB) e as ilhas de Umbra (#1A1730 / #2C2650, borda #B98CFF). Cores dos soquetes e das dobras: **Verdâmia lima #A6E05A**, **Ferrumgrado âmbar #F2B24C**, **Nivária rosa #FF8FD0**, **Umbra violeta #9D6BFF**. **O Eco no final** (UM03 aprovada) é roxo-grafite (#1E1430, #2E1F4A, #4A3270) com recorte frio #715C92, olhos e centro #F2E9FF e a rachadura **magenta #C04BFF** (decisão D13); o Daymon e as formas dele mantêm o **ciano #39E6FF**. Os dois nunca dividem a mesma cor de acento. Na Câmara (UM05 aprovada): aço #141B26, luz do Hélix #E8F4FF, fratura #B26CEB, borda de apoio de Umbra #B98CFF.

- **ID:** CC55
- **Arquivo(s):** `CC55_*.png` (um PNG por peça, nomes descritivos)
- **Finalidade no jogo:** HUD da final: Seletor de Dobra, ciclo e barras (Câmara Central, seção 7 do roteiro). Substitui o placeholder desenhado por código.
- **Ficha aprovada de referência:** UM05 aprovada (`colaboracao/entregas/UM05/`: prancha da Câmara e **`UM05_esquema_arena.png`, com as cotas da arena e do Poço que o jogo usa**)
- **Escala:** medidas de jogo na UM05; entregue a 2× da escala de jogo
- **Orientação:** frontal
- **Âncora e pivô:** linha de apoio e bordas de encaixe marcadas em cada peça
- **Estados e quadros:** roda de 5 ícones (humano, Lince, Autômato, Yeti, Espectro), cada um apagado, disponível e selecionado; o ciclo do Ato I (4 ícones em anel com setas); a barra de vida do Eco com 3 segmentos (um por ato) e o nome
- **Dimensões e grade:** ícones 96 × 96; roda 384 × 384; barra 1.200 × 64
- **Fundo:** transparente (PNG RGBA), sem sombra projetada e sem texto (o jogo escreve os nomes).
- **Antes de apresentar, confira:** cada quadro com a mesma escala e o mesmo ponto de apoio; nada cortado na borda da célula; a sequência lida em loop (quando for loop) sem salto; a mesma peça reduzida a ~91 px de Daymon continua legível sobre a faixa de cena de pior contraste da UM05.
- **Entrega:** apresente ao João Marcelo e **só suba depois da aprovação explícita dele**. Coloque os PNGs em `colaboracao/entregas/CC55/` com um `ENTREGA.md` (lista de quadros, âncoras medidas em pixels, cores por material, a tabela da DA-02 com meta e resultado, confirmação da aprovação, SHA-256 de cada PNG e o que não conseguiu cumprir). Atualize a linha CC55 do `colaboracao/STATUS.md` para `ENTREGUE` e faça o commit com prefixo `[arte]`.
````

---

## CC60: Daymon nas cenas da Câmara

````markdown
**[CC60] Daymon nas cenas da Câmara**

Você é o diretor de arte do Warp Fracture. Siga a DA-01 (`colaboracao/entregas/00_padrao_visual/PADRAO_VISUAL_OFICIAL.md`), a régua **DA-02** (`DA-02_CONSISTENCIA.md`), a receita de cena **DA-03** (`DA-03_RECEITA_DE_CENA.md`) e a assinatura de estilo **DA-04** (`DA-04_ASSINATURA_DE_ESTILO.md`), todas na mesma pasta. Elas prevalecem sobre este pedido. Esta é uma peça de **produção**: vai direto para o jogo, então o desenho, as cores e o acabamento são os da ficha aprovada indicada abaixo, com bordas suaves e pintadas como a ficha oficial do Daymon (nada de polígono serrilhado nem pixel art). Use as **âncoras, cotas e hex medidos no ENTREGA.md da ficha aprovada**; se este pedido e a ficha divergirem num número, vale a ficha e você avisa no ENTREGA.md.

**Final: Câmara Central do Hélix.** Daymon volta ao laboratório com os quatro fragmentos. O Hélix está tomado pelas fraturas: rachaduras roxas atravessam o teto e **ilhas negras de Umbra flutuam dentro dos corredores**. A Câmara é uma sala circular em volta da **Máquina de Dobra** (um anel vertical de ~700 px de jogo com quatro soquetes: Verdâmia lima, Ferrumgrado âmbar, Nivária rosa, Umbra violeta). Ali o jogador enfrenta o **Eco**, a cópia de Daymon que ficou presa em Umbra, trocando livremente entre as cinco formas (humano, Lince-Vagalume, Autômato, Yeti e Espectro). No Ato II a arena **se dobra** em cada universo; no Ato III o jogador sobe pelo **Poço da Máquina**. Tom: clímax, depois alívio e esperança. Roteiro: `docs/fases/umbra_final/roteiro_fase4_e_final.md` (branch `dev/fase-final`).

Régua DA-02 (resumo):
- **Escala (R1):** D = 400 px = altura do Daymon; no jogo o Daymon tem ~91 px (fator 0,2275), sempre em escala uniforme. Inimigos terrestres 0,55–1,00 D; voadores com A ≥ 0,55 D ou L ≥ 0,70 D; chefes 2,5–3,5 D; interativos 0,5–1,5 D.
- **Contorno (R3, R9):** em personagens e inimigos, traço escuro em no máximo 50% do perímetro externo, cedendo à luz de recorte; objetos inertes podem fechar a borda com traço fino. Só as amostras frias `#101923`, `#1D2A3C`, `#253045`, `#302389`, `#372E4C`, nunca preto. Espessura mediana ≤ 4 px e P90 ≤ 6 px na escala D = 400.
- **Tons e saturação (R4, R5):** 2–3 tons por material dominante, 1 em detalhes; até 12 cores efetivas por figura; volume por planos chapados, sem textura espalhada nem degradê; S médio 0,20–0,55; S > 0,80 em até 10% da área sólida, só em energia e perigo.
- **Cena (R6):** fundo jogável com luma média ≤ 0,20; figura com ≥ 0,10 de diferença de luma em ⅔ do contorno. **Em Umbra a luz é o perigo:** os halos dourados das luzes só aparecem nas próprias fontes e nos feixes, nunca espalhados pelo cenário.
- **Foco dos inimigos (R7):** região focal de 4–10% da silhueta, ≥ 0,20 de luma acima do entorno, em **vermelho de perigo #E0303A**, indicando para onde o inimigo ataca.
- **Construção (R10) e montagem (R11):** planos grandes, detalhe só onde há função, luz de recorte numa direção só; a peça é aprovada como entra no jogo.

Paleta da final: o Hélix da Prancha de Elementos (azul-aço #0A1220, #141B26, #1E2A3A, #3A4A5E; luz #E8F4FF; ciano #2EC7E6) com as fraturas roxas mais fortes (#6B2FA8 → #B26CEB) e as ilhas de Umbra (#1A1730 / #2C2650, borda #B98CFF). Cores dos soquetes e das dobras: **Verdâmia lima #A6E05A**, **Ferrumgrado âmbar #F2B24C**, **Nivária rosa #FF8FD0**, **Umbra violeta #9D6BFF**. **O Eco no final** (UM03 aprovada) é roxo-grafite (#1E1430, #2E1F4A, #4A3270) com recorte frio #715C92, olhos e centro #F2E9FF e a rachadura **magenta #C04BFF** (decisão D13); o Daymon e as formas dele mantêm o **ciano #39E6FF**. Os dois nunca dividem a mesma cor de acento. Na Câmara (UM05 aprovada): aço #141B26, luz do Hélix #E8F4FF, fratura #B26CEB, borda de apoio de Umbra #B98CFF.

- **ID:** CC60
- **Arquivo(s):** `CC60_instalar.png`, `CC60_alavanca.png`, `CC60_agarrado.png`, `CC60_mao.png`, `CC60_monitor.png`
- **Finalidade no jogo:** as ações de Daymon (humano) nas cenas C7–C9: instalar um fragmento no soquete, puxar a alavanca de inversão, ser agarrado, estender a mão, olhar o monitor no epílogo.
- **Ficha aprovada de referência:** a ficha oficial do Daymon e as folhas atuais (`arte_original/USADAS_NO_JOGO.md`)
- **Escala:** D = 400 px, exatamente a ficha oficial
- **Orientação:** de perfil, olhando para a **direita** (o jogo espelha)
- **Âncora e pivô:** o apoio e o pivô do ombro **no mesmo lugar das folhas atuais** do Daymon (o braço armado continua separado onde ele aparece)
- **Estados e quadros:** instalar 8 · alavanca 6 · agarrado 4 · estender a mão 6 · monitor 4
- **Dimensões e grade:** a mesma célula das folhas atuais do Daymon (`arte_original/02_Daymon_com_bracos/`)
- **Fundo:** transparente (PNG RGBA), sem sombra projetada e sem texto.
- **Antes de apresentar, confira:** cada quadro com a mesma escala e o mesmo ponto de apoio; nada cortado na borda da célula; a sequência lida em loop (quando for loop) sem salto; a mesma peça reduzida a ~91 px de Daymon continua legível sobre a faixa de cena de pior contraste da UM05.
- **Entrega:** apresente ao João Marcelo e **só suba depois da aprovação explícita dele**. Coloque os PNGs em `colaboracao/entregas/CC60/` com um `ENTREGA.md` (lista de quadros, âncoras medidas em pixels, cores por material, a tabela da DA-02 com meta e resultado, confirmação da aprovação, SHA-256 de cada PNG e o que não conseguiu cumprir). Atualize a linha CC60 do `colaboracao/STATUS.md` para `ENTREGUE` e faça o commit com prefixo `[arte]`.
````

---

## CC70: Quadros de história de Umbra

````markdown
**[CC70] Quadros de história de Umbra**

Você é o diretor de arte do Warp Fracture. Siga a DA-01 (`colaboracao/entregas/00_padrao_visual/PADRAO_VISUAL_OFICIAL.md`), a régua **DA-02** (`DA-02_CONSISTENCIA.md`), a receita de cena **DA-03** (`DA-03_RECEITA_DE_CENA.md`) e a assinatura de estilo **DA-04** (`DA-04_ASSINATURA_DE_ESTILO.md`), todas na mesma pasta. Elas prevalecem sobre este pedido. Esta é uma peça de **produção**: vai direto para o jogo, então o desenho, as cores e o acabamento são os da ficha aprovada indicada abaixo, com bordas suaves e pintadas como a ficha oficial do Daymon (nada de polígono serrilhado nem pixel art). Use as **âncoras, cotas e hex medidos no ENTREGA.md da ficha aprovada**; se este pedido e a ficha divergirem num número, vale a ficha e você avisa no ENTREGA.md.

**Final: Câmara Central do Hélix.** Daymon volta ao laboratório com os quatro fragmentos. O Hélix está tomado pelas fraturas: rachaduras roxas atravessam o teto e **ilhas negras de Umbra flutuam dentro dos corredores**. A Câmara é uma sala circular em volta da **Máquina de Dobra** (um anel vertical de ~700 px de jogo com quatro soquetes: Verdâmia lima, Ferrumgrado âmbar, Nivária rosa, Umbra violeta). Ali o jogador enfrenta o **Eco**, a cópia de Daymon que ficou presa em Umbra, trocando livremente entre as cinco formas (humano, Lince-Vagalume, Autômato, Yeti e Espectro). No Ato II a arena **se dobra** em cada universo; no Ato III o jogador sobe pelo **Poço da Máquina**. Tom: clímax, depois alívio e esperança. Roteiro: `docs/fases/umbra_final/roteiro_fase4_e_final.md` (branch `dev/fase-final`).

Régua DA-02 (resumo):
- **Escala (R1):** D = 400 px = altura do Daymon; no jogo o Daymon tem ~91 px (fator 0,2275), sempre em escala uniforme. Inimigos terrestres 0,55–1,00 D; voadores com A ≥ 0,55 D ou L ≥ 0,70 D; chefes 2,5–3,5 D; interativos 0,5–1,5 D.
- **Contorno (R3, R9):** em personagens e inimigos, traço escuro em no máximo 50% do perímetro externo, cedendo à luz de recorte; objetos inertes podem fechar a borda com traço fino. Só as amostras frias `#101923`, `#1D2A3C`, `#253045`, `#302389`, `#372E4C`, nunca preto. Espessura mediana ≤ 4 px e P90 ≤ 6 px na escala D = 400.
- **Tons e saturação (R4, R5):** 2–3 tons por material dominante, 1 em detalhes; até 12 cores efetivas por figura; volume por planos chapados, sem textura espalhada nem degradê; S médio 0,20–0,55; S > 0,80 em até 10% da área sólida, só em energia e perigo.
- **Cena (R6):** fundo jogável com luma média ≤ 0,20; figura com ≥ 0,10 de diferença de luma em ⅔ do contorno. **Em Umbra a luz é o perigo:** os halos dourados das luzes só aparecem nas próprias fontes e nos feixes, nunca espalhados pelo cenário.
- **Foco dos inimigos (R7):** região focal de 4–10% da silhueta, ≥ 0,20 de luma acima do entorno, em **vermelho de perigo #E0303A**, indicando para onde o inimigo ataca.
- **Construção (R10) e montagem (R11):** planos grandes, detalhe só onde há função, luz de recorte numa direção só; a peça é aprovada como entra no jogo.

Paleta da final: o Hélix da Prancha de Elementos (azul-aço #0A1220, #141B26, #1E2A3A, #3A4A5E; luz #E8F4FF; ciano #2EC7E6) com as fraturas roxas mais fortes (#6B2FA8 → #B26CEB) e as ilhas de Umbra (#1A1730 / #2C2650, borda #B98CFF). Cores dos soquetes e das dobras: **Verdâmia lima #A6E05A**, **Ferrumgrado âmbar #F2B24C**, **Nivária rosa #FF8FD0**, **Umbra violeta #9D6BFF**. **O Eco no final** (UM03 aprovada) é roxo-grafite (#1E1430, #2E1F4A, #4A3270) com recorte frio #715C92, olhos e centro #F2E9FF e a rachadura **magenta #C04BFF** (decisão D13); o Daymon e as formas dele mantêm o **ciano #39E6FF**. Os dois nunca dividem a mesma cor de acento. Na Câmara (UM05 aprovada): aço #141B26, luz do Hélix #E8F4FF, fratura #B26CEB, borda de apoio de Umbra #B98CFF.

- **ID:** CC70
- **Arquivo(s):** `CC70_painel_1.png` … (um PNG por painel)
- **Finalidade no jogo:** painéis estáticos das cenas, mostrados com movimento de câmera por código (como as cenas rápidas antes de cada chefe, GDD pág. 2).
- **Ficha aprovada de referência:** UM00, UM03 e UM05 aprovadas
- **Escala:** personagens na mesma construção das fichas; enquadramento de cinema
- **Orientação:** livre (é ilustração), mantendo o estilo do jogo
- **Âncora e pivô:** —
- **Estados e quadros:** três painéis: C2 (Daymon caindo no vazio e virando sombra), C4 (a sombra do Espectro se levanta do chão e vira o Eco, que arranca o fragmento), C5 (o Eco ferido sorri e entra numa fenda: "nos vemos em casa")
- **Dimensões e grade:** PNG de **1920 × 1080 px** por painel
- **Fundo:** opaco, sem texto (as falas são do jogo).
- **Antes de apresentar, confira:** é o mesmo jogo: mesmo traço, mesmas cores e as mesmas proporções das fichas; nada de realismo nem de pintura detalhada; cada quadro com a mesma escala e o mesmo ponto de apoio; nada cortado na borda da célula; a sequência lida em loop (quando for loop) sem salto; a mesma peça reduzida a ~91 px de Daymon continua legível sobre a faixa de cena de pior contraste da UM05.
- **Entrega:** apresente ao João Marcelo e **só suba depois da aprovação explícita dele**. Coloque os PNGs em `colaboracao/entregas/CC70/` com um `ENTREGA.md` (lista de quadros, âncoras medidas em pixels, cores por material, a tabela da DA-02 com meta e resultado, confirmação da aprovação, SHA-256 de cada PNG e o que não conseguiu cumprir). Atualize a linha CC70 do `colaboracao/STATUS.md` para `ENTREGUE` e faça o commit com prefixo `[arte]`.
````

---

## CC71: Quadros de história da Inversão

````markdown
**[CC71] Quadros de história da Inversão**

Você é o diretor de arte do Warp Fracture. Siga a DA-01 (`colaboracao/entregas/00_padrao_visual/PADRAO_VISUAL_OFICIAL.md`), a régua **DA-02** (`DA-02_CONSISTENCIA.md`), a receita de cena **DA-03** (`DA-03_RECEITA_DE_CENA.md`) e a assinatura de estilo **DA-04** (`DA-04_ASSINATURA_DE_ESTILO.md`), todas na mesma pasta. Elas prevalecem sobre este pedido. Esta é uma peça de **produção**: vai direto para o jogo, então o desenho, as cores e o acabamento são os da ficha aprovada indicada abaixo, com bordas suaves e pintadas como a ficha oficial do Daymon (nada de polígono serrilhado nem pixel art). Use as **âncoras, cotas e hex medidos no ENTREGA.md da ficha aprovada**; se este pedido e a ficha divergirem num número, vale a ficha e você avisa no ENTREGA.md.

**Final: Câmara Central do Hélix.** Daymon volta ao laboratório com os quatro fragmentos. O Hélix está tomado pelas fraturas: rachaduras roxas atravessam o teto e **ilhas negras de Umbra flutuam dentro dos corredores**. A Câmara é uma sala circular em volta da **Máquina de Dobra** (um anel vertical de ~700 px de jogo com quatro soquetes: Verdâmia lima, Ferrumgrado âmbar, Nivária rosa, Umbra violeta). Ali o jogador enfrenta o **Eco**, a cópia de Daymon que ficou presa em Umbra, trocando livremente entre as cinco formas (humano, Lince-Vagalume, Autômato, Yeti e Espectro). No Ato II a arena **se dobra** em cada universo; no Ato III o jogador sobe pelo **Poço da Máquina**. Tom: clímax, depois alívio e esperança. Roteiro: `docs/fases/umbra_final/roteiro_fase4_e_final.md` (branch `dev/fase-final`).

Régua DA-02 (resumo):
- **Escala (R1):** D = 400 px = altura do Daymon; no jogo o Daymon tem ~91 px (fator 0,2275), sempre em escala uniforme. Inimigos terrestres 0,55–1,00 D; voadores com A ≥ 0,55 D ou L ≥ 0,70 D; chefes 2,5–3,5 D; interativos 0,5–1,5 D.
- **Contorno (R3, R9):** em personagens e inimigos, traço escuro em no máximo 50% do perímetro externo, cedendo à luz de recorte; objetos inertes podem fechar a borda com traço fino. Só as amostras frias `#101923`, `#1D2A3C`, `#253045`, `#302389`, `#372E4C`, nunca preto. Espessura mediana ≤ 4 px e P90 ≤ 6 px na escala D = 400.
- **Tons e saturação (R4, R5):** 2–3 tons por material dominante, 1 em detalhes; até 12 cores efetivas por figura; volume por planos chapados, sem textura espalhada nem degradê; S médio 0,20–0,55; S > 0,80 em até 10% da área sólida, só em energia e perigo.
- **Cena (R6):** fundo jogável com luma média ≤ 0,20; figura com ≥ 0,10 de diferença de luma em ⅔ do contorno. **Em Umbra a luz é o perigo:** os halos dourados das luzes só aparecem nas próprias fontes e nos feixes, nunca espalhados pelo cenário.
- **Foco dos inimigos (R7):** região focal de 4–10% da silhueta, ≥ 0,20 de luma acima do entorno, em **vermelho de perigo #E0303A**, indicando para onde o inimigo ataca.
- **Construção (R10) e montagem (R11):** planos grandes, detalhe só onde há função, luz de recorte numa direção só; a peça é aprovada como entra no jogo.

Paleta da final: o Hélix da Prancha de Elementos (azul-aço #0A1220, #141B26, #1E2A3A, #3A4A5E; luz #E8F4FF; ciano #2EC7E6) com as fraturas roxas mais fortes (#6B2FA8 → #B26CEB) e as ilhas de Umbra (#1A1730 / #2C2650, borda #B98CFF). Cores dos soquetes e das dobras: **Verdâmia lima #A6E05A**, **Ferrumgrado âmbar #F2B24C**, **Nivária rosa #FF8FD0**, **Umbra violeta #9D6BFF**. **O Eco no final** (UM03 aprovada) é roxo-grafite (#1E1430, #2E1F4A, #4A3270) com recorte frio #715C92, olhos e centro #F2E9FF e a rachadura **magenta #C04BFF** (decisão D13); o Daymon e as formas dele mantêm o **ciano #39E6FF**. Os dois nunca dividem a mesma cor de acento. Na Câmara (UM05 aprovada): aço #141B26, luz do Hélix #E8F4FF, fratura #B26CEB, borda de apoio de Umbra #B98CFF.

- **ID:** CC71
- **Arquivo(s):** `CC71_painel_1.png` … (um PNG por painel)
- **Finalidade no jogo:** painéis estáticos das cenas, mostrados com movimento de câmera por código (como as cenas rápidas antes de cada chefe, GDD pág. 2).
- **Ficha aprovada de referência:** UM00, UM03 e UM05 aprovadas
- **Escala:** personagens na mesma construção das fichas; enquadramento de cinema
- **Orientação:** livre (é ilustração), mantendo o estilo do jogo
- **Âncora e pivô:** —
- **Estados e quadros:** cinco painéis: a tela dividida (Daymon na luz, o Eco no escuro, espelhados); as mãos se tocando; Verdâmia em paz; as fábricas do Deserto paradas; o céu de Nivária clareando (o quarto, Umbra quieta, é o último)
- **Dimensões e grade:** PNG de **1920 × 1080 px** por painel
- **Fundo:** opaco, sem texto (as falas são do jogo).
- **Antes de apresentar, confira:** é o mesmo jogo: mesmo traço, mesmas cores e as mesmas proporções das fichas; nada de realismo nem de pintura detalhada; cada quadro com a mesma escala e o mesmo ponto de apoio; nada cortado na borda da célula; a sequência lida em loop (quando for loop) sem salto; a mesma peça reduzida a ~91 px de Daymon continua legível sobre a faixa de cena de pior contraste da UM05.
- **Entrega:** apresente ao João Marcelo e **só suba depois da aprovação explícita dele**. Coloque os PNGs em `colaboracao/entregas/CC71/` com um `ENTREGA.md` (lista de quadros, âncoras medidas em pixels, cores por material, a tabela da DA-02 com meta e resultado, confirmação da aprovação, SHA-256 de cada PNG e o que não conseguiu cumprir). Atualize a linha CC71 do `colaboracao/STATUS.md` para `ENTREGUE` e faça o commit com prefixo `[arte]`.
````

---

## CC72: Epílogo e créditos

````markdown
**[CC72] Epílogo e créditos**

Você é o diretor de arte do Warp Fracture. Siga a DA-01 (`colaboracao/entregas/00_padrao_visual/PADRAO_VISUAL_OFICIAL.md`), a régua **DA-02** (`DA-02_CONSISTENCIA.md`), a receita de cena **DA-03** (`DA-03_RECEITA_DE_CENA.md`) e a assinatura de estilo **DA-04** (`DA-04_ASSINATURA_DE_ESTILO.md`), todas na mesma pasta. Elas prevalecem sobre este pedido. Esta é uma peça de **produção**: vai direto para o jogo, então o desenho, as cores e o acabamento são os da ficha aprovada indicada abaixo, com bordas suaves e pintadas como a ficha oficial do Daymon (nada de polígono serrilhado nem pixel art). Use as **âncoras, cotas e hex medidos no ENTREGA.md da ficha aprovada**; se este pedido e a ficha divergirem num número, vale a ficha e você avisa no ENTREGA.md.

**Final: Câmara Central do Hélix.** Daymon volta ao laboratório com os quatro fragmentos. O Hélix está tomado pelas fraturas: rachaduras roxas atravessam o teto e **ilhas negras de Umbra flutuam dentro dos corredores**. A Câmara é uma sala circular em volta da **Máquina de Dobra** (um anel vertical de ~700 px de jogo com quatro soquetes: Verdâmia lima, Ferrumgrado âmbar, Nivária rosa, Umbra violeta). Ali o jogador enfrenta o **Eco**, a cópia de Daymon que ficou presa em Umbra, trocando livremente entre as cinco formas (humano, Lince-Vagalume, Autômato, Yeti e Espectro). No Ato II a arena **se dobra** em cada universo; no Ato III o jogador sobe pelo **Poço da Máquina**. Tom: clímax, depois alívio e esperança. Roteiro: `docs/fases/umbra_final/roteiro_fase4_e_final.md` (branch `dev/fase-final`).

Régua DA-02 (resumo):
- **Escala (R1):** D = 400 px = altura do Daymon; no jogo o Daymon tem ~91 px (fator 0,2275), sempre em escala uniforme. Inimigos terrestres 0,55–1,00 D; voadores com A ≥ 0,55 D ou L ≥ 0,70 D; chefes 2,5–3,5 D; interativos 0,5–1,5 D.
- **Contorno (R3, R9):** em personagens e inimigos, traço escuro em no máximo 50% do perímetro externo, cedendo à luz de recorte; objetos inertes podem fechar a borda com traço fino. Só as amostras frias `#101923`, `#1D2A3C`, `#253045`, `#302389`, `#372E4C`, nunca preto. Espessura mediana ≤ 4 px e P90 ≤ 6 px na escala D = 400.
- **Tons e saturação (R4, R5):** 2–3 tons por material dominante, 1 em detalhes; até 12 cores efetivas por figura; volume por planos chapados, sem textura espalhada nem degradê; S médio 0,20–0,55; S > 0,80 em até 10% da área sólida, só em energia e perigo.
- **Cena (R6):** fundo jogável com luma média ≤ 0,20; figura com ≥ 0,10 de diferença de luma em ⅔ do contorno. **Em Umbra a luz é o perigo:** os halos dourados das luzes só aparecem nas próprias fontes e nos feixes, nunca espalhados pelo cenário.
- **Foco dos inimigos (R7):** região focal de 4–10% da silhueta, ≥ 0,20 de luma acima do entorno, em **vermelho de perigo #E0303A**, indicando para onde o inimigo ataca.
- **Construção (R10) e montagem (R11):** planos grandes, detalhe só onde há função, luz de recorte numa direção só; a peça é aprovada como entra no jogo.

Paleta da final: o Hélix da Prancha de Elementos (azul-aço #0A1220, #141B26, #1E2A3A, #3A4A5E; luz #E8F4FF; ciano #2EC7E6) com as fraturas roxas mais fortes (#6B2FA8 → #B26CEB) e as ilhas de Umbra (#1A1730 / #2C2650, borda #B98CFF). Cores dos soquetes e das dobras: **Verdâmia lima #A6E05A**, **Ferrumgrado âmbar #F2B24C**, **Nivária rosa #FF8FD0**, **Umbra violeta #9D6BFF**. **O Eco no final** (UM03 aprovada) é roxo-grafite (#1E1430, #2E1F4A, #4A3270) com recorte frio #715C92, olhos e centro #F2E9FF e a rachadura **magenta #C04BFF** (decisão D13); o Daymon e as formas dele mantêm o **ciano #39E6FF**. Os dois nunca dividem a mesma cor de acento. Na Câmara (UM05 aprovada): aço #141B26, luz do Hélix #E8F4FF, fratura #B26CEB, borda de apoio de Umbra #B98CFF.

- **ID:** CC72
- **Arquivo(s):** `CC72_painel_1.png` … (um PNG por painel)
- **Finalidade no jogo:** painéis estáticos das cenas, mostrados com movimento de câmera por código (como as cenas rápidas antes de cada chefe, GDD pág. 2).
- **Ficha aprovada de referência:** UM00, UM03 e UM05 aprovadas
- **Escala:** personagens na mesma construção das fichas; enquadramento de cinema
- **Orientação:** livre (é ilustração), mantendo o estilo do jogo
- **Âncora e pivô:** —
- **Estados e quadros:** três painéis: o Hélix em silêncio com a **primeira luz da manhã** do jogo entrando por uma rachadura do teto; Daymon diante do monitor de IRIS; o monitor com o "quinto sinal" (bolhas; sem mostrar Hidrópolis); mais o fundo dos créditos (a Máquina desligada, as quatro cores apagadas)
- **Dimensões e grade:** PNG de **1920 × 1080 px** por painel
- **Fundo:** opaco, sem texto (as falas são do jogo).
- **Antes de apresentar, confira:** é o mesmo jogo: mesmo traço, mesmas cores e as mesmas proporções das fichas; nada de realismo nem de pintura detalhada; cada quadro com a mesma escala e o mesmo ponto de apoio; nada cortado na borda da célula; a sequência lida em loop (quando for loop) sem salto; a mesma peça reduzida a ~91 px de Daymon continua legível sobre a faixa de cena de pior contraste da UM05.
- **Entrega:** apresente ao João Marcelo e **só suba depois da aprovação explícita dele**. Coloque os PNGs em `colaboracao/entregas/CC72/` com um `ENTREGA.md` (lista de quadros, âncoras medidas em pixels, cores por material, a tabela da DA-02 com meta e resultado, confirmação da aprovação, SHA-256 de cada PNG e o que não conseguiu cumprir). Atualize a linha CC72 do `colaboracao/STATUS.md` para `ENTREGUE` e faça o commit com prefixo `[arte]`.
````

---
