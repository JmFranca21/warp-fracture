# UM05 — Câmara Central

**Estado** · Pranchas aprovadas por João Marcelo em 01/12/2026.  
**Projeto** · Warp Fracture · final · 1º de dezembro de 2026.  
**Base de geometria** · `scripts/camara.gd` na `dev/fase-final`, commit `bb9dcd8`.

## Arquivos para revisão

| Arquivo | Conteúdo |
|---|---|
| `UM05_prancha_camara_central.png` | Câmara do Ato I, Máquina de Dobra desligada, ligada e rasgada, quatro dobras do Ato II, Dobra Dupla e corredor fraturado. |
| `UM05_esquema_arena.png` | Arena cotada com Daymon e Eco em silhueta, eixo do anel, chão e plataformas. Corte do Poço da Máquina com as quatro etapas e a alavanca no topo. |
| `UM05_comparacao.png` | Recorte aprovado do Hélix ao lado da Câmara, chão alinhado em cada linha e ensaio de leitura com Daymon a 91 px e o Espectro da UM01 a 77 px. |

Os três PNGs têm 1.536 × 1.024 px e são pranchas de referência para CC50–CC55. Os recortes pintados representam materiais, cor e leitura geral. As posições e proporções de jogo são as cotadas no esquema.

## Arena e âncoras

A origem local da arena é (1.760, −900) no mundo. A projeção no PNG parte de (75, 190) a 0,52×.

| Elemento | Coordenada local de jogo | Coordenada global de jogo | Âncora no PNG do esquema |
|---|---:|---:|---:|
| Chão da arena | y = 900 | y = 0 | y = 658 |
| Centro do anel e eixo do espelho | (800, 420) | (2.560, −480) | (491, 408) |
| Plataforma suspensa esquerda, início da face superior | (230, 600) | (1.990, −300) | (195, 502) |
| Plataforma suspensa direita, início da face superior | (1.110, 600) | (2.870, −300) | (652, 502) |
| Poleiro esquerdo, início da face superior | (0, 340) | (1.760, −560) | (75, 367) |
| Poleiro direito, início da face superior | (1.460, 340) | (3.220, −560) | (834, 367) |
| Entrada esquerda, vértice alto | (0, 740) | (1.760, −160) | (75, 575) |
| Lâmpadas de Umbra | (360, 480) e (1.240, 480) | (2.120, −420) e (3.000, −420) | Posições listadas no quadro de âncoras |
| Farol de teto | (800, 20) | (2.560, −880) | Posição listada no quadro de âncoras |

A arena tem 1.600 × 900 px. O raio definido do anel é 320 px, com cerca de 700 px de diâmetro incluindo a carcaça. Os dois apoios centrais têm 260 × 24 px e ficam 300 px acima do chão, com ganchos 90 px acima. Os poleiros têm 140 × 20 px e ficam a +560 px. Os quatro pontos físicos de instalação estão em (2.330, 0), (2.790, 0), (2.120, −300) e (3.000, −300) no mundo. A prancha da máquina usa composição cardinal para mostrar as quatro cores. O esquema projeta as posições angulares da prévia.

A Dobra Dupla mostra Verdâmia à esquerda e Ferrumgrado à direita. Na prévia, os pares seguem a ordem das dobras e a costura oscila 520 px para cada lado do centro. A imagem mostra um instante e duas setas indicam o deslocamento. As posições de chão da comparação são y = 333 na primeira linha, y = 623 na segunda e y = 899 na terceira.

## Poço da Máquina

O corte usa x global de 2.110 a 3.010, base em y = −960, extensão nominal de 3.600 px e origem no PNG em (969, 177). As divisões funcionais seguem `SECOES`, enquanto as faixas cenográficas seguem `_draw_poco()`. A ilustração de fundo acompanha as faixas e os apoios cotados reproduzem os sólidos.

| De baixo para cima | Geometria jogável |
|---|---|
| Verdâmia | Dois paredões entre y = −960 e −1.760. A chaminé central tem 172 px livres. |
| Ferrumgrado | Beirais a y = −1.940, −2.120, −2.300 e −2.480. Os três primeiros têm 180 px e a transição tem 270 px. Cada ponto de gancho magnético está a +90 px do beiral. |
| Nivária | Beirais a y = −2.660, −2.840, −3.020 e −3.200. Três com 230 px e o de transição com 410 px. Ganchos de gelo e bolas de neve que caem. |
| Umbra | Lajes de 300 × 30 px em y = −3.490 e −3.780, separadas por 290 px na vertical. A inversão de gravidade permite subir. |
| Topo e vazio | Patamar em y = −4.070. Máquina em (2.400, −4.070), alavanca em (2.170, −4.070), projetada em (982, 284). O vazio sobe a até 90 px/s e desacelera perto do jogador. |

O pedido contém medidas da prévia e um trecho de descrição anterior. As cotas do esquema priorizam a prévia, incluindo as extensões de 270 px e 410 px nos beirais de transição e a entrada de 160 px.

## Paleta e assinatura dos materiais

