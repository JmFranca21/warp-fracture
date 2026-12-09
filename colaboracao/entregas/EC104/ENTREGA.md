# EC104 — Eco-Espectro na luta final

**Estado** · Entregue. Aprovada explicitamente por João Marcelo em 04/12/2026.

**Base consultada** · `dev/fase-final` em `24d0ba9`, DA-01 a DA-04, [UM03, prancha 2](../UM03/ENTREGA.md), [UM10](../UM10/ENTREGA.md), [UM05](../UM05/ENTREGA.md), roteiro da Fase 4 e controladores da Câmara, do Eco e do Espectro. Os quadros usam o desenho pintado da UM10, colorido na paleta D13, com efeitos raster de dissipação e revelação em escala de autoria.

## Arquivos e quadros

| Arquivo | Dimensões | Conteúdo |
|---|---:|---|
| `EC104_espectro.png` | 4.096 × 2.560 px | PNG RGBA, 8 colunas × 5 fileiras, células de 512 × 512 px. 26 quadros, com 14 células vazias no fim das fileiras 2–5. |
| `EC104_ancoras.json` | — | Célula, apoio, escala, fileira e origem de cada quadro. Traz olho, núcleo, caixa de alfa, caixa sólida do corpo e pose de origem na UM10 quando há corpo. |
| `EC104_comparacao.png` | 1.920 × 1.080 px | Daymon e o par UM10/EC104, prancha 2 da UM03, comparação com a UM05 e prova no Godot. |
| `EC104_quadros.png` | 1.920 × 1.320 px | Sequências com núcleo e apoio marcados. |
| `EC104_previa.gif` | 900 × 498 px | Capturas da dobra de Umbra em tamanho de jogo e detalhe ampliado da pose. |

A folha de produção tem fundo transparente e perfil direito. As marcas de alinhamento aparecem nas pranchas e no JSON. A leitura é da esquerda para a direita, com numeração a partir de 1.

| Fileira | Estado | Quadros | Sequência |
|---:|---|---:|---|
| 1 | Repouso | 8 | Manto com três pontas em oscilação. Repete. |
| 2 | Sumir na sombra | 6 | Inclina, recolhe o manto e se desfaz de baixo para cima. O último quadro traz só as fitas residuais no ponto de apoio. |
| 3 | Bote da sombra | 4 | Inclina e lança o manto para trás ao estender a mão para a frente. As fitas acompanham a arrancada. |
| 4 | Revelado | 4 | O clarão frio recorta o manto, baixa de intensidade e deixa o núcleo à vista. |
| 5 | Núcleo exposto | 4 | Pulso curto no centro da fissura. Repete. |

## Apoio, escalas e núcleo

Origem no canto superior esquerdo de cada célula. Apoio da UM10 **(256, 480)** nas 26 células. Para usar o mesmo rig, montar com offset **(−256, −480)** antes de aplicar o fator **0,2275×**. Ao espelhar para a esquerda, refletir em torno desse apoio. A ponta sólida do manto no repouso chega à linha y = 472, com os mesmos 8 px de folga da UM10.

A UM03 mede **130 × 339 px** no perfil de ficha. A mesma máscara sólida da primeira pose de repouso da UM10 mede **136 × 339 px** na produção (A/D = 0,848, L/D = 0,340, L/A = 0,401), equivalente a **31 × 77 px** em jogo. A largura varia de **116 a 144 px** no ciclo, com o balanço da barra. A diferença de 6 px no quadro inicial vem da abertura das pontas do manto na folha de movimento. A altura e o apoio seguem a ficha e a UM10. O fator da montagem é uniforme. As transições de sumir e revelar contraem ou reconstroem o manto dentro da célula.

As marcas da UM03 são **(1428, 295)** no perfil e **(1333, 850)** no núcleo exposto, em coordenadas da prancha. Na EC104, o núcleo fica no mesmo ponto do peito e acompanha a pose. Na sexta célula de sumir, só resta o efeito e o JSON usa `null`.

| Estado | Núcleo por quadro, em pixels locais |
|---|---|
| Repouso | (286, 269) · (287, 269) · (287, 268) · (286, 268) · (285, 270) · (284, 270) · (284, 269) · (285, 271) |
| Sumir | (286, 269) · (291, 295) · (290, 312) · (289, 349) · (285, 401) · — |
| Bote | (288, 280) · (313, 333) · (320, 359) · (302, 352) |
| Revelado | (281, 310) · (284, 288) · (285, 275) · (286, 269) |
| Núcleo exposto | (286, 269) · (287, 269) · (287, 268) · (287, 269) |

## Paleta

| Material ou função | Hex de referência |
|---|---|
| Forro e planos do manto | `#1E1430` · `#2E1F4A` · `#4A3270` |
| Recorte frio e plano iluminado do tecido | `#715C92` |
| Cavidade do núcleo | `#253045` |
| Costura do capuz, fissura no peito, núcleo | `#C04BFF` |
| Olho, centro do núcleo e clarão frio | `#F2E9FF` · `#FBE5FF` |
| Fitas de sombra e de bote | `#1E1430` · `#2E1F4A` · `#4A3270` · `#715C92` |

