# UM03 — Eco na luta final

**Estado** · Ficha aprovada por João Marcelo em 01/12/2026.
**Projeto** · Warp Fracture · Câmara Central do Hélix · 1º de dezembro de 2026.
**Base** · `dev/fase-final`, commit `f80af61`. UM00, UM01 e UM02 aprovadas. A decisão D13 estabelece o magenta para o Eco final.

## Arquivos

| Arquivo | Conteúdo |
|---|---|
| `UM03_ficha_eco_final.png` | Eco base lateral direita e frontal, janela de cópia de 0,8 s, aviso e agarrão do Abraço, peito aberto, colosso frontal no topo da Máquina de Dobra e detalhes. |
| `UM03_formas_eco.png` | Lince, Autômato, Yeti e Espectro, cada um com referência de Daymon, corpo lateral do Eco, golpe-assinatura e núcleo exposto. A placa do Eco-Autômato aparece destacada para o ímã arrancar. |
| `UM03_comparacao.png` | Os quatro pares em D = 400, em escala de jogo, com e sem núcleo exposto, e em silhueta. |

As três pranchas são arquivos PNG RGB de 1536 × 1024 px. A verificação de dimensões com `tools/fluxo/check_art.py` retornou `OK`. A UM03 é a referência para EC100–EC107. O anel do colosso é um estudo de encaixe da UM03. O cenário e a versão de produção da máquina vêm na UM05 e nas peças CC.

## Escala e DA-02

D = 400 px. A e L são altura e largura da caixa com alfa ≥ 50% do corpo em repouso, excluindo FX. No colosso, a cota de 2,5 D mede cabeça, torso e mãos, e a montagem com a máquina mede 1033 px de altura. As figuras de referência da prancha de formas aparecem reduzidas com a mesma escala dentro de cada par. A comparação mostra a escala de autoria e a projeção uniforme de 0,2275×.

| Figura | L × A (px) | A/D | L/D | L/A | S médio | Área com S > 0,80 |
|---|---:|---:|---:|---:|---:|---:|
| Eco base | 189 × 399 | 0,998 | 0,472 | 0,474 | 0,467 | 0,0% |
| Eco-Lince | 298 × 243 | 0,608 | 0,745 | 1,226 | 0,497 | 0,0% |
| Eco-Autômato | 270 × 400 | 1,000 | 0,675 | 0,675 | 0,513 | 0,0% |
| Eco-Yeti | 189 × 413 | 1,032 | 0,472 | 0,458 | 0,467 | 0,0% |
| Eco-Espectro | 130 × 339 | 0,848 | 0,325 | 0,383 | 0,525 | 0,0% |
| Colosso | 1370 × 1000 | 2,500 | 3,425 | 1,370 | 0,539 | 0,3% |

| Critério | Meta | Resultado |
|---|---|---|
| R1 · Escala | Base 1,0 D, colosso 2,5 D, cópias no tamanho de Daymon | Base em quadro nominal de 400 px, com 399 px de máscara no perfil. Colosso com 1000 px de corpo. Os quatro pares usam a mesma caixa. |
| R3 e R9 · Contorno | Traço frio em até 50% do perímetro, com mediana ≤ 4 px e P90 ≤ 6 px | Sem traço externo novo aplicado nas versões recoloridas, 0% de cobertura adicional. As bordas das figuras vêm dos planos e dos recortes. Espessura do traço original do A0 e das placas do Autômato não foi reclassificada. A cavidade do núcleo usa `#253045`. |
| R4 · Tons | 2–3 por material dominante, até 12 cores efetivas | Três tons de roxo-grafite no corpo e um recorte nas bordas iluminadas. Nos perfis, agrupamento por paleta registrou 5–7 amostras dominantes fora do antialias. A gradação herdada do A0 e as facetas geradas do colosso têm valores intermediários. |
| R5 · Saturação | Média HSV 0,20–0,55 e área S > 0,80 até 10% | Média de 0,467–0,539. Área acima de 0,80 chega a 0,3% na montagem do colosso. S = 0,706 para o magenta de D13. |
| R6 · Contraste | Fundo ≤ 0,20. Diferença ≥ 0,10 em pelo menos dois terços da borda | Base e quatro perfis passaram no fundo da Câmara e no recorte de O Instante. O colosso foi conferido no fundo da Câmara. |
| R11 · Leitura na montagem | Cópia reconhecível, acento distinto e núcleo visível | As quatro duplas tiveram 100% de sobreposição da máscara lateral em repouso. A geometria do Eco base coincide com o recorte do A0. Todas as peças expostas tiveram núcleo legível à escala prevista. A inspeção é estática e independe da integração no Godot. |

### Contraste e núcleo

