# CC51 — Máquina de Dobra animada

**Estado** · Aprovada por João Marcelo em 04/12/2026, com autorização explícita para commit.  
**Base** · `dev/fase-final`, com o fundo [CC50](../CC50/ENTREGA.md) publicado no commit `4926303`. A geometria da prova segue `camara.gd`.  
**Referências** · [UM05 e esquema cotado](../UM05/ENTREGA.md), Prancha de Elementos do Hélix, roteiro `docs/fases/umbra_final/roteiro_fase4_e_final.md`, seção 7, e diretrizes DA-01 a DA-04.

## Folhas e quadros

| Peça | PNG | Célula e arranjo | Sequência |
|---|---|---|---|
| Anel parado | `CC51_anel.png` | 1.600 × 1.600, 1 × 1 | Carcaça em repouso com o vão central transparente. |
| Apoios | `CC51_apoios.png` | 1.600 × 600, 1 × 1 | Par de pedestais, travessa e cabo. Ancorado no chão como na UM05. |
| Soquete apagado | `CC51_soquete_apagado.png` | 256 × 256, 1 × 1 | Alojamento de aço vazio. |
| Quatro soquetes | `CC51_soquete_verdamia.png`, `CC51_soquete_ferrumgrado.png`, `CC51_soquete_nivaria.png`, `CC51_soquete_umbra.png` | 256 × 256, 6 × 1 por cor | 1. Vazio. 2. Ignição. 3. Entrada da cor. 4. Cristal formado. 5. Pico. 6. Luz estável. 495 ms sugeridos. |
| Núcleo rasgando | `CC51_nucleo_rasgando.png` | 384 × 640, 8 × 1 | 1–3. Fio de energia no centro. 4–6. Fenda se abre. 7–8. Rasgo atinge a amplitude de repouso. 562 ms sugeridos. |
| Rasgo aberto | `CC51_rasgo_aberto.png` | 384 × 640, 6 × 1 | Abertura oscila em seis fases. Loop de 564 ms. A primeira célula é igual à última de `nucleo_rasgando`. |
| Inversão | `CC51_inversao.png` | 1.600 × 1.600, 5 × 2 | 1. Retoma o rasgo aberto. 2–5. Rotação anti-horária e início do fechamento. 6–9. Fenda recolhe. 10. Anel estabiliza em −180° com centro transparente. 932 ms sugeridos. |
| Prancha | `CC51_comparacao.png` | 1.920 × 1.080 | Capturas no Godot, quatro soquetes em 1×, pivôs e leitura da inversão. |

Os 10 PNGs de produção têm RGBA, bordas de célula transparentes e fundo vazio. São 49 quadros de estado e 2 peças auxiliares. A leitura é por linhas, da esquerda para a direita. A maior folha é a inversão, com 8.000 × 3.200 px. Os tempos indicam a apresentação da animação; os eventos e o som continuam comandados pelo jogo.

## Escala, encaixes e divergências de montagem

| Peça | Pivô local no PNG | Posição de jogo na Câmara |
|---|---:|---:|
| Carcaça parada e inversão | (800, 800) | (2.560, −480) |
| Núcleo e rasgo | (192, 320) | (2.560, −480) |
| Apoios, eixo na linha de chão | (800, 580) | (2.560, 0) |
| Carcaças dos soquetes | (128, 128) de qualquer célula | Centro de `anel_ponto(i)` |

A amostragem é uniforme a **0,5×**. A caixa da carcaça parada em alfa ≥ 32 é `[102, 100, 1498, 1500]` em pixels de textura, ou cerca de 698 × 700 px visíveis no jogo. A linha de chão equivalente está em y = 1.760 no referencial do anel. Para manter a célula de 1.600 × 1.600 e o centro da UM05, os apoios são um PNG separado, com limite visível inferior em y = 580 e caixa em alfa ≥ 32 `[147, 32, 1453, 580]`. Na CC50, o pivô do anel cai no pixel (1.600, 840) e o apoio em (1.600, 1.800). O rasgo aberto tem aproximadamente 270 px de altura visível em jogo.

