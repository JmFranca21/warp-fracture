# UM31 — Olho Farol e cone de luz

**Estado** · Entregue. João Marcelo aprovou explicitamente a publicação em 03/12/2026.
**Projeto** · Warp Fracture · Umbra, fase 4 · 1º de dezembro de 2026.  
**Base** · UM02 aprovada e `dev/fase-final` (`4c3cfd7`).

## Folhas de produção

| Arquivo | Dimensões e grade | Ordem | Pivô |
|---|---|---|---|
| `UM31_olho.png` | 3.072 × 2.560 px em RGBA. 6 colunas × 5 fileiras com células de 512 × 512 px. | Flutuar 6, alerta 3, fixar 2, fechar 4 e morte 6. As 9 células de reserva ficam transparentes. | Centro (256, 256) e pupila (375, 266) em coordenadas locais. |
| `UM31_cone.png` | 4.200 × 2.800 px em RGBA. 3 colunas × 2 fileiras com células de 1.400 × 1.400 px. | Leitura em linha. Quadros 1–4 de varredura em loop e 5–6 de fixação. | Origem (0, 700) na borda esquerda. |
| `UM31_comparacao.png` | 1.536 × 1.024 px. | Referências de autoria e montagens em escala de jogo. | A comparação é material de revisão. |

Os dois sprites de produção apontam à direita. A arte de pedra deriva das pálpebras da UM02. O cone é uma camada separada e gira em torno da pupila.

## Cotas e divergências resolvidas pela UM02

| Medida | Valor aplicado |
|---|---|
| Corpo aberto de referência | 304 × 244 px em autoria, cerca de 69 × 56 px em jogo. L = 0,76 D, A = 0,61 D e L/A ≈ 1,25. |
| Redução do corpo | Escala uniforme de 0,2275×. Daymon se projeta a 91 px. |
| Pupila da ficha | (756, 286) na prancha, com centro do corpo em (669, 279). A célula traduz a relação em (375, 266), ou (+119, +10) a partir do centro. |
| Abertura do cone | **50° totais, 25° de cada lado**. O pedido indica 90°. Foi aplicada a UM02, que coincide com `ABERTURA = 25.0` em `scripts/um_olho.gd` e com o roteiro. |
| Comprimento do cone | 300 px de jogo, cerca de 659,34 px no atlas a 0,455×. A coluna visível final é x = 658. Contando a extensão dos texels, a textura chega a 299,85 px de jogo. |
| Varredura | A direção do eixo varia ±40° em torno do ângulo base. A travessia entre extremos leva 3 s. A animação de poeira roda independente do ângulo. |
| Fixação e fechamento | Fixação por 1,5 s. O Eclipse fecha a pálpebra por 4 s, conforme o roteiro. A fase mantém a condição de dois toques de drenagem. |

Para montar, use células inteiras e filtro linear com `AtlasTexture.filter_clip = true`. Com `centered = false`, os deslocamentos de textura são (−256, −256) no olho e (0, −700) no cone. Posicione a origem do nó do feixe a (+119, +10) × 0,2275 em relação ao centro do olho. A rotação do feixe acontece nesse nó. O pixel de contato é intencional em (0, 700). A medição do centro vermelho confirma desvio inferior a 1 px de autoria nas poses abertas.

O código provisório usa o centro lógico do inimigo como origem da detecção e dos raios. Ao integrar a arte, use o recorte por obstáculos da fase para limitar o feixe visual e confira a borda iluminada junto à pupila. A montagem isolada prova a âncora e a rotação. O ajuste entre origem visual e lógica na fase depende da integração.

## Quadros do corpo

As caixas de alfa incluem as bordas suavizadas e usam fim exclusivo. Flutuar é cíclico. Alerta, fechar e morte tocam uma vez. Fixar pode exibir os dois momentos de intensidade enquanto o estado de 1,5 s estiver ativo.

