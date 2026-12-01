# UM04 — Objetos de Umbra

**Estado** · Pranchas aprovadas por João Marcelo em 01/12/2026.
**Projeto** · Warp Fracture · Umbra, fase 4 · 1º de dezembro de 2026.
**Base** · `dev/fase-final`, commit `2d723fa`. UM00, UM01, UM02 e UM03 aprovadas.

## Arquivos

| Arquivo | Conteúdo |
|---|---|
| `UM04_prancha_objetos_umbra.png` | Lâmpada em três estados, Farol e feixe, rasgo da Enguia do Vazio em repouso e aviso, onda, três estados da ponte, dois da membrana, seis destroços, interação, coletáveis, Fragmento 4 em três ângulos, esfera de silêncio e vestígios dos quatro mundos. |
| `UM04_comparacao.png` | Montagens lado a lado sobre as faixas da UM00, Daymon a 91 px, ponte em cinza, leitura da membrana e dos apoios dos destroços. |

Ambos os arquivos são PNG RGB de 1536 × 1024 px. O verificador `tools/fluxo/check_art.py` retornou `OK` para as dimensões das duas pranchas. Este é o material de referência para UM60–UM63 e UM70–UM72.

## Cotas e leitura

| Objeto | Cota de referência | Comportamento |
|---|---|---|
| Ponte de Sombra | Célula de 24 × 22 px de jogo | A célula escura sustenta. O aviso pisca 0,25 s antes da luz. A célula iluminada perde a borda contínua e fica translúcida. As faixas da ficha mostram agrupamentos visuais. |
| Destroços do Instante | 90 × 24 a 300 × 60 px de jogo | Bancada, painel, monitor, tubo, porta e laje apoiam pela face horizontal. O filete azul-gelo marca a face. O rastro segue a trajetória na montagem de produção. |
| Farol | 2,5 D ou cerca de 228 px no jogo. Feixe de até 900 px. | A lente gira e o feixe é cortado pelos sólidos. A comparação mostra a lente no recorte da torre na escala de referência. |
| Membrana | Segmentos de 24 × 96 px de jogo | A mesma trama violeta aparece parada e ondulando. A caixa de colisão e as pontas empilháveis ficam para UM63. |
| Lâmpada de Fase | Cerca de 0,4 D com suporte, aproximadamente 36 px no jogo. Raio de luz de 240 px. | Acesa, drenada por 6 s e piscando 1 s antes do retorno. A comparação inclui o suporte e a ilha. |
| Rasgo | Cerca de 0,6 D, ou 55 px no jogo | A mesma geometria da UM02 acende em vermelho 0,6 s antes do bote da Enguia do Vazio. |
| Onda de choque | 720 px de jogo de altura | Frente dourada vertical em movimento, com fragmentos de aço. A figura é reduzida na comparação. |
| Lanterna Negra | Cerca de 0,9 D ou 82 px no jogo | Apagada ou acesa com halo escuro. A montagem aplica escurecimento localizado sob a ilustração ativa. |
| Espelho de Fase | 1,2 D de largura ou 109 px de jogo | Grava com marcas de contagem e reproduz com setas lilás. Os sinais da ficha orientam os estados de produção. |
| Relógio do Instante e Ponteiro | Terminal de cerca de 1,0 D e item de 0,3 D | O terminal mostra um único ponteiro. O item aparece em peça própria. |
| Lâmina de corrente lateral | Marca baixa de chão, proporção visual de referência | Indica a direção da gravidade no Salão Torto. |
| Fragmento 4 e esfera | Fragmento de cerca de 0,35 D. Esfera de 300 px de jogo. | A ficha mostra três momentos do giro. A esfera foi reduzida a 270 px de largura na comparação. |
| Núcleo, Registro e Célula de Fase | Porte dos coletáveis de referência | Núcleo com cruz clara, Registro com carcaça de tablet e Célula em cápsula violeta. |
| Vestígios | Proporção decorativa variável | Cogumelo, esteira, observatório e corredor em bases flutuantes. |