A prancha colorida da UM05 usa disposição cardinal de demonstração. A peça de produção segue as posições angulares do esquema e de `anel_ponto(i)`, com raio funcional **320 px**. Na prova, os quatro índices receberam Verdâmia, Ferrumgrado, Nivária e Umbra nessa ordem. Na integração, a cor renderizada em cada slot segue `soquetes[i].universo`, pois o jogador escolhe onde instalar. O soquete de jogo e o desenho no anel têm âncoras distintas.

| Índice do jogo | Ângulo | Centro no quadro do anel (px) | Centro no mundo |
|---:|---:|---:|---:|
| 0 | 0,72π | (392,049, 1293,128) | (2356,024, -233,436) |
| 1 | 0,28π | (1207,951, 1293,128) | (2763,976, -233,436) |
| 2 | 0,98π | (161,263, 840,186) | (2240,631, -459,907) |
| 3 | 0,02π | (1438,737, 840,186) | (2879,369, -459,907) |

Os pontos físicos de interação da UM05 estão em (2.330, 0), (2.790, 0), (2.120, −300) e (3.000, −300). No topo do Poço, a referência da máquina é (2.400, −4.070) e a alavanca fica em (2.170, −4.070). A montagem do topo tem uma geometria própria. A prova da CC51 avalia a máquina de 700 px na Câmara. O `CC51_ancoras.json` registra pivô, origem de cada célula, caixa alfa e ângulo; na inversão também registra o fator sugerido de extinção da luz de cada soquete.

## Materiais

| Material ou sinal | Amostras |
|---|---|
| Aço Hélix, três planos dominantes | `#141B26`, `#253045`, `#3A4A5E` |
| Sombra e luz rasante do aço | `#101923`, `#69809D` no chanfro de recorte |
| Indicadores de serviço | `#2EC7E6` no corpo dos apoios |
| Fratura | `#6B2FA8`, `#B26CEB`, ponta de luz lilás `#F2E9FF` |
| Sinais dos quatro fragmentos | `#A6E05A`, `#F2B24C`, `#FF8FD0`, `#9D6BFF` |

O chanfro mais claro é uma face do aço pintado. A iluminação do chanfro fica no alto à esquerda ao longo da rotação. O ciano é um indicador pequeno, assentado nos dois pedestais. Nas gemas, a cor funcional é a amostra do plano médio, acompanhada de sombra e faceta clara.

## Aferição DA-02

| Critério | Meta | Resultado |
|---|---|---|
| R1 · Escala | Anel de cerca de 700 px, Daymon a cerca de 91 px | Carcaça visível de aproximadamente 700 px, unida à base no eixo da UM05. Texturas a 2× e montagem a 0,5×. A prova 1× usa o Daymon de 400 px projetado a 0,2275×. |
| R3/R9 · Contorno | Traço frio fino e desenho legível por planos de aço | Sombra e chanfro dão o recorte. Os elementos são inertes. A espessura de um traço externo independente não foi aferida porque a borda visível é o plano da carcaça pintada. |
| R4 · Tons | 2–3 tons dominantes por material; até 12 cores efetivas por figura | Três valores dominantes no aço e dois no rasgo, com recorte separado. Antialias e pintura preservam intermediários. A contagem de 12 cores efetivas da composição não foi aferida. |
| R5 · Saturação | S médio 0,20–0,55 e até 10% com S > 0,80 | HSV médio de 0,431 a 0,436 nas quatro provas compostas, com 0,0% acima de 0,80 na área sólida avaliada. |
| R6 · Cena | Fundo ≤ 0,20; ΔY′ ≥ 0,10 em ⅔ do contorno | Faixa aprovada UM05 observada com Y′ médio de 0,152. O pior quadro ainda atinge 70,6% após ajustar a amostra ao alvo de luma 0,164 registrado para o corredor na ficha. |
| R7 · Foco | Vermelho de ataque em inimigos | Máquina e rasgo são elementos de cenário neste pedido. As quatro cores correspondem aos soquetes. |
| R8/R10 · Paleta e construção | Planos claros separados por função e recorte em uma direção | Chanfro aço nos trilhos, cores dos fragmentos nas gemas, fratura violeta no núcleo. |
| R11 · Montagem | Montar e conferir as sequências | 49 quadros renderizados no Godot na Câmara com CC50, quatro âncoras conferidas por código e comparação 1×. |