| Material ou função | Hex de referência | Organização dos valores |
|---|---|---|
| Aço do Hélix | `#0A1220` · `#141B26` · `#1E2A3A` · `#3A4A5E` | Fundo escuro separado dos três planos da carcaça. |
| Bordas e luz do laboratório | `#253045` · `#E8F4FF` · `#2EC7E6` | Contorno frio de referência nos objetos. Ciano nas arestas úteis. |
| Fratura | `#6B2FA8` · `#B26CEB` | Dois planos, com o núcleo mais claro. |
| Ilhas de Umbra | `#1A1730` · `#2C2650` · `#B98CFF` | Duas faces de rocha e filete de apoio. |
| Soquetes e sinais de dobra | `#A6E05A` · `#F2B24C` · `#FF8FD0` · `#9D6BFF` | Verdâmia, Ferrumgrado, Nivária e Umbra, nessa sequência. Lima e âmbar seguem a paleta do pedido de arte. |
| Vermelho e dourado de perigo | `#E0303A` · `#FFE9A8` | Dourado da dobra de Umbra concentrado nas fontes e no feixe. |
| Daymon e Eco | `#39E6FF` · `#C04BFF` | Ciano de Daymon e magenta de Eco. Base de Eco em `#1E1430`, `#2E1F4A` e `#4A3270`. |

## DA-02 e DA-03

| Critério | Meta | Resultado |
|---|---|---|
| R1 · escala | D = 400 px na referência. Daymon em torno de 91 px no jogo, redução uniforme. | Daymon e Eco em escala no esquema. Daymon de 91 px e Espectro de 77 px na comparação. |
| R3/R9 · contorno | Contorno frio e discreto. | Aço e rocha construídos com arestas de sombra. `#253045` é o hex de referência para o contorno de produção. Nos PNGs há variações pintadas e suavização de bordas. |
| R4 · tons | Dois a três planos por material, com luz e sinais isolados. | Três planos de aço, dois de rocha e dois de fratura na paleta. Os recortes têm cores intermediárias da suavização e da pintura. |
| R5 · saturação | S médio de 0,20 a 0,55 e até 10% com S > 0,80. | Saturação dos recortes novos e do anel na tabela. O Hélix aprovado aparece com a cor da captura. |
| R6 · fundo jogável | Y′ médio ≤ 0,20. | Pico nas regiões jogáveis novas de **0,164**. |
| R6 · contraste do Espectro | ΔY′ ≥ 0,10 em ⅔ do perímetro. | Menor proporção dos recortes novos de **90,6%**. |
| R10/R11 · montagem | Contorno de apoio comum, dobras reconhecíveis e iluminação contida. | Câmara e dobras em vista lateral, com chão pareado nos recortes. Corredor com ilhas suspensas. |

A luma Y′ sRGB usa os pesos 0,2126 / 0,7152 / 0,0722. A análise usa faixas superior, média e jogável (o terço imediatamente acima do chão) dentro do recorte composto, sem figuras nem marcas da comparação. O perímetro usa uma vizinhança de 9 px e o ΔY′ médio compara a figura com um anel externo de 2 a 8 px. S é a saturação HSV.

| Recorte | Y′ médio | Alto | Meio | Jogável | Contorno legível | ΔY′ médio | S médio | Área S > 0,80 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| Laboratório Hélix · cena aprovada | 0,107 | 0,079 | 0,126 | 0,128 | 88,3% | 0,328 | 0,601 | 1,06% |
| Câmara Central · referência UM05 | 0,117 | 0,112 | 0,122 | 0,127 | 94,7% | 0,287 | 0,550 | 0,25% |
| Verdâmia | 0,132 | 0,099 | 0,129 | 0,137 | 98,8% | 0,326 | 0,450 | 0,01% |
| Ferrumgrado | 0,100 | 0,089 | 0,093 | 0,097 | 100,0% | 0,339 | 0,542 | 0,10% |
| Nivária | 0,135 | 0,142 | 0,086 | 0,142 | 95,9% | 0,320 | 0,545 | 0,16% |
| Umbra | 0,090 | 0,084 | 0,066 | 0,102 | 100,0% | 0,347 | 0,538 | 0,11% |
| Dobra Dupla | 0,123 | 0,105 | 0,118 | 0,122 | 100,0% | 0,335 | 0,490 | 0,08% |
| Corredor fraturado | 0,129 | 0,087 | 0,144 | 0,164 | 90,6% | 0,259 | 0,526 | 0,15% |

A amostra do anel considera pixels com alfa ≥ 95% nos recortes originais.

| Anel | S médio | Área S > 0,80 |
|---|---:|---:|
| Desligado | 0,439 | 0,18% |
| Ligado | 0,440 | 1,42% |
| Rasgado | 0,443 | 1,52% |

## Limites da revisão

A luma e o contraste acima medem regiões de quadros compostos. A medição por camada independente de parallax depende dos arquivos de produção da CC50. A costura, a rotação do farol, a subida do vazio e as colisões foram conferidas como referências do roteiro e da geometria em código. As pranchas são estáticas e a montagem dos novos assets no Godot pertence ao lote de produção.

## Referências

- Prancha de Elementos do Laboratório Hélix e ficha de Daymon em `arte_original/00_Referencias_oficiais/`. Cena aprovada em `docs/auditoria_cena/comparacao_cenas.png`.
- DA-01 a DA-04, PT00 para linguagem do arco, UM00 para materiais de Umbra, UM01 para Espectro, UM03 e A0 para Eco, UM04 para o Farol.
- VD para cogumelos e raízes, GL00 para gelo e DF02 como referência de forma do maquinário.
- `colaboracao/pedidos/UM_lote1_fichas.md`, `docs/fases/umbra_final/esboco_camara_central.png`, roteiro do final e `scripts/camara.gd`.

## SHA-256

- `UM05_prancha_camara_central.png` · `535f5777fe9fd26a281e612c857d7d12aa0c16469ed54971e311eecf54bd98fc`
- `UM05_esquema_arena.png` · `330490c7e8d13895cf40d14b910ba91dbe3458be4c45c28f919d7486c87dd503`
- `UM05_comparacao.png` · `f7f96e3f22005784cd63f6c2a2f2a66c840046daf2a6b7e68fe170fdb821fa61`