As figuras usam redução uniforme. A prancha compacta usa ampliações locais para mostrar estados. As silhuetas pequenas são referências visuais e as cotas acima governam a produção. As medições de contraste são estáticas. A verificação de colisões, repetição das células, luz em movimento e animação fica para as folhas de produção e a montagem no Godot.

## DA-02 e DA-03

| Critério | Meta | Resultado |
|---|---|---|
| R3/R9 · bordas | Traço, quando presente, em cor fria aprovada | Materiais definidos sobretudo por planos. A sombra azul-marinho do metal tem `#253045` como referência de produção. O filete da superfície é sinal de apoio. A espessura de um traço externo dedicado não se aplica a esta prancha. |
| R4 · tons | Dois a três planos principais por material | Rocha e aço usam três referências cada. Vidro, trama e efeitos usam duas cores principais por estado. Os atlas pintados têm variações nas transições e nas facetas. |
| R5 · saturação | S médio de 0,20 a 0,55. Até 10% acima de 0,80. | Amostras de pixels opacos por grupo abaixo. Nos vestígios houve 0,02% acima de 0,80, residual nas bordas do atlas. |
| R6 · fundo | Y′ médio ≤ 0,20 | A faixa de maior luma jogável foi Jardim de Faróis, com 0,168. É o fundo principal da comparação dos perigos e das superfícies. |
| R6 · Espectro | Diferença ≥ 0,10 em pelo menos ⅔ do perímetro | Mínimo de 93,6% nos recortes selecionados. O perfil da UM01 foi medido a 77 px. |
| R11 · leitura | Apoios e perigos distinguíveis, incluindo ponte sem cor | O contraste da ponte vem do filete contínuo e da opacidade da trama. O teste por limiar de cor identificou o dourado e o vermelho apenas nos estados de perigo no conjunto avaliado. |

**Fundo.** Luma Y′ sRGB, sem HUD. O perímetro usa vizinhança de 9 px. O ΔY′ médio compara a figura com o anel externo de 2 a 8 px. A UM00 tem imagem composta. Os terços medem regiões dos quadros, e a medição por camadas de parallax depende dos respectivos arquivos de produção.

| Faixa | Luma média | Terço alto | Região jogável | Terço baixo | Perímetro do Espectro | ΔY′ médio |
|---|---:|---:|---:|---:|---:|---:|
| Margem do Vazio | 0,124 | 0,097 | 0,140 | 0,139 | 100,0% | +0,333 |
| Jardim de Faróis | 0,139 | 0,097 | 0,168 | 0,161 | 94,7% | +0,314 |
| O Instante | 0,137 | 0,117 | 0,143 | 0,164 | 97,1% | +0,323 |
| Coração de Umbra | 0,116 | 0,099 | 0,119 | 0,139 | 93,6% | +0,330 |

**Saturação e risco por cor.** Medição nos recortes de arte com alfa ≥ 95%, sem silhueta do Daymon, texto e fundo. Dourado e vermelho identificados pela combinação de intensidade e separação RGB. Névoa e efeitos muito transparentes ficam fora da amostra sólida.

| Grupo | S médio | Área com S > 0,80 | Pixels de perigo |
|---|---:|---:|---:|
| Perigos | 0,492 | 0,00% | 5,39% |
| Superfícies | 0,396 | 0,00% | 0,00% |
| Interação | 0,351 | 0,00% | 0,00% |
| Coletáveis | 0,465 | 0,00% | 0,00% |
| Vestígios | 0,407 | 0,02% | 0,00% |
| Lâmpada drenada | 0,371 | 0,00% | 0,00% |

| Ponte em cinza | Área da caixa com alfa ≥ 50% | Luma média no recorte composto |
|---|---:|---:|
| Sólida | 62,7% | 0,172 |
| Aviso | 56,9% | 0,236 |
| Iluminada | 0,0% | 0,229 |

## Paleta de referência

