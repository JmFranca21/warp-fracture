# UM56 — Decoração média e pequena de Umbra

**Estado** · Aprovada por João Marcelo em 02/12/2026.

**Base** · DA-01 a DA-04, UM00 aprovada em 01/12/2026, terrenos UM55 e roteiro da Fase 4. A prova usa uma cópia local da prévia da `dev/fase-final` com o terreno UM55 e a pose de espera do Espectro da UM10.

## Entregáveis

| Arquivo | Formato | Uso |
|---|---|---|
| `UM56_decoracao.png` | 2.048 × 2.048 px · PNG RGBA | 16 peças estáticas em grade de 4 × 4. Células de 512 × 512 px, na ordem da tabela. |
| `UM56_cena.png` | 1.920 × 1.080 px · PNG RGB | Quatro capturas no Godot, catálogo visual e ensaio sobre a faixa do Coração aprovada na UM00. |

As peças são decorativas e ficam no plano das ilhas. O atlas tem margem transparente e bordas suavizadas. Nenhuma peça contém linha de apoio, luz dourada ou sombra projetada. Os fios são filamentos inertes da fratura. Podem ser espelhados pelo eixo vertical na base para acompanhar uma ilha montada de cabeça para baixo.

## Escalas, quadros e âncoras

D = 400 px na ficha. A redução uniforme de 0,2275 projeta Daymon a 91 px e o Espectro a cerca de 77 px. A dimensão dominante de cada peça é o maior lado de sua caixa com alfa ≥ 128. Todas as bases coincidem com o mesmo pivô local **(256, 430)**. O último pixel sólido do apoio fica em y = 429. O pivô absoluto no atlas é a origem da célula somada a (256, 430).

O pedido indica três escalas e dá intervalos a duas classes. A produção mantém as classes pedidas e subdivide a média em baixa e alta. Na DA-03, as faixas de C4 são referências de composição por câmera. Os elementos grandes que estruturam as telas vêm do terreno e dos fundos. A ficha UM00 apresenta a paleta e exemplos de superfícies. Ela não estabelece âncoras individuais para estes adereços. Os valores abaixo foram medidos no atlas.

| Quadro | Peça | Origem no atlas | Caixa sólida local L × A | Classe | D | Dimensão em jogo |
|---:|---|---:|---:|---|---:|---:|
| 01 | Cristais negros agrupados | (0, 0) | 330 × 332 px | Média alta | 0,830 | 75,5 px |
| 02 | Cristal duplo | (512, 0) | 68 × 93 px | Pequena | 0,233 | 21,2 px |
| 03 | Raiz seca alta | (1.024, 0) | 284 × 284 px | Média alta | 0,710 | 64,6 px |
| 04 | Raiz seca rasteira | (1.536, 0) | 179 × 92 px | Média baixa | 0,448 | 40,7 px |
| 05 | Ossada de pedra arqueada | (0, 512) | 397 × 315 px | Média alta | 0,993 | 90,3 px |
| 06 | Ossada de pedra pequena | (512, 512) | 100 × 86 px | Pequena | 0,250 | 22,8 px |
| 07 | Pedestal alto quebrado | (1.024, 512) | 334 × 372 px | Média alta | 0,930 | 84,6 px |
| 08 | Pedestal baixo partido | (1.536, 512) | 233 × 87 px | Média baixa | 0,583 | 53,0 px |
| 09 | Cogumelo murcho de Verdâmia | (0, 1.024) | 211 × 212 px | Média baixa | 0,530 | 48,2 px |
| 10 | Engrenagem de Ferrumgrado | (512, 1.024) | 109 × 105 px | Pequena | 0,273 | 24,8 px |
| 11 | Pingente de gelo de Nivária | (1.024, 1.024) | 78 × 104 px | Pequena | 0,260 | 23,7 px |
| 12 | Parafuso do Hélix | (1.536, 1.024) | 75 × 57 px | Pequena | 0,188 | 17,1 px |
| 13 | Fio de fratura arqueado | (0, 1.536) | 168 × 42 px | Média baixa | 0,420 | 38,2 px |
| 14 | Fio de fratura bifurcado | (512, 1.536) | 107 × 254 px | Média alta | 0,635 | 57,8 px |
| 15 | Fio de fratura entrelaçado | (1.024, 1.536) | 281 × 43 px | Média alta | 0,703 | 63,9 px |
| 16 | Fio de fratura curto | (1.536, 1.536) | 45 × 78 px | Pequena | 0,195 | 17,7 px |

## Cores por material

| Material | Hex usados como bases | Aplicação |
|---|---|---|
| Cristais negros | `#1A1730` · `#2C2650` · `#4A3F7A` | Face opaca de obsidiana com recorte frio. |
| Raízes secas | `#1A1730` · `#2C2650` · `#4A3F7A` | Sombra violeta e dois planos de fibra petrificada. |
| Ossadas | `#26243D` · `#3B3558` · `#50476B` | Três tons de pedra cinza-violeta. |
| Pedestais | `#1A1730` · `#2C2650` · `#4A3F7A` | Rocha-vazio da UM00, aplicada à estrutura do Jardim. |
| Verdâmia | `#18353B` · `#2B565B` · `#508487` | Verde-azulado amortecido no cogumelo murcho. |
| Ferrumgrado | `#29263A` · `#45404C` · `#6C5459` | Metal oxidado da engrenagem. Tons contidos para caber em Umbra. |
| Nivária | `#202B45` · `#394C67` · `#637894` | Corpo azul-frio do pingente. |
| Hélix | `#263045` · `#3A4A5E` · `#5B6B80` | Azul-aço com chanfro frio no parafuso. |
| Fios de fratura | `#30244C` · `#543B81` · `#795AA5` | Violeta apagado da mesma família funcional de `#9D6BFF`. |