## DA-02 · meta e resultado

| Régua | Meta | Resultado |
|---|---|---|
| R1 · escala | Mesma grade, escala e apoio do Espectro. | Célula de 512 × 512, apoio (256, 480), fator 0,2275×. Corpo de 339 px de altura em repouso. A variação de largura consta acima. |
| R2 · forma | Parentesco com o Espectro e acentos distinguíveis. | Capuz, mão e três pontas da UM10. Olho claro, tecido roxo-grafite e costuras magenta da D13. |
| R3 · contorno | Contorno frio com traço escuro em até 50% da borda. | 0% de traço escuro externo dedicado. As bordas vêm das massas do manto e do recorte frio. |
| R4 · tons | 2–3 tons por material dominante e até 12 cores efetivas. | Três tons roxo-grafite e um recorte no tecido, oito bases no total. O clarão interpola os planos para o branco frio. A contagem de cores efetivas fora das misturas de borda e do clarão não foi aferida. |
| R5 · saturação | Média HSV de 0,20–0,55. Até 10% da área acima de 0,80. | S média 0,435–0,461 nos estados visíveis sem clarão. No primeiro quadro revelado, a mistura quase branca fica em 0,199. Área acima de 0,80 de 0,0% nas amostras de corpo com alfa ≥ 95%. |
| R6 · contraste | Fundo com Y′ ≤ 0,20 e ΔY′ ≥ 0,10 em pelo menos ⅔ da borda. | Corredor fraturado da UM05 com Y′ jogável 0,164. Corpo mensurável com 69,3–100% do perímetro no corredor e 73,5–100% na Câmara. Os dois últimos quadros de dissipação ficam abaixo do limiar de alfa sólido. |
| R7 · foco | Área 4–10%, ΔY′ ≥ 0,20 e miolo de pelo menos 2 px. | Núcleo magenta conforme D13. O foco exposto ocupa 2,39–3,27% da silhueta, abaixo da faixa geral. A mancha, incluindo a fissura próxima, mede 6 × 12 a 7 × 14 px. O miolo mede 3 × 4 a 4 × 5 px, com ΔY′ médio de 0,258–0,288 entre a mancha e o entorno. |
| R8 · paleta | Roxo-grafite e acento magenta do Eco. | Paleta D13 aplicada. Todo ciano está nas referências e no jogador exibido na comparação. |
| R9 · espessura | Mediana ≤ 4 px e P90 ≤ 6 px a D = 400. | Espessura externa não se aplica, pois a silhueta não recebe traço escuro. |
| R10 · construção | Planos claros, luz de recorte e ação legível. | Recorte da UM10, três pontas separadas, mão à frente do bote e abertura do peito. |
| R11 · montagem | Células sem cortes, apoio alinhado e ciclos contínuos. | 26 quadros, 14 células vazias, margem mínima de 27 px. A passagem do último ao primeiro quadro teve diferença RGB média de 0,069 no repouso e 0,052 no núcleo, na faixa das transições internas de cada ciclo. |

A aferição de contraste usa janelas de 9 px ao longo da máscara do corpo com alfa ≥ 50% depois da redução para a escala de jogo.

| Estado | Câmara Central · mínimo | Corredor fraturado · mínimo |
|---|---:|---:|
| Repouso | 82,8% | 81,6% |
| Sumir · quadros 1–4 | 73,5% | 71,7% |
| Bote | 75,6% | 69,3% |
| Revelado | 86,4% | 92,1% |
| Núcleo exposto | 83,1% | 82,5% |

## Prova em jogo e pendências

Godot 4.7.2, viewport de 1.280 × 720 px, escala de câmera 1×. O ensaio acionou a cópia espelhada no Ato I e abriu a dobra de Umbra no Ato II. Conferiu sumir, aviso pelos olhos, deslocamento do bote e o Eclipse do Espectro, incluindo gasto de energia e entrada em `exposto`. Renderizou os 26 quadros em cena. O ensaio controlou a seleção dos quadros. O gatilho visual automático do Eclipse e do clarão e os tempos definitivos seguem para integração. O clarão usa a mesma fileira do Eclipse. Seus quadros foram conferidos em cena pelo caminho do Eclipse.

## SHA-256

- `EC104_ancoras.json` · `4a0583f58781df1de4b0570804314e677affcd9b7649ad744dbb2f637dd626fb`
- `EC104_comparacao.png` · `c3a615b24eebd1e90498959809e8558e62f8149e0f2ec2ecdde71b0b4340161b`
- `EC104_espectro.png` · `5f1aa225d5f55b31d65b6f467ad6178c27a249a13784b6430b5527eefb565d3b`
- `EC104_previa.gif` · `8cb113d29ed97120ed6d9e444aa54d04af5c307ec78f70061e9772238ebda000`
- `EC104_quadros.png` · `85094ad6d1a862fa1c826a744544a612cdf0bf727fe8404e12569b05ffc389e1`
