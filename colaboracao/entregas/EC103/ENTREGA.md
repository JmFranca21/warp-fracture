# EC103 — Eco-Yeti na luta final

**Estado** · Entregue. Aprovada por João Marcelo no fluxo combinado em 03/12/2026.

**Base consultada** · `dev/fase-final` em `a91b43a`, DA-01 a DA-04, [UM03, prancha 2](../UM03/ENTREGA.md), [UM05](../UM05/ENTREGA.md), roteiro da Fase 4 e `assets/nivaria/yeti/yeti_sheet.png` com `yeti_meta.json` da `dev/neve-fase` em `d263fec`. A folha do Yeti tem o mesmo SHA-256 nas duas branches (`fc4f1c52449fe497347a102d701a11171fee522ac224407698d2ae31a6aa45f0`). A prova consultou também a escala do Yeti e o raio de colisão de `scripts/cc_bola.gd`.

## Arquivos e quadros

As folhas de produção usam **PNG RGBA**, células de **380 × 250 px** e leitura da esquerda para a direita. O Eco olha à direita. O fundo é transparente. Apenas as pranchas de comparação trazem guias e legendas.

| Arquivo | Dimensões | Conteúdo |
|---|---:|---|
| `EC103_yeti.png` | 2.280 × 1.000 px | 6 colunas × 4 fileiras, 20 quadros e 4 células vazias nas duas últimas fileiras. |
| `EC103_bola.png` | 2.280 × 500 px | 6 colunas × 2 fileiras, 12 quadros. |
| `EC103_ancoras.json` | — | Apoio, centro da bola, núcleo e caixa de alfa por quadro. Inclui posições de prova da bola durante o empurrão. |
| `EC103_comparacao.png` | 1.920 × 1.080 px | Daymon, Yeti do jogador, Eco-Yeti, referência UM03, faixas da UM05 e captura no Godot. |
| `EC103_quadros.png` | 1.920 × 1.340 px | Sequências com as âncoras de cada quadro. |
| `EC103_previa.gif` | 896 × 500 px | 30 quadros com captura a 1× e detalhe ampliado. |

| Folha | Fileira | Estado | Quadros | Movimento |
|---|---:|---|---:|---|
| Yeti | 1 | Repouso | 6 | O peito e a cabeça oscilam. Repete. |
| Yeti | 2 | Rolar a bola | 6 | Flexiona, puxa, estende os braços e termina o empurrão. |
| Yeti | 3 | Atingido pela bola | 4 | Reage ao impacto, recua e expõe o núcleo. |
| Yeti | 4 | Núcleo exposto | 4 | O núcleo pulsa com os pés na mesma linha. Repete. |
| Bola | 1 | Rolar | 6 | As facetas giram ao redor do mesmo centro. Repete. |
| Bola | 2 | Quebrar | 6 | A trinca abre, revela o interior roxo e solta os fragmentos. |

## Apoios, núcleo e escala

Coordenadas em pixels locais à célula, com origem no canto superior esquerdo. Numeração de quadros e fileiras começa em 1. A montagem desenha ambos os PNGs a **0,5×**.

| Peça | Pivô local | Montagem |
|---|---:|---|
| Eco-Yeti | (190, 240) | Apoio do rig do Yeti. Para espelhar, refletir ao redor do pivô. O núcleo acompanha a reflexão. |
| Bola | (190, 125) | Centro da bola em rolagem e quebra. O apoio visual de referência fica em (190, 213), a 44 px de jogo abaixo do centro. |

O apoio do Eco segue `yeti_meta.json` e o repouso usa o perfil direito da terceira coluna da segunda fileira da folha de Nivária, como a UM03. A máscara com alfa ≥ 50% mede **86 × 188 px** no repouso 1 e coincide com a máscara do Yeti nessa pose. A 0,5×, são **43 × 94 px** em jogo. Na régua de autoria da UM03, corresponde a **189 × 413 px** com D = 400. A bola usa o diâmetro nominal de **176 px** a 2×, equivalente à colisão de **88 px** em jogo. A silhueta arredondada e facetada varia de 171 a 174 px de largura e de 164 a 175 px de altura, com a base no mesmo nível em alfa ≥ 50% nos seis quadros.

| Estado | Núcleo por quadro |
|---|---|
| Repouso | (192, 135) · (193, 134) · (193, 133) · (192, 132) · (191, 133) · (191, 134) |
| Rolar a bola | (196, 135) · (197, 151) · (199, 158) · (200, 155) · (213, 134) · (202, 142) |
| Atingido | (178, 134) · (163, 129) · (183, 143) · (184, 133) |
| Núcleo exposto | (192, 135) · (191, 137) · (192, 135) · (193, 133) |

Na UM03, o núcleo do perfil fica em (1056, 289), e o núcleo exposto em (959, 864), coordenadas da própria prancha. A marca na folha segue o mesmo ponto anatômico em cada pose.

## Paleta