Os hex da UM00 servem como base para a rocha e os materiais dos outros mundos. O acabamento inclui valores entre planos nas bordas e atenuação em profundidade. As cores derivadas das ossadas e da ferrugem completam a paleta da UM56.

## DA-02 e DA-03

| Régua | Meta | Resultado |
|---|---|---|
| R1 / C4 · Escala | Pequena 0,1–0,3 D. Média 0,4–1,0 D. Escala uniforme. | Pequena: 0,188–0,273 D · Média baixa: 0,420–0,583 D · Média alta: 0,635–0,993 D. |
| R2 · Forma | Avatar distinto dos adereços na escala de jogo. | Espectro de 77 px nas quatro capturas. Pedestais e cristais usam superfícies mais escuras que os apoios. |
| R3 / R9 · Contorno | Traço frio fino quando aplicado. | As peças se separam por faces e valor. Traço escuro dedicado em 0% da silhueta. |
| R4 · Tons | 2–3 planos dominantes por material. | Três tons dominantes por família, com suavização nas transições. |
| R5 · Saturação | S médio 0,20–0,55. Até 10% da área sólida acima de 0,80. | Médias 0,214–0,531 por célula. Área S > 0,80 de 0,0%. |
| R6 / C2 · Valores | Y′ da faixa jogável ≤ 0,20. Diferença ≥ 0,10 em pelo menos ⅔ do contorno do Espectro. | Faixa jogável 0,090–0,115. Perímetro do Espectro 76,0%–99,4%. |
| R7 · Foco dos inimigos | Indicação de ataque. | Inaplicável à decoração. |
| R8 / C7 · Cor | Uma família de material por função. | Violeta escuro nas peças de Umbra. As variações dos outros mundos ficam nos quatro vestígios. |
| R10 · Construção | Planos grandes, detalhe orientado pela função do material. | Formas largas nas peças médias, pouca segmentação nas pequenas. Nenhum brilho funcional pintado. |
| R11 · Montagem | Escala, âncora e visibilidade em contexto. | 16 bases alinhadas e margens livres no atlas. As quatro zonas foram montadas na cópia local do Godot. |
| C3 · Estrutura | Densidade de borda 0,04–0,11 e área lisa ≤ 60% no conjunto da cena. | As medidas com e sem decoração estão abaixo. A composição definitiva inclui os demais planos da fase. |

### Godot e faixa de referência

Capturas de 1.280 × 720 px com zoom 1,1, HUD oculto e Espectro na escala solicitada. Y′ segue sRGB nos pesos 0,2126 / 0,7152 / 0,0722. A luma de jogo foi medida em y = 130–689, sem o personagem. A separação usa a máscara da pose isolada e janelas de 9 px. A prova foi repetida com a decoração oculta para medir sua contribuição na estrutura da cena.

| Zona | Y′ da tela | Y′ topo | Y′ faixa jogável | Contorno legível | ΔY′ médio | Bordas | Bordas sem UM56 | Área lisa |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| Margem do Vazio | 0,107 | 0,090 | 0,103 | 99,4% | 0,345 | 0,0471 | 0,0420 | 44,9% |
| Jardim de Faróis | 0,090 | 0,070 | 0,090 | 91,1% | 0,312 | 0,0395 | 0,0304 | 47,2% |
| O Instante | 0,112 | 0,105 | 0,115 | 76,0% | 0,263 | 0,0474 | 0,0439 | 34,6% |
| Coração de Umbra | 0,095 | 0,129 | 0,096 | 99,4% | 0,319 | 0,0409 | 0,0336 | 58,1% |

A régua C3 segue pendente na montagem provisória do Jardim de Faróis.

Sobre a faixa do Coração da UM00, a pose do Espectro ao lado da ossada manteve **97,2% do contorno legível**. As 16 peças foram compostas individualmente no mesmo teste. A diferença média de luma entre cada adereço e o fundo ficou em **0,045–0,132**. O menor contraste médio aparece em **pedestal baixo partido**. O critério de dois terços da DA-02 aplica-se ao avatar. Os adereços foram avaliados quanto à separação visual sem assumir o papel de luz ou apoio.

## Aprovação e pendências

Aprovação explícita de João Marcelo recebida em 02/12/2026. A distribuição testada nas ilhas é uma amostra de montagem e a colocação final fica para a integração. Entrega registrada em `colaboracao/STATUS.md`.

## SHA-256

| Arquivo | SHA-256 |
|---|---|
| `UM56_decoracao.png` | `a17578facfa5c8e2b77785b2d3424682f8666e5c3521b679fb80d7349e30dc91` |
| `UM56_cena.png` | `bacaf6ba4fe1fcf7aac4d2ef8d462b1790886f05ee09305cc8396bf79346da94` |