| Fileira | Estado | Quadro | Leitura | Caixa alfa |
|---|---|---:|---|---|
| 1 | Flutuar | 1 | Perfil de referência | (104, 135) – (408, 379) |
| 1 | Flutuar | 2 | A pálpebra abre levemente | (103, 133) – (408, 381) |
| 1 | Flutuar | 3 | Pico da abertura | (103, 131) – (408, 383) |
| 1 | Flutuar | 4 | Retorno ao perfil | (104, 135) – (408, 379) |
| 1 | Flutuar | 5 | A pálpebra relaxa | (103, 137) – (408, 377) |
| 1 | Flutuar | 6 | Retorno para o início do ciclo | (103, 136) – (408, 378) |
| 2 | Alerta | 1 | Pedra se abre | (103, 129) – (408, 384) |
| 2 | Alerta | 2 | Pupila se firma | (103, 124) – (408, 390) |
| 2 | Alerta | 3 | Abertura de alerta | (103, 118) – (408, 394) |
| 3 | Fixar | 1 | Pupila trava o alvo | (103, 117) – (408, 396) |
| 3 | Fixar | 2 | Pupila abre mais com o feixe forte | (103, 116) – (408, 397) |
| 4 | Fechar | 1 | A pálpebra começa a cobrir a pupila | (104, 137) – (408, 376) |
| 4 | Fechar | 2 | Abertura estreita | (104, 142) – (408, 371) |
| 4 | Fechar | 3 | Última fresta | (104, 149) – (408, 363) |
| 4 | Fechar | 4 | Pálpebra fechada | (104, 163) – (408, 358) |
| 5 | Morte | 1 | Última pose íntegra | (104, 163) – (408, 358) |
| 5 | Morte | 2 | O corpo perde a forma | (126, 160) – (414, 342) |
| 5 | Morte | 3 | Lascas se soltam | (112, 156) – (434, 346) |
| 5 | Morte | 4 | As lascas se afastam e descem | (98, 152) – (456, 356) |
| 5 | Morte | 5 | As lascas perdem opacidade | (84, 147) – (475, 366) |
| 5 | Morte | 6 | Últimos fragmentos | (70, 142) – (495, 377) |

## Quadros do cone

As partículas se afastam da pupila dentro do setor de 50°. Os dois últimos quadros usam o mesmo perfil angular com alfa mais forte. O cone fica oculto quando o olho fecha.

| Quadro | Estado | Fileira e coluna | Caixa alfa | Pico de alfa |
|---|---|---|---|---:|
| 1 | Varredura · fase 1 | 1, 1 | (0, 424) – (659, 977) | 155/255 |
| 2 | Varredura · fase 2 | 1, 2 | (0, 424) – (659, 977) | 155/255 |
| 3 | Varredura · fase 3 | 1, 3 | (0, 424) – (659, 977) | 155/255 |
| 4 | Varredura · fase 4 | 2, 1 | (0, 424) – (659, 977) | 155/255 |
| 5 | Fixação · pulso 1 | 2, 2 | (0, 424) – (659, 977) | 205/255 |
| 6 | Fixação · pulso 2 | 2, 3 | (0, 423) – (659, 978) | 205/255 |

## Paleta e aferição DA-02 / DA-03

| Função | Hex |
|---|---|
| Pedra e lascas | Sombra `#4C3E60`, plano médio `#69618B`, recorte `#9C9ABC`. |
| Cavidade | `#101923`. |
| Pupila de perigo | `#E0303A`. |
| Luz e poeira dentro do cone | `#FFE9A8` com halo `#FFD27A`, ambos em transparência. |

