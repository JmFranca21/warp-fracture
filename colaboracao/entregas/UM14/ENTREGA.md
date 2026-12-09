# UM14 — Efeitos do Espectro

**Estado** · Entregue. João Marcelo aprovou explicitamente a publicação em 03/12/2026.
**Projeto** · Warp Fracture · Umbra, fase 4 · 1º de dezembro de 2026.  
**Referências** · UM01 aprovada; recortes da UM00; poses da UM10 para ensaio. Base `dev/fase-final`, commit `4c3cfd7`.

## Folhas de produção

Os quatro arquivos são PNG RGBA, com fundo transparente e orientação lateral para a direita nas peças direcionais. São 23 células, sem quadros vazios. Cada efeito toca uma vez. A ordem é da esquerda para a direita e, para a onda, da primeira fileira para a segunda.

| Arquivo | Dimensões | Célula e grade | Quadros | Pivô na célula | Escala de jogo | Duração inicial |
|---|---:|---|---:|---:|---:|---:|
| `UM14_inversao.png` | 3.072 × 256 | 512 × 256 · 6 × 1 | 6 | (256, 177) | 0,2275× | 0,30 s |
| `UM14_rastro.png` | 3.840 × 512 | 768 × 512 · 5 × 1 | 5 | (557, 480) | 0,2275× | 0,22 s |
| `UM14_fios.png` | 2.048 × 256 | 512 × 256 · 4 × 1 | 4 | (116, 128) | 0,2275× | 0,25 s |
| `UM14_onda_eclipse.png` | 6.400 × 3.200 | 1.600 × 1.600 · 4 × 2 | 8 | (800, 800) | 0,455× | 0,45 s |

## Quadros e margens

As caixas incluem qualquer alfa diferente de zero e usam limite final exclusivo. O pivô é comum à fileira inteira. Para localizar no atlas, some o pivô à origem da célula.

| Efeito | Quadro | Leitura | Caixa (x₀, y₀) – (x₁, y₁) | Alfa máximo |
|---|---:|---|---|---:|
| Anel de inversão | 1 | Impacto na base | (133, 122) – (378, 223) | 234/255 |
| Anel de inversão | 2 | O anel abre | (75, 110) – (437, 231) | 228/255 |
| Anel de inversão | 3 | Poeira sai da borda | (55, 100) – (457, 235) | 220/255 |
| Anel de inversão | 4 | O anel se espalha | (55, 92) – (457, 238) | 193/255 |
| Anel de inversão | 5 | Poeira se desprende | (55, 84) – (457, 240) | 155/255 |
| Anel de inversão | 6 | Dissipação | (55, 81) – (457, 239) | 94/255 |
| Rastro do Atravessar | 1 | Três cópias surgem | (67, 152) – (577, 337) | 128/255 |
| Rastro do Atravessar | 2 | O rastro se afasta | (61, 152) – (571, 337) | 128/255 |
| Rastro do Atravessar | 3 | O eco distante perde força | (55, 153) – (565, 338) | 123/255 |
| Rastro do Atravessar | 4 | As cópias se apagam | (49, 153) – (559, 338) | 81/255 |
| Rastro do Atravessar | 5 | Últimos ecos | (43, 154) – (553, 339) | 41/255 |
| Fios do Toque Drenante | 1 | Três fios se estendem | (113, 84) – (407, 163) | 242/255 |
| Fios do Toque Drenante | 2 | As pontas acendem à distância | (113, 91) – (412, 165) | 253/255 |
| Fios do Toque Drenante | 3 | Os pontos recolhem em direção à mão | (113, 99) – (310, 155) | 245/255 |
| Fios do Toque Drenante | 4 | Último pulso na mão | (113, 114) – (203, 142) | 193/255 |
| Onda do Eclipse | 1 | Pulso inicial · raio 145 px | (655, 655) – (945, 945) | 234/255 |
| Onda do Eclipse | 2 | A frente se forma · raio 255 px | (545, 545) – (1055, 1055) | 244/255 |
| Onda do Eclipse | 3 | A frente se expande · raio 378 px | (422, 422) – (1178, 1178) | 247/255 |
| Onda do Eclipse | 4 | O anel cruza o centro da área · raio 485 px | (315, 315) – (1285, 1285) | 243/255 |
| Onda do Eclipse | 5 | A sombra se espalha · raio 583 px | (217, 217) – (1383, 1383) | 232/255 |
| Onda do Eclipse | 6 | O recorte perde força · raio 683 px | (117, 117) – (1483, 1483) | 222/255 |
| Onda do Eclipse | 7 | A onda chega à periferia · raio 755 px | (45, 45) – (1555, 1555) | 189/255 |
| Onda do Eclipse | 8 | Diâmetro máximo e dissipação · raio 790 px | (10, 10) – (1590, 1590) | 109/255 |

