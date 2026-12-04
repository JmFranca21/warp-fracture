# EC105 — Eco no topo do Poço

**Estado** · Entregue. Aprovada explicitamente por João Marcelo em 04/12/2026.

**Base consultada** · `dev/fase-final` em `88d7faa`, DA-01 a DA-04, [UM03](../UM03/ENTREGA.md), [UM05](../UM05/ENTREGA.md), ficha oficial de Daymon, roteiro 7.4 e 8.2 e controladores da Câmara e do Eco. Os recortes pintados da cabeça, do torso e dos braços foram refeitos a partir do colosso frontal aprovado. A montagem mantém as garras, o cabelo de Daymon, o peito em fratura e a linha em que o torso sai da máquina.

## Arquivos e quadros

| Arquivo | Dimensões | Conteúdo |
|---|---:|---|
| `EC105_colosso.png` | 7.680 × 6.400 px | PNG RGBA com células de 1.280 × 1.280 px. São 6 colunas × 5 fileiras, com 28 quadros e duas células vazias ao fim da última fileira. |
| `EC105_ancoras.json` | — | Medidas locais de apoio, núcleo, soltura, caixas alfa e fatores de escala. Numeração de fileiras e quadros começa em 1. |
| `EC105_comparacao.png` | 1.920 × 1.080 px | UM03, topo do Poço no Godot, cores de impacto e ensaio na faixa do corredor da UM05. |
| `EC105_quadros.png` | 1.920 × 1.670 px | Prancha dos 28 quadros com guias de alinhamento. |
| `EC105_previa.gif` | 960 × 545 px | Sequências em escala de jogo com detalhe do quadro do atlas. |

A folha é frontal, com transparência, sem texto, guias, projeção de sombra ou partes da máquina. A leitura de cada fileira vai da esquerda para a direita.

| Fileira | Estado | Quadros | Leitura e evento |
|---:|---|---:|---|
| 1 | Flutuar | 6 | Ciclo de repouso, com os braços suspensos e a cabeça oscilando. |
| 2 | Arremessar | 6 | Prepara, eleva a mão, solta o destroço no quadro **4** e fecha o gesto nos quadros 5–6. O projétil é uma peça do jogo. |
| 3 | Cair sobre a máquina | 6 | Fecha a guarda, inclina a cabeça e busca apoio com as mãos. O quadro 4 é o contato visual sugerido. |
| 4 | Núcleo exposto | 6 | Guarda baixa e pulso do núcleo. Ciclo. |
| 5 | Tiro recebido | 4 | Uma pose por cor, na ordem lima, âmbar, rosa, violeta. Os tiros 5 e 6 reutilizam as células 1 e 2, conforme a sequência do código. |

## Linha de saída, núcleo e encaixe

A UM03 registra o núcleo em **(1128, 459)** na prancha e mede o colosso inteiro em repouso em **1.370 × 1.000 px**. Como essa largura ultrapassa a célula, a folha usa uma redução uniforme de **0,8×** da escala de autoria. No primeiro repouso, a caixa de alfa ≥ 50% mede **1.096 × 800 px**, equivalente à cota integral da UM03. A montagem usa **0,284375×** nos dois eixos, o que devolve a projeção de **312 × 228 px** em jogo. A altura de 2,5 D inclui as mãos. A queda e o repouso ferido mudam a postura e o alcance dentro do quadro.

O ponto de origem é **(640, 1024)** e a linha de saída do torso fica em **y = 1024** em todas as células. Na montagem, posicionar essa linha no lábio da Máquina e deixar as garras passarem por cima da borda frontal. Para origem no apoio, usar o offset **(−640, −1024)** antes da escala. A prova usa o eixo cenográfico **x = 2400** da UM05 e o patamar em **y = −4070**. A altura acompanha a queda no ensaio. O posicionamento da versão provisória do chefe usa x = 2230 e x = 2330, fora do eixo visual da Máquina. A ligação da arte ao controlador precisa distinguir esse posicionamento de gameplay da origem de desenho.

| Estado | Núcleo por quadro, em pixels locais |
|---|---|
| Flutuar | (642, 775) nos seis quadros |
| Arremessar | (642, 775) nos seis quadros |
| Cair | (642, 776) · (642, 776) · (642, 782) · (642, 800) · (642, 803) · (642, 798) |
| Núcleo exposto | (642, 798) nos seis quadros |
| Tiro recebido | (642, 798) nos quatro quadros |

A soltura fica em **(379, 955)** na célula 4 do arremesso. No repouso pós-queda, o núcleo fica aproximadamente **0,6 px à direita e 64,3 px acima** da origem em jogo. Os deslocamentos e o alvo da arma seguem o quadro pelo JSON.

## Paleta da peça

| Material ou função | Hex |
|---|---|
| Massas, sombra e facetas da matéria de Eco | `#1E1430` · `#2E1F4A` · `#4A3270` |
| Plano frio voltado à luz | `#715C92` |
| Fratura, garras e centro ativo | `#C04BFF` |
| Olhos e faceta clara do núcleo | `#F2E9FF` · `#FBE5FF` |
| Impactos, por ordem | `#A6E05A` · `#F2B24C` · `#FF8FD0` · `#9D6BFF` |

