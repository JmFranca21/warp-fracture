# UM52 — Fundo do Jardim de Faróis

**Estado** · Entregue. João Marcelo aprovou explicitamente a publicação em 03/12/2026.
**Referências** · DA-01 a DA-04, UM00 aprovada em 01/12/2026, desenho do Farol na UM04, UM50, UM51 e pose idle do Espectro da UM10. Teste de montagem em cópia de `dev/fase-final` (`4c3cfd7`).

## Arquivos e quadro

| Arquivo | Quadro | Especificação | Função |
|---|---|---|---|
| `UM52_jardim.png` | 1, estático | 2.560 × 1.200 px, PNG RGB opaco | Camada 3 da DA-03 no Jardim. Quatro faróis distantes sobre ilhas, arcos partidos e pedestais. |
| `UM52_cena.png` | 1 prancha | 1.920 × 1.080 px, PNG RGB | Capturas do Jardim, Hélix e Verdâmia a partir de quadros de 1.280 × 720 px, reduzidos pelo mesmo fator na primeira linha. Inclui montagem com o plano jogável da UM00, pivôs e junção. |

A camada cobre 1.280 × 600 px a 0,5× uniforme. O período horizontal é de 2.560 px no arquivo e 1.280 px no jogo. A junção repete o trecho da ilha baixa entre as bordas direita e esquerda. A diferença RGB máxima entre as colunas extremas é **0/255** no arquivo e **0/255** depois da redução a 0,5×.

A composição de teste aplica paralaxe horizontal 0,55 e posiciona o topo do PNG em y = 120 px. O alfa cresce nos primeiros 116 px de jogo para preservar a profundidade da UM50 e da UM51 acima das torres. Esse ajuste é da montagem e o PNG entregue é opaco. O teste limita o desenho ao Jardim, entre x = 3.425 e x < 7.240 na fase provisória.

## Âncoras das lentes

A origem local do PNG fica no canto superior esquerdo. A âncora de cada lente é o centro do disco dourado. Use `origem_da_cópia + Vector2(x, y) * 0.5` antes de girar o feixe. Cada repetição seguinte soma 1.280 px ao x da origem. As cruzes aparecem na prancha.

| Torre da esquerda à direita | Lente no PNG | Lente local a 0,5× | L × A da ilha com torre no PNG | Altura a 0,5× |
|---|---:|---:|---:|---:|
| 1 | (329, 394) | (164.5, 197) | 228 × 382 px | 191 px |
| 2 | (947, 230) | (473.5, 115) | 375 × 477 px | 238.5 px |
| 3 | (1573, 566) | (786.5, 283) | 263 × 318 px | 159 px |
| 4 | (2178, 380) | (1089, 190) | 272 × 421 px | 210.5 px |

As alturas das quatro massas ficam entre 1,75 D e 2,62 D em tela, contando a ilha. As ruínas usam âncoras de composição, sem pivô de animação. Suas maiores dimensões ficam entre 97 e 154 px em tela (cerca de 1,07–1,69 D). A ilha de pedestais que cruza a emenda ocupa x = −121 a 186 px, módulo 2.560.

A UM00 estabelece escala de referência e cores. Ela não fixa coordenadas de lentes para os faróis distantes. As novas âncoras são medidas neste PNG. A cota de 2,5 D do Farol da UM04 é do objeto jogável, enquanto a UM52 usa a dimensão da torre somada à ilha.

## Paleta por material

| Material | Amostras de referência UM00 | Aplicação |
|---|---|---|
| Vazio e névoa | `#07060F`, `#120E24`, `#2A1B4D` | Névoa violeta em bandas amplas, de baixo contraste e saturação reduzida. |
| Rocha-vazio | `#1A1730`, `#2C2650`, `#4A3F7A` | Pedra das ilhas, torres e ruínas. Sombra, meio-tom e poucos planos de recorte amortecidos em profundidade. |
| Lentes | `#FFE9A8`, `#FFD27A` | Núcleo e anel interno, compostos sobre a cavidade. O dourado fica restrito aos quatro discos. |
| Sinalização de apoio | `#B98CFF` | Presente nas superfícies jogáveis da comparação. A pedra do fundo tem seus próprios tons fechados. |

A camada usa as amostras da UM00 como bases de mistura. As diferenças entre pixels vêm das faces pintadas, da atenuação de fundo e da suavização de arestas. A textura de fundo contém os pontos de origem dos feixes. O desenho e a rotação dos feixes pertencem à montagem por código.

## Aferição DA-02 e DA-03

