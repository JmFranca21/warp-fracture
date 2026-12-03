# UM12 — Espectro · Exposição

**Estado** · Entregue. João Marcelo aprovou explicitamente a publicação em 03/12/2026.
**Projeto** · Warp Fracture · Umbra, fase 4 · 1º de dezembro de 2026.  
**Referências** · UM01 aprovada. Folhas da UM10 usadas para a prova de montagem. Base `dev/fase-final`, commit `4c3cfd7`.

## Folha de produção

`UM12_exposicao.png` tem **2.048 × 1.536 px em PNG RGBA**, três fileiras e quatro colunas. As células são de 512 × 512 px e preservam a transparência. A fileira 1 acompanha 1/3 de Exposição, a fileira 2 acompanha 2/3 e a fileira 3 mostra o impacto com o medidor cheio. A tabela usa numeração começando em 1. As caixas medidas têm limite final exclusivo.

| Fileira | Coluna | Estado | Picos de alfa | Caixa da sobreposição (x₀, y₀) – (x₁, y₁) |
|---|---|---|---:|---|
| 1 | 1 | Filetes junto à dobra do manto | 125/255 | (180, 229) – (320, 362) |
| 1 | 2 | Pico do filete do ombro | 120/255 | (178, 222) – (317, 360) |
| 1 | 3 | O filete do ombro afina | 93/255 | (186, 225) – (314, 359) |
| 1 | 4 | A fumaça baixa persiste | 112/255 | (188, 232) – (314, 361) |
| 2 | 1 | O contorno acende | 199/255 | (174, 131) – (346, 474) |
| 2 | 2 | O recorte ganha largura | 222/255 | (170, 131) – (343, 474) |
| 2 | 3 | Pico do recorte branco | 240/255 | (181, 131) – (336, 474) |
| 2 | 4 | O recorte volta à largura inicial | 222/255 | (183, 131) – (337, 474) |
| 3 | 1 | Pico do clarão | 240/255 | (176, 124) – (330, 481) |
| 3 | 2 | O tecido reaparece | 178/255 | (175, 127) – (327, 478) |
| 3 | 3 | O clarão se dissipa | 87/255 | (182, 130) – (324, 475) |
| 3 | 4 | Último resíduo branco | 37/255 | (185, 133) – (322, 473) |

As fileiras 1 e 2 são loops de quatro quadros. Sugestão inicial de 9 fps para a fumaça e 10 fps para o recorte. A fileira 3 toca uma vez, a partir do evento de dano, com sugestão de 24 fps. Os valores do medidor e o momento de impacto seguem o controlador do jogo.

## Escala e encaixe

| Ponto | Cota na célula | Uso |
|---|---|---|
| Apoio normal | (256, 480) | Pivô comum aos 12 quadros, alinhado à origem do corpo. |
| Ponta inferior do manto de referência | y = 472 | Limite exclusivo da máscara sólida no primeiro quadro do idle. O apoio fica 8 px abaixo. |
| Olho no idle de referência | (297, 196), arredondado | Referência de proteção. Alfa da sobreposição igual a zero nos pixels ciano e na margem do olho. |
| Emissor A · costas | (229, 280) | Fumaça superior nas costas. |
| Emissor B · barra | (205, 360) | Fumaça inferior nas costas. |
| Emissor C · frente do manto | (296, 348) | Fumaça voltada para a frente. |
| Apoio de teto da UM10 | (256, 32) | No último quadro da inversão, a camada segue a pose já virada da UM10. |

O perfil de origem é o da UM01, com 130 × 340 px em autoria e ~30 × 77 px em jogo. A redução usa o mesmo fator de Daymon, 0,2275, sem ajuste independente de largura e altura. O planar de referência mede 360 × 196 px em autoria e cerca de 82 × 45 px em jogo. As posições acima são a tradução da ficha de personagem para a célula de produção.

## Montagem da Exposição

No repouso, componha a célula RGBA diretamente sobre `UM10_idle` quadro 1. Para as demais poses, use o mesmo pivô do corpo e adapte a sobreposição à máscara do quadro ativo. O atlas guarda a fumaça pintada e o desenho de referência do recorte e do clarão. A comparação e a prévia usam essa adaptação.

1. Leia o RGBA com importação sem perdas. Os pixels com `#DAE4F1` identificam a fumaça. Recorte A em (105, 196)–(242, 291), B em (91, 291)–(236, 379) e C em (278, 251)–(394, 365), em coordenadas da célula. Mantenha o alfa e translade cada recorte pelo deslocamento entre seu emissor de origem e o ponto equivalente do quadro ativo. Quando o emissor troca de lado, espelhe o recorte em torno do próprio ponto. Preserve a subida da fumaça.
2. Na fileira 2, aplique o branco `#F1F8FF` à borda da máscara ativa. Os quatro quadros usam largura interna de 9 / 10,5 / 11,5 / 10,5 px de autoria, queda suave de alfa no interior e até 2 px de recorte externo. Os ganhos de alfa são 0,78 / 0,87 / 0,94 / 0,87. Na fileira 3, aplique `#F8FBFF` sobre a máscara ativa com ganhos de 0,94 / 0,70 / 0,34 / 0,10 e um halo curto que encolhe junto com o clarão. A fileira 1 usa a fumaça sozinha.
3. Preserve os pixels ciano e o olho em todos os estágios. Na prova, a máscara ciano usa R < 110, G > 158, B > 189 no sólido, dilatada em 5 px, com proteção circular adicional de 19 px centrada na pupila. A fumaça é atenuada no interior da silhueta. A última pose da inversão usa o apoio da UM10 em y = 32 e recebe o efeito na máscara já invertida.