| Régua | Meta | Resultado |
|---|---|---|
| R1 · Escala | L ≥ 0,70 D, escala uniforme. | Perfil L = 0,76 D e A = 0,61 D. Cone produzido em meia escala de autoria. |
| R3/R9 · Contorno | Traço escuro ≤ 50%. Mediana ≤ 4 px e P90 ≤ 6 px quando aplicado. | 0% de traço escuro dedicado. A cavidade tem preenchimento `#101923`. O contorno visível vem do plano de pedra e do recorte frio. |
| R4 · Tons | 2–3 tons no material dominante, até 12 cores efetivas. | Três planos de pedra, cavidade e pupila. Antialias mistura as transições. A luz usa dois tons funcionais aplicados por alfa. |
| R5 · Saturação | S médio 0,20–0,55, até 10% de área com S > 0,80. | S médio 0,306–0,308 no corpo ativo em alfa ≥ 95%. Acima de 0,80 em 0,0%. O vermelho base tem S = 0,786. |
| R6 · Cena | Fundo jogável ≤ 0,20, ΔY′ ≥ 0,10 em pelo menos ⅔ do perímetro. | Resultados por recorte na tabela. A coluna por estado usa o pior quadro medido. |
| R7 · Foco | Área 4–10%, ΔY′ ≥ 0,20 e eixo menor ≥ 2 px na escala do jogo. | Pupila dos estados ativos cobre 4,1%–4,3%. Menor eixo de 8 px. ΔY′ do vermelho contra a cavidade de 0,233–0,235. |
| R10/R11 · Construção e montagem | Bordas suaves, encaixe de pupila e ciclos estáveis. | 21 quadros de olho, 6 de cone e origem verificada nas rotações de −40°, −20°, 0°, +20° e +40°. Margem mínima medida do corpo de 17 px. O cone toca a margem esquerda exclusivamente na ponta prevista. |

As amostras usam Y′ sRGB e delta absoluto de 0,10 em uma janela de 9 px. A luma é do recorte antes de inserir o Olho e, quando aplicável, com o cone já composto. A medição ignora os fragmentos finais quando o perímetro é pequeno demais para servir de amostra.

| Fundo | Luma no ensaio de flutuar | Flutuar | Alerta | Fixar | Fechar | Morte, quadros mensuráveis |
|---|---:|---:|---:|---:|---:|---:|
| Margem do Vazio | 0,148 | 98,9% | 96,2% | 95,1% | 86,5% | 80,5% |
| Jardim de Faróis | 0,175 | 91,5% | 91,3% | 89,7% | 68,2% | 53,7% |
| O Instante | 0,171 | 80,8% | 78,7% | 77,2% | 84,1% | 97,3% |
| Coração de Umbra | 0,147 | 96,1% | 94,5% | 94,6% | 89,4% | 100,0% |

O Instante teve a menor leitura do Olho na UM02. As montagens mostram esse fundo e o Jardim de Faróis, o recorte jogável mais claro da UM00. A tabela registra os quadros abaixo da meta, quando houver. Os 27 quadros foram carregados como regiões de textura em um projeto isolado no Godot 4.7.2. A fase jogável ainda depende da integração.

### Fechamento dos loops

A diferença de alfa compara as duas máscaras reduzidas em relação à maior área do par.

| Loop | Último → primeiro | Maior mudança interna |
|---|---:|---:|
| Flutuar | 1,5% | 2,5% |
| Cone | 4,1% | 5,9% |

## Referências

- DA-01, DA-02, DA-03 e DA-04 em `colaboracao/entregas/00_padrao_visual/`.
- Ficha oficial de Daymon Sagan, Folha de Inimigos do Laboratório Hélix, UM00 e UM02.
- `colaboracao/pedidos/UM_lote2_producao.md`, `scripts/um_olho.gd` e roteiro de Umbra.

## SHA-256

- `UM31_olho.png` · `66471813ad52e60d16c35b2763d70ff7d761eda3926b4a76a39b5fa054a92bd9`
- `UM31_cone.png` · `11aa80b444bfed890a719618b6ee3deb7b1a94c6fcffead8bd5847c492a6740d`
- `UM31_comparacao.png` · `11c5629db7287a4a9ac3142683cfbb92c282059d0461f5efbb6a363b1ff2efc1`