Cada cor de impacto aparece no cristal durante a reação. A fratura do Eco permanece magenta, conforme a D13. O âmbar de Ferrumgrado corresponde ao tiro carregado.

## DA-02 · meta e resultado

| Régua | Meta | Resultado |
|---|---|---|
| R1 · escala | Colosso frontal de 2,5 D, na cota da UM03, com redução uniforme. | D = 400, A/D = 2,50, L/D = 3,425 e L/A = 1,37 no flutuar 1. |
| R2 · forma | Eco distinguível de Daymon, proporções reconhecíveis. | Tronco em V, cabeça frontal assimétrica, mãos curvas e núcleo vertical da UM03. |
| R3 · contorno | Traço escuro frio em até 50% do perímetro. | 0% de traço escuro externo dedicado. Os limites vêm das massas e dos planos de luz de recorte. |
| R4 · tons | Dois a três planos por material e até 12 cores efetivas. | Três planos de matéria, recorte frio e três bases para fissura, olho e centro. Cada impacto acrescenta uma cor. A suavização e o pulso geram valores intermediários localizados. |
| R5 · saturação | S médio de 0,20 a 0,55. Área com S > 0,80 em até 10%. | S médio de 0,501 a 0,512 a 1×. A área acima de 0,80 chega a 0,14% no impacto. |
| R6 · contraste | Luma de fundo ≤ 0,20 e ΔY′ ≥ 0,10 em pelo menos ⅔ da borda. | A região jogável mais clara da UM05 tem Y′ 0,164. Os 28 quadros ficaram entre 76,5 e 81,5% de borda legível na montagem de teste do corredor e entre 79,6 e 83,3% na montagem da Câmara. |
| R7 · foco | Área de 4–10%, contraste local ≥ 0,20 e miolo de pelo menos 2 px no eixo menor. | No ciclo exposto, núcleo e fissuras próximas ocupam 5,09–5,13% e ΔY′ fica entre 0,237 e 0,279. O miolo tem 6 × 12 a 7 × 12 px. Os impactos de lima, âmbar e rosa concentram a cor no cristal, com área aproximada de 3,7% durante esse instante. D13 define o magenta do Eco. |
| R8 · paleta | Família roxo-grafite e acento magenta de Eco. | O corpo segue a D13 e as quatro cores passam pelo cristal no impacto. |
| R9 · espessura | Mediana ≤ 4 px e P90 ≤ 6 px para traço escuro. | Sem traço escuro de perímetro aplicado. |
| R10 · construção | Massas grandes e recorte direcional. | Leitura pelas mãos, cabeça, ombros e eixos da fratura. O contraste vem de planos frios nas formas da arte. |
| R11 · montagem | Apoio constante, sem cortes, ciclos contínuos. | Apoio registrado nos 28 quadros. Margem mínima de 82 px. O fechamento do ciclo varia 0,061 de RGB médio no flutuar e 0,016 no núcleo, dentro da faixa das transições consecutivas. |

A aferição R6 usa luma sRGB e janelas locais de 9 px na imagem reduzida, com máscara de alfa ≥ 50%. O colosso de 228 px é mais alto que o recorte do corredor na prancha. A composição de teste usa o trecho sem figuras da faixa crítica, repetido por reflexão na horizontal, e o azul-aço da UM05 na área acima do recorte. A prova do Poço no Godot é uma captura à parte.

## Prova em jogo e pendências

O ensaio carregou as células no Godot 4.7.2 com viewport de 1.280 × 720 px a 1×. Acionou o destroço no quadro 4, fez a transição de queda pelo controlador da Câmara e confirmou seis colisões dos projéteis carregados de Daymon, com redução de 6 para 0 de HP e sequência lima, âmbar, rosa, violeta, lima e âmbar.

No ensaio, a posição gráfica foi alinhada ao eixo da Máquina, a área de colisão dos tiros foi posicionada no núcleo medido e a apresentação conduziu os quadros e a origem visual do destroço. Ficam pendentes a seleção automática da arte, a sincronização do arremesso e do alvo com os eventos e o encaixe na carcaça final da Máquina. A captura usa o anel provisório do Poço.

A UM03 registra 41 × 41 px para a região luminosa do núcleo na composição da ficha. Na EC105, o cristal magenta isolado mede 28 × 49 px no primeiro repouso e 26 × 44 px no primeiro quadro exposto. A R7 acima mede uma região diferente, que inclui as fissuras próximas e exclui o halo. O centro claro e a localização anatômica do núcleo seguem a ficha.

## SHA-256

- `EC105_ancoras.json` · `1a797c123cb74987daca5e40c0904ac66531195aeb7c2d4e475a4e2694deff52`
- `EC105_colosso.png` · `c96de033c4197dce44cfd09020d8ca0444acb2ed6a2239e0a02faeec9bf9bf7a`
- `EC105_comparacao.png` · `ec48247da019e70af4eb2355e480a77dab9ac0d4ccffe403b7809fe4a8045e7d`
- `EC105_previa.gif` · `f3337c63c3a3d9fb517f7ec489dddd41a70ad5c8af5c4226efb47909f26ffe27`
- `EC105_quadros.png` · `17dfd154b1657a8745adb5fa2088b66a0addd42793960738a29a16fcb894d0ee`