### Posições usadas na prova de movimento

Os emissores foram medidos na borda do corpo ao longo do eixo que vai do olho à extremidade do manto. A e B estão a 35% e 68% do comprimento no lado das costas e C está a 60% no lado oposto. Para reproduzir a seleção, use a direção principal da silhueta orientada do olho ao manto e a mediana dos pixels extremos nas seções transversais. Isso permite preparar as posições uma vez por quadro de cada folha. As posições abaixo correspondem aos quadros que aparecem na comparação.

| Pose da UM10 | Olho | Emissor A | Emissor B | Emissor C |
|---|---|---|---|---|
| `idle` · 1 | (297, 196) | (229, 280) | (205, 360) | (296, 348) |
| `move` · 3 | (329, 238) | (236, 298) | (183, 371) | (269, 386) |
| `move` · 5 | (320, 223) | (236, 285) | (207, 359) | (276, 360) |
| `fall` · 3 | (348, 203) | (242, 217) | (138, 210) | (196, 314) |
| `fall` · 4 | (347, 203) | (242, 223) | (141, 228) | (208, 322) |
| `inversao` · 3 | (315, 278) | (229, 242) | (150, 232) | (168, 274) |
| `inversao` · 6 | (296, 315) | (294, 228) | (289, 148) | (221, 170) |

## DA-02 e DA-03

| Régua | Meta | Resultado |
|---|---|---|
| R1 · Escala | D = 400 px, Espectro 0,85 D em repouso, escala uniforme. | O atlas acompanha o corpo em 0,2275×, com o pivô da UM01. |
| R3/R9 · Contorno | Até 50% de traço escuro, com cores frias. | O efeito não acrescenta traço escuro. A linha clara é o estado temporário de Exposição, e o tecido conserva a paleta UM01. |
| R4 · Tons | Planos do manto aprovados. | Três cores claras de FX e variação de alfa. As cinco cores-base continuam no corpo da UM10. |
| R5 · Saturação | Até 10% da área sólida com S > 0,80. | Na sobreposição, S das três tintas varia de 0,027 a 0,095 e nenhum pixel ultrapassa 0,80. O efeito é branco frio. |
| R6 · Luma e perímetro | Fundo comum ≤ 0,20 e contraste de ≥ 0,10 em pelo menos ⅔ do contorno. | Quatro recortes típicos entre 0,106 e 0,159 de Y′. Menor cobertura com Exposição nos recortes típicos de **78,6%**. |
| R7 · Foco de ataque | Para inimigos. | O Espectro é jogável. O alerta da Exposição usa branco frio e preserva o olho ciano. |
| R10/R11 · Sobreposição | Efeito junto ao corpo e leitura com move, fall e inversão. | Prova sobre os 44 quadros corporais, com as 12 células da sobreposição. Zero de alfa nos pixels ciano protegidos. Margens de pelo menos 31 px na folha e 2 px nas montagens dentro da célula. |
| Grade e laço | 4 × 3, PNG RGBA e ciclos estáveis. | As 12 regiões carregaram em um projeto isolado no Godot 4.7.2. Os dois ciclos repetem com a fase da fumaça escalonada entre os emissores. |

O contraste usa luma Y′ sRGB e janelas de 9 px sobre o perímetro da figura diminuída à escala de jogo. A tabela registra o menor valor entre os quadros de repouso, deslocamento, queda e inversão de cada estado.

| Recorte | Y′ fundo de teste | Espectro base | Fumaça | Recorte | Clarão |
|---|---:|---:|---:|---:|---:|
| Margem do Vazio | 0,106 | 87,2% | 87,2% | 94,9% | 97,6% |
| Jardim de Faróis | 0,159 | 78,6% | 78,6% | 85,7% | 88,7% |
| O Instante | 0,145 | 85,3% | 85,3% | 92,6% | 92,6% |
| Coração de Umbra | 0,123 | 82,9% | 82,9% | 88,1% | 94,0% |
| Dentro do feixe | 0,211 | 67,1% | 67,1% | 71,3% | 75,6% |

O Jardim de Faróis é a faixa comum mais clara da UM00. O Coração de Umbra também entra na comparação, pois teve a menor separação com o gabarito provisório da UM00. Dentro do feixe, o fundo local tem Y′ = 0,211. A coluna de clarão inclui o quarto quadro, que conserva só o resíduo do impacto.

### Passagem de último para primeiro quadro

A diferença de alfa diminui as células para 116 × 116 px e compara as máscaras em relação à maior área do par. Essa medida cobre a troca de quadros da sobreposição na referência parada.

| Ciclo | Último → primeiro | Maior diferença interna |
|---|---:|---:|
| Fumaça fina | 57,0% | 88,6% |
| Recorte e fumaça | 21,3% | 21,4% |

## Entrega e validação

- `UM12_comparacao.png` mostra os três estágios e a montagem em escala de jogo. A prévia animada é material de revisão.
- A validação cobriu a graduação dos quadros, o alfa, a proteção do ciano e a montagem sobre a UM10. A ligação com o medidor e o teste durante a fase ficam para a integração em `scripts/espectro.gd`.
- Referências de estilo e escala em DA-01, DA-02, DA-03 e DA-04, nas pranchas e tabelas UM00/UM01 e na ficha oficial de Daymon.

## SHA-256

- `UM12_exposicao.png` · `ad19abfe3b71b4080ce397dd6609e95c0e1f9b3ced7cbf9cae7ccadadebcd194`
- `UM12_comparacao.png` · `89c8b2b389d46dea929569b70f6204e5b5567330612c0cf659be48601acf8bda`