| Uso | Hex |
|---|---|
| Vazio e névoa da UM00 | `#07060F` · `#120E24` · `#2A1B4D` |
| Rocha-vazio | `#1A1730` · `#2C2650` · `#4A3F7A` |
| Metal e aço do Hélix | `#253045` · `#3A4A5E` · `#5B6B80` |
| Borda de apoio / luz congelada | `#B98CFF` / `#9FD8FF` |
| Tecido do vazio e pontes | `#1C1538` · `#3B2B70` |
| Membrana / Fragmento 4 | `#8B5CF6` / `#9D6BFF` |
| Lanterna, espelho e vidro | sombra `#170F26` · vidro violeta `#695186` · indicador `#C2B0EF` |
| Luz que causa dano | `#FFE9A8` · `#FFD27A` |
| Aviso do rasgo | `#E0303A` |

## Âncoras na ficha

Coordenadas da cruz em pixels com origem no canto superior esquerdo de `UM04_prancha_objetos_umbra.png`. As marcas de cada destroço apontam sua linha de apoio. As cruzes de coletáveis, efeitos flutuantes e vestígios são centros de colocação. No rasgo, a cruz demonstra a altura de saída na parede. As cruzes na lente e na fixação da Lâmpada representam os pontos funcionais de cada estado da prancha.

| Peça/estado | Posição (x, y) |
|---|---:|
| Lâmpada Acesa · lente | (125, 238) |
| Lâmpada Acesa · fixação | (109, 276) |
| Lâmpada Drenada · lente | (289, 238) |
| Lâmpada Drenada · fixação | (273, 276) |
| Lâmpada Piscando · lente | (450, 235) |
| Lâmpada Piscando · fixação | (437, 276) |
| Farol · origem do feixe | (682, 210) |
| Farol · base | (683, 317) |
| Em repouso | (937, 270) |
| Aviso vermelho | (1110, 270) |
| Frente de luz | (1383, 258) |
| Sólida | (108, 494) |
| Aviso | (276, 494) |
| Iluminada | (446, 513) |
| Parada | (625, 494) |
| Ondulando | (790, 494) |
| Bancada | (991, 479) |
| Painel de parede | (1193, 479) |
| Monitor | (1396, 480) |
| Tubo | (989, 592) |
| Porta de emergência | (1191, 592) |
| Laje de piso | (1396, 592) |
| Apagada | (122, 662) |
| Acesa · halo escuro | (324, 662) |
| Gravando | (546, 662) |
| Reproduzindo | (762, 662) |
| Relógio | (164, 805) |
| Ponteiro | (446, 778) |
| Lâmina lateral | (730, 805) |
| Núcleo | (986, 778) |
| Registro | (1192, 778) |
| Célula de Fase | (1396, 774) |
| Frente | (100, 924) |
| Três quartos | (255, 924) |
| Perfil | (411, 924) |
| Esfera de silêncio | (566, 924) |
| Verdâmia | (761, 924) |
| Ferrumgrado | (972, 924) |
| Nivária | (1183, 924) |
| Hélix | (1394, 924) |

## Referências

- UM00, UM01 e UM02 em `colaboracao/entregas/`. A UM00 fornece os recortes de cena e o tecido da ponte. A UM01 fornece o perfil do Espectro. A UM02 fornece o rasgo da Enguia.
- Ficha de Daymon e Prancha de Elementos do Laboratório Hélix em `arte_original/00_Referencias_oficiais/`. A silhueta usa a pose de espera do atlas de Daymon.
- `E1_pedra_musgo.png` e `GL04_prancha_objetos_v2.png` para a construção visual das peças.
- `docs/fases/umbra_final/roteiro_fase4_e_final.md` e especificações de UM60–UM63 e UM70–UM72.

## SHA-256

- `UM04_prancha_objetos_umbra.png` · `042bcfe19f661e358273180ee6074881b37600618cbdfb7a66a4b1f51b1407eb`
- `UM04_comparacao.png` · `44c9a2fd98f4505e43b4c92f9284be8a3c65a453a50a479d471521e98253073d`