Luma Y′ sRGB. Fundo escuro de referência da Câmara `#0A1220`, Y′ = 0,068. Recorte de O Instante da UM00 como fundo de teste, Y′ = 0,139. Fração de perímetro avaliada em janelas de 9 px com diferença absoluta ≥ 0,10, conforme o método de `tools/scene_metrics.py`. A caixa do núcleo usa o sinal magenta claro e os reflexos claros centrais visíveis na projeção de jogo.

| Figura | Perímetro · Câmara | Perímetro · O Instante | Núcleo em jogo (px) | Luma máxima do núcleo |
|---|---:|---:|---:|---:|
| Eco base | 96,3% | 87,2% | 7 × 8 | 0,952 |
| Eco-Lince | 95,0% | 77,0% | 6 × 6 | 0,980 |
| Eco-Autômato | 88,5% | 74,3% | 10 × 9 | 0,951 |
| Eco-Yeti | 86,6% | 73,6% | 6 × 8 | 0,961 |
| Eco-Espectro | 98,8% | 75,4% | 5 × 8 | 0,983 |
| Colosso | 68,8% | — | 41 × 41 | 0,930 |

O Lince mede cerca de 56 px de altura em jogo. O Autômato, o Yeti e o Espectro medem aproximadamente 91, 94 e 77 px. O colosso mede cerca de 228 px de altura. Os valores dos recortes descrevem as montagens das pranchas. A integração ainda precisa conferir movimento, visibilidade do núcleo durante o ataque e ajuste do colosso ao anel final.

## Paleta e decisões de representação

| Uso | Cores |
|---|---|
| Roxo-grafite | `#1E1430` · `#2E1F4A` · `#4A3270` |
| Recorte frio | `#715C92` |
| Rachadura e núcleo do Eco | `#C04BFF` e facetas magenta |
| Olhos e centro luminoso | `#F2E9FF` · `#FBE5FF` |
| Armadura da cavidade | `#253045` |
| Traje Âncora de Daymon | `#39E6FF` na comparação. O autômato de referência tem ciano próprio `#2EC7E6`. |

A faixa ciano na imagem de Daymon em forma Yeti é um estudo de posição para a comparação com a rachadura de D13. O atlas de Nivária não traz essa faixa lateral como parte do recorte usado. O Eco-Autômato exposto usa a ficha do corpo com o braço-ímã fora da vista, para mostrar a placa do peito separada e o ponto fraco. O perfil neutro conserva o ímã na silhueta. As poses de ação são estudos. O aviso e o agarrão do Eco base reutilizam os quadros equivalentes da A4.

## Âncoras

Coordenadas em pixels na própria prancha, com origem no canto superior esquerdo. As cruzes apontam para o núcleo em perfil e exposto. As poses base compartilham y = 545 na ficha. Cada par lateral da prancha de formas compartilha y = 411.

| Marca | Posição (x, y) |
|---|---:|
| Eco base · Lateral direita | (237, 281) |
| Eco base · Frontal | (504, 289) |
| Colosso · núcleo no torso | (1128, 459) |
| Eco base · núcleo exposto | (602, 708) |
| Eco-Lince · perfil | (339, 364) |
| Eco-Lince · núcleo exposto | (254, 893) |
| Eco-Autômato · perfil | (667, 313) |
| Eco-Autômato · núcleo exposto | (529, 875) |
| Placa avulsa · centro | (675, 858) |
| Eco-Yeti · perfil | (1056, 289) |
| Eco-Yeti · núcleo exposto | (959, 864) |
| Eco-Espectro · perfil | (1428, 295) |
| Eco-Espectro · núcleo exposto | (1333, 850) |

## Referências

- A0 e folhas A1–A5 em `colaboracao/entregas/`, com os quadros de aviso e agarrão da A4. A0 segue como referência do Eco no Hélix.
- `colaboracao/entregas/VD_verdamia/D0_lince.png` e `assets/verdamia/lince/lince_sheet.png`.
- `colaboracao/entregas/DF02/DF02_ficha_automato_v2.png` para a geometria do Autômato.
- `assets/nivaria/yeti/yeti_sheet.png` da `dev/neve-fase` em `d263fec`. Escala em jogo 0,5× e perfil lateral da fileira de virada.
- `colaboracao/entregas/UM00/` e `colaboracao/entregas/UM01/`.
- `docs/fases/umbra_final/esboco_camara_central.png` e Prancha de Elementos do Laboratório Hélix para o encaixe do colosso.

## SHA-256

- `UM03_ficha_eco_final.png` · `93a023cec6d836d93e6b73acebb3872c2941c3ec786dc99957821a6a13f005a9`
- `UM03_formas_eco.png` · `12ed53da584ada941a16dc01baf0a5a397a8c72fb726edb3b0087a08a4d99dd3`
- `UM03_comparacao.png` · `a58841c6e07fa49c9807c346b40ec500cb8015ce4eb72cdc91a11ef9048ef4aa`