## Montagem em Umbra

- **Inversão** · As células usam (256, 177) como centro da base, alinhado ao ponto de apoio do Espectro. A faixa de maior largura tem 402 px em autoria, cerca de 91 px de jogo ou 1,0 D. No teto, inverta a camada verticalmente em torno do próprio pivô. A poeira de contato se abre para dentro do espaço transitável e o filete violeta de apoio permanece legível.
- **Atravessar** · Alinhe (557, 480) ao apoio do Espectro. A folha contém três cópias sucessivas da postura da UM10. Na primeira célula os apoios das cópias ficam 114, 186 e 258 px atrás do pivô em X, com pequenas diferenças de altura. As cópias foram desenhadas a 43%, 29% e 16% no primeiro quadro. O alfa combinado da folha fica limitado a 128/255. Espelhe ou gire a folha junto com a orientação da ação.
- **Toque Drenante** · A âncora (116, 128) encosta na ponta da mão. Na prova a ponta foi extraída da pose aprovada da UM01. Os fios chegam a 296 px à frente da mão em autoria, cerca de 67,3 px. A cota da UM01 de 69,8 px é medida do eixo do corpo à mão estendida. São segmentos com origens diferentes. O comprimento desenhado dos fios significa retorno visual de energia. O alcance do golpe e os alvos continuam definidos em código pelo Toque Drenante. Sincronize os fios ao acerto da mão estendida no terceiro quadro da ação de corpo.
- **Eclipse** · Use o centro (800, 800) sobre o centro de lançamento. A onda usa meia escala de autoria. O diâmetro máximo é **1.580 px no atlas**, ou **718,90 px em jogo a 0,455×**. O raio projetado de **359,45 px** difere em 0,55 px do raio lógico de 360 px. O pulso de cerca de 0,45 s acompanha o lançamento, e o campo que apaga as luzes dura 4 s conforme o roteiro. O desenho tem núcleo transparente e escurece localmente a frente da onda.
- Use `centered = false` e `offset = -pivô` com o nó no ponto de montagem, filtro linear e importação sem perdas. Use regiões integrais com `filter_clip = true`. O atlas da onda é de 6.400 px de largura. Ele foi carregado na prova isolada do Godot e a renderização na fase ainda depende da integração.

## Paleta

| Uso | Hex de referência |
|---|---|
| Poeira de inversão | `#4C658B` · `#7A8EC8` · `#A8B8F0` |
| Rastro do Espectro | `#1C2944` · `#7A8EC8` · `#A8B8F0` |
| Fios e pontos de retorno | `#39E6FF` · `#A8B8F0` |
| Sombra e frente do Eclipse | `#120E24` · `#2A1B4D` · `#7378B7` · `#8977CD` |

## DA-02 e DA-03