| Regra | Meta | Resultado |
|---|---|---|
| R1 / C4 · Escala | Projeção uniforme e cota legível na função da peça. | 0,5× nos dois eixos. Espectro de 77 px nas quatro capturas, equivalente a Daymon de 91 px. |
| R2 · Formas | Leitura do personagem e distinção do cenário. | O manto e a postura do Espectro permanecem legíveis contra a pedra e a névoa. |
| R3 / R9 · Contorno | Traço frio, fino, quando aplicado. | Os planos de pedra definem as bordas. Traço externo dedicado em 0% do perímetro, espessura inaplicável. |
| R4 · Tons | 2–3 planos dominantes no material. Até 12 cores efetivas no corpo de figuras. | Três planos dominantes na pedra e dois planos internos nas lentes. A contagem de cores do corpo aplica-se às figuras. |
| R5 · Saturação | S médio 0,20–0,55. S > 0,80 em até 10% da área sólida. | S médio do atlas 0,530. Área com S > 0,80 de 0,0%. |
| R6 / C2 · Valores | Fundo jogável ≤ 0,20. Perímetro legível ≥ ⅔. Luma da tela 0,08–0,18 e do terço alto ≤ 0,15. | Y′ médio do atlas 0,066. Os quatro pontos passam em luma jogável e contraste do Espectro. A luma da tela no x = 5.530 ficou em 0,075. |
| R7 · Foco | Região focal indica o ataque do inimigo. | Inaplicável ao fundo. Os quatro discos identificam as origens das luzes. |
| R8 / C7 · Cor | Uma família escura e funções cromáticas distintas. | Violeta para pedra e névoa. Dourado restrito às fontes. |
| R10 · Construção | Planos amplos, direção de recorte consistente e detalhe funcional. | Faces de pedra e cornijas grandes. Lentes localizadas sob as cúpulas. |
| R11 / C1 · Montagem | Montar em contexto e verificar repetição, escala e pivôs. | Prova no Godot com UM50, UM51 e terreno provisório de Umbra. Pivôs mantêm sua posição nas cópias adjacentes. |
| C3 · Estrutura | Densidade de bordas 0,04–0,11 e área lisa ≤ 60%. Conferir também sem primeiro plano. | Dois dos quatro pontos passam. Falta 0,00014 de densidade no x = 4.150. No x = 5.530 bordas abaixo e área lisa acima das metas. |
| C6 · Luz | Um a três focos dominantes por tela e efeitos que preservam a leitura. | Lentes distantes têm área pequena. Os focos fortes nas capturas pertencem aos faróis e Olhos Faróis do plano jogável. |

### Capturas do Jardim no Godot

A máscara exata foi capturada isolando o Espectro. As medidas seguem `tools/scene_metrics.py`, com a faixa superior de HUD excluída dos cálculos da cena. A luma jogável usa o recorte y = 390–709 sem personagem. O ensaio usou Godot 4.7.2, 1.280 × 720 px, zoom 1,1 e sprite UM10 medido a 77 px. As posições abaixo são os x do personagem na fase. A câmera acompanha o deslocamento normal do personagem.

| Posição x | Y′ da tela | Y′ do terço alto | Y′ jogável | Perímetro com diferença ≥ 0,10 | ΔY′ do Espectro | Bordas | Bordas sem primeiro plano | Área lisa |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 3.700 | 0,088 | 0,069 | 0,094 | 94,9% | 0,250 | 0,04457 | 0,04457 | 52,3% |
| 4.150 | 0,082 | 0,058 | 0,089 | 84,8% | 0,285 | 0,03986 | 0,03986 | 50,7% |
| 5.530 | 0,075 | 0,044 | 0,083 | 96,1% | 0,319 | 0,02840 | 0,02840 | 65,7% |
| 6.800 | 0,087 | 0,062 | 0,093 | 99,4% | 0,332 | 0,04240 | 0,04240 | 55,5% |

A faixa jogável provisória da fase ainda não tem o conjunto final de terreno e primeiro plano. Por isso o diagnóstico de bordas coincide nas variantes com e sem primeiro plano. A montagem de direção de arte com a UM00 mede Y′ jogável de 0,120 e 75,3% do contorno legível. A arte atende às metas de leitura da UM52. A estrutura de cena no x = 4.150 e no x = 5.530 e a luma geral no x = 5.530 ficam pendentes para a montagem dos demais planos. A posição dos quatro pivôs foi testada em cópias consecutivas. A rotação dos feixes distantes fica para a integração.

## Aprovação e publicação

João Marcelo aprovou explicitamente esta entrega em 03/12/2026. Publicada em `colaboracao/entregas/UM52/` na `dev/fase-final`.

## SHA-256

| Arquivo | SHA-256 |
|---|---|

| `UM52_jardim.png` | `621910452128a40af7b59f81ae237bc0bd3f6dbf65caac6c8be98dfb65957e2b` |
| `UM52_cena.png` | `550eb2ec4b11287576b8c6c8d6c31c1d00a23e05b51410fdd7db12ef548644f5` |