| Material ou função | Hex de referência |
|---|---|
| Pelo, sombra e planos principais | `#1E1430` · `#2E1F4A` · `#4A3270` |
| Recorte frio | `#715C92` |
| Cavidade do núcleo | `#253045` |
| Rachadura do Eco | `#C04BFF` |
| Olho e centro luminoso | `#F2E9FF` · `#FBE5FF` |
| Neve e facetas externas | `#D8CBF1` · `#B5A1D8` · `#8D73B7` |
| Interior da bola | `#2E1F4A` · `#4A3270` · `#715C92` |

## DA-02 · meta e resultado

| Régua | Meta | Resultado |
|---|---|---|
| R1 · escala | Apoio, grade e escala do Yeti do jogador. | Célula de 380 × 250 px, apoio (190, 240), fator 0,5×, A/D 1,033 e L/D 0,473 em repouso. |
| R2 · forma | Silhueta reconhecível da cópia. | Máscara de repouso idêntica à do perfil direito da folha de Nivária; proporções e recorte encontrados na UM03. |
| R3 · contorno | Só traço frio, em até 50% do perímetro. | 0% de cobertura adicional de traço escuro na figura. A cobertura dos planos escuros herdados da fonte não foi medida separadamente. |
| R4 · tons | 2–3 tons dominantes por material, até 12 cores efetivas. | Três planos-base de pelo, três de gelo e 11 hex de referência no conjunto. Os acabamentos preservam cores intermediárias de pintura e suavização. O total de cores efetivas não foi aferido. |
| R5 · saturação | Média HSV 0,20–0,55 e até 10% da área com S > 0,80. | 0,305–0,447 no Eco e 0,229–0,318 na bola. 0,0% acima de 0,80 nos quadros com área a alfa ≥ 95%. |
| R6 · contraste | Fundo com Y′ ≤ 0,20 e diferença ≥ 0,10 em dois terços do perímetro. | Faixa jogável do corredor UM05 com Y′ 0,164. Eco passou em 69,2–96,6% do contorno no corredor e 72,8–93,8% na Câmara. Bola em rolagem passou em 100% e 95,4–100%, respectivamente. Na quebra, o menor valor foi 85,6%. O último resíduo da quebra não tem núcleo sólido a alfa ≥ 50%. |
| R7 · foco | Área de 4–10%, diferença ≥ 0,20, vermelho de perigo como regra geral. | Núcleo magenta pela D13. No ciclo exposto, a mancha mede de 7 × 8 a 9 × 10 px em jogo, com miolo de 3 × 4 a 5 × 5 px e ΔY′ médio de 0,221–0,252. A mancha ocupa 1,64–2,38% da silhueta, abaixo da faixa geral. Preservado o núcleo compacto da UM03. |
| R8 · paleta | Roxo-grafite, recorte frio e magenta do Eco. | Paleta D13 aplicada em todos os estados. |
| R9 · espessura | Mediana ≤ 4 px e P90 ≤ 6 px a D = 400. | Sem novo traço escuro aplicado. A espessura do desenho-fonte não foi aferida separadamente. |
| R10 · construção | Planos amplos, recorte em um sentido e detalhe funcional. | Pelagem em massas da ficha; flexão e extensão no empurrão; gelo de facetas amplas que abre em lascas com interior roxo. |
| R11 · montagem | Apoio constante, quadros sem cortes e ciclos contínuos. | 20 quadros do corpo e 12 da bola, todos com transparência total nas bordas da célula. Menor margem de 8 px no corpo e 12 px na bola. |

As medições de R6 usam luma sRGB no interior e exterior do contorno a 0,5×, em janelas de 9 px. A transição do último ao primeiro quadro teve diferença RGB média de 0,026 no repouso, 0,029 no núcleo e 0,104 na bola. Esses valores estão dentro do intervalo das transições consecutivas de cada ciclo.

## Prova em jogo e pendências

Prova no Godot 4.7.2, viewport 1.280 × 720 px, a 1×. A captura usou o Eco espelhado no Ato I e a dobra de Nivária no Ato II. O teste acionou a bola pelo ataque da arena e registrou a devolução pelo Yeti do jogador, o impacto e a abertura do núcleo. Todas as poses e os quadros da bola foram desenhados no Godot. A seleção de quadros e as posições da bola durante o empurrão foram controladas pelo ensaio. Ainda ficam pendentes a ligação das folhas aos estados no jogo e os tempos definitivos.

## SHA-256

- `EC103_ancoras.json` · `e027c04f37e6f3c707d56f1025364a62cbe9548482e88140f2c4c72493fd0715`
- `EC103_bola.png` · `77ce1a7e0a07c18b73351fd469ca697fa1dfe68683a5f34e75d9e775d23729f2`
- `EC103_comparacao.png` · `b2236c0e0632ef365542cf972547be4afce60d1b64aee6b9e09719008c794f61`
- `EC103_previa.gif` · `734933a698c718bc2ab6497731002b473c8245e4502292dfa3551e4f46f8da78`
- `EC103_quadros.png` · `c0fa24a2886eaaab8f81b9985b9728ff349b608e825dbcb11335dba523c1962f`
- `EC103_yeti.png` · `7c0385a805d56705d2cefebdd3eb53fb553843c918dd02ddb2a98db3c8798bfa`