| Régua | Meta | Resultado |
|---|---|---|
| R1 · Escala | D = 400 px e proporção uniforme. | Anel ≈ 1 D. Onda a meia escala de autoria. O corpo da prova mantém 0,2275×. |
| R3/R9 · Traço e acabamento | Traço frio discreto e bordas suaves. | Os efeitos usam arestas de alfa e cores frias. Traço escuro externo dedicado ausente. O gradiente fica no alfa e no halo da onda. |
| R4 · Tons | Planos simples e acentos com função. | Três planos frios na poeira. Duas cores de energia nos fios. Quatro bases de cor na onda, com mistura nas áreas que se sobrepõem. |
| R5 · Saturação | S > 0,80 em até 10% da área sólida. | A paleta dos FX tem máximo de 0,776 no ciano puro. Composições das cores usadas permanecem dentro do mesmo limite. A triagem de S médio para tecido pertence à referência UM01. |
| R6 · Leitura em Umbra | Pelo menos ⅔ do contorno do personagem atinge diferença de luma ≥ 0,10. | Menores resultados por recorte na tabela abaixo. Atravessar, ensaiado com o corpo a 50% de alfa, tem trechos abaixo da meta. |
| R7 · Foco dos inimigos | Sinal de perigo dos inimigos. | Os quatro efeitos pertencem ao Espectro. Os fios usam ciano funcional e a onda é escura. |
| R11 · Montagem | Pivôs, células, margem e legibilidade. | As 23 regiões foram carregadas em teste isolado no Godot 4.7.2. O menor espaço entre arte e limite da célula foi de 10 px. Verificador do projeto passou com margem mínima exigida de 8 px. |

Cada número abaixo é o menor percentual do **contorno do corpo** nos quadros de cada montagem, com a figura já na escala do jogo. A métrica é Y′ sRGB em janelas de 9 px, com limiar de 0,10. A coluna do Eclipse mede a leitura do Espectro no centro, não o alcance da onda. O alcance foi conferido no atlas circular inteiro e em vista afastada. A luma usa o recorte de referência, antes de compor os efeitos.

| Fundo | Luma Y′ | Inversão no chão | Inversão no teto | Atravessar com rastro | Toque com fios | Eclipse |
|---|---:|---:|---:|---:|---:|---:|
| Margem do Vazio | 0,106 | 98,3% | 98,3% | 64,9% | 100,0% | 99,4% |
| Jardim de Faróis | 0,159 | 89,3% | 79,8% | 49,7% | 100,0% | 93,3% |
| O Instante | 0,145 | 92,1% | 97,8% | 64,9% | 96,8% | 94,9% |
| Coração de Umbra | 0,123 | 89,3% | 93,8% | 63,9% | 97,5% | 92,1% |
| Dentro do feixe | 0,211 | 75,3% | 74,7% | 42,9% | 85,6% | 78,7% |

O Jardim de Faróis é o recorte comum de maior luma. O Coração de Umbra também foi testado por ter a menor leitura no gabarito inicial da UM00. Dentro do feixe é uma amostra local de Y′ ≈ 0,211. O rastro permanece translúcido durante todo o efeito conforme a UM01. A montagem da queda e do teto e os testes de região foram executados fora da fase.

## Referências

- DA-01, DA-02, DA-03 e DA-04 em `colaboracao/entregas/00_padrao_visual/`.
- UM00 e UM01 aprovadas, atlas local da UM10 e ficha oficial de Daymon Sagan.
- `colaboracao/pedidos/UM_lote2_producao.md`, `scripts/espectro.gd`, `scripts/umbra.gd` e roteiro da fase 4.

## SHA-256

- `UM14_inversao.png` · `3572d5af7d1cbb1115c1654f93e32387d0bf341e9a003f08ef884296dd7ae126`
- `UM14_rastro.png` · `9bc5e6544e8de7d1fe8e878da09a25e93c2be47d395762eb02984668262522f8`
- `UM14_fios.png` · `2d887123689179f1b7c74aaf7d9ecf93bc0389f30d74bcc1579635cadbf5ff01`
- `UM14_onda_eclipse.png` · `7ef07c13c02b06578cd2ac99f9206adb800da3e9d1b76b170d75e96f771dd126`
- `UM14_comparacao.png` · `e4913486b71c449568acc4a040e00e2fddc4a8ae6bb713cec77aad61920f7410`