A separação do contorno compara janelas de 9 px dentro e fora da máscara de alfa ≥ 50% após redução a 0,5×. As seguintes medições compõem carcaça, soquetes e núcleo no recorte da região do anel. O recorte real do corredor da UM05 foi repetido em espelho para preencher essa região à escala do jogo. A coluna mais exigente usa a mesma textura de teste elevada à média jogável de 0,164 informada pela ficha.

| Estado | CC50 | CC50 escurecida | Recorte UM05 | Teste com UM05 em 0,164 |
|---|---:|---:|---:|---:|
| Parado | 83,7% | 86,2% | 77,4% | 76,3% |
| Rasgo aberto | 83,3% | 86,2% | 76,5% | 75,2% |
| Meio da inversão | 79,4% | 81,2% | 75,4% | 74,4% |
| Fim da inversão | 86,2% | 87,1% | 80,4% | 79,3% |

| Sequência no teste UM05 em 0,164 | Menor parcela do contorno | Quadro |
|---|---:|---:|
| Soquetes, quatro cores | 76,3% | 1 |
| Núcleo rasgando | 73,3% | 6 |
| Rasgo aberto | 74,7% | 5 |
| Inversão | 70,6% | 5 |

Na passagem do último para o primeiro quadro do rasgo aberto, a diferença RGB pré-multiplicada é 5,2%, dentro do intervalo das demais passagens (3,5%–5,5%). As caixas alfa de todos os sprites ficam afastadas das bordas das células. O fim da inversão tem alfa zero no centro. A prova do Godot usa um adaptador temporário que avança os quadros e mantém a geometria da fase. A ligação com os gatilhos, os efeitos e os estados finais do Poço fica para a integração. O Godot registrou recursos pendentes ao encerrar após salvar todas as capturas.

## SHA-256

- `CC51_anel.png` · `fb94fec3d2728118e05d567234a8c81d275381d6acecd79be35e1267c49bc2e5`
- `CC51_apoios.png` · `1ae7546b28ccfd8b08a4a36d22f58ae72ce1fd93215a11c45eb7ac5163375000`
- `CC51_comparacao.png` · `76aad547945143023a351af48a470dcf090ff384288a0d1230d9cee8b8ee623f`
- `CC51_inversao.png` · `d26e110d9b6c9b9eb393d5072fc068f2f4b80a7823bbb6174cc4e408a555832f`
- `CC51_nucleo_rasgando.png` · `1ff1787d0199930d6b8fc0d3a3047cb047d8950ac9c9d33739c93b8e8bb86343`
- `CC51_rasgo_aberto.png` · `f4a9f54efae26049f99e2ac726a23ab27f378201e0f601ebd887521bdf820605`
- `CC51_soquete_apagado.png` · `75d072bd0079662ba6bf99eb2146f5d07e538bfa8a34a87d61f2a0a3abd48e03`
- `CC51_soquete_ferrumgrado.png` · `cd8163968390e5a9bd458879f8dac3a4ab5ed77b6541778c67588535091fedde`
- `CC51_soquete_nivaria.png` · `5fb9d175bc28eb5f4a0e70bdababe4707de657ea3c1c7b1ae85787240cf2a08a`
- `CC51_soquete_umbra.png` · `1cf8252495c3fd0d200dc9b555863eac9366dfddcc49d9c0bd9c4ab74dad8798`
- `CC51_soquete_verdamia.png` · `0f1fe232ed86c1c2b67f699c6522571dbbfb214b1e120e3756cd29cc06d4c3a5`
- `CC51_ancoras.json` · `e71cbdbd3271bc8172096cd01d475eec152d070448aa5ec59246c5c131c995d1`
