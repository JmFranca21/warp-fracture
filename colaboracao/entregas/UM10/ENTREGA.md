# UM10 — Espectro · folhas de movimento

**Estado** · Entregue. João Marcelo aprovou explicitamente a publicação em 03/12/2026.
**Projeto** · Warp Fracture · Umbra, fase 4 · 1º de dezembro de 2026.  
**Referência aprovada** · UM01, perfil direito, planar e Atravessar. Base da branch `dev/fase-final`, commit `4c3cfd7`.

## Folhas de produção

Oito PNGs RGBA. Cada folha tem uma fileira de células de 512 × 512 px, lidas da esquerda para a direita. São 44 quadros. A orientação base é para a direita. O fundo das folhas é transparente.

| Arquivo | Dimensões | Quadros | Loop | FPS de referência | Sequência |
|---|---:|---:|---|---:|---|
| `UM10_idle.png` | 4096 × 512 | 8 | Sim | 10 | 1–8 · repouso. As três pontas do manto oscilam com fases diferentes. |
| `UM10_move.png` | 4096 × 512 | 8 | Sim | 13 | 1–8 · corpo inclinado para a direita, barra puxada para trás e recorte estável no capuz. |
| `UM10_jump.png` | 1536 × 512 | 3 | Não | 14 | 1 · impulso com o manto recolhido. 2 · extensão. 3 · ápice com a barra começando a abrir. |
| `UM10_fall.png` | 2048 × 512 | 4 | Sim | 11 | 1–2 · manto parcialmente recolhido. 3–4 · manto aberto e planando. |
| `UM10_inversao.png` | 3072 × 512 | 6 | Não | 30 | 1–6 · 0°, 42°, 90°, 122°, 153° e 180°. O quadro 3 mostra o perfil durante a virada. O apoio final está no teto. |
| `UM10_atravessar.png` | 2560 × 512 | 5 | Não | 28 | 1–5 · alongamento do manto, com a opacidade máxima em 50% em todos os quadros. |
| `UM10_hurt.png` | 1024 × 512 | 2 | Não | 18 | 1 · silhueta em clarão branco frio. 2 · retorno das cores com leve recuo. |
| `UM10_death.png` | 4096 × 512 | 8 | Não | 12 | 1 · figura íntegra. 2–6 · dissolução da ponta até o capuz. 7–8 · últimos fragmentos em perda de opacidade. |


Os FPS são referências iniciais. A inversão em seis quadros a 30 fps corresponde aos 0,20 s da prévia. O Atravessar em cinco quadros a 28 fps arredonda os 0,18 s de `DASH_T`. A duração das ações e os gatilhos seguem o controlador do jogo. O último quadro de morte deixa resíduos breves do capuz e a animação termina com a remoção visual da figura.

## Escala, apoios e inversão

| Medida | Valor |
|---|---|
| Daymon de referência | D = 400 px. Projeção de 91 px com escala uniforme 0,2275×. |
| Perfil da UM01 | 130 × 340 px na caixa de origem, ou aproximadamente 30 × 77 px de jogo. Relações A/D = 0,85, L/D = 0,325 e L/A ≈ 0,382. A máscara sólida dos quadros de referência mede 339 px de altura por causa da suavização nas extremidades. |
| Planando | Caixa de origem 360 × 196 px da UM01, ou aproximadamente 82 × 45 px de jogo. O terceiro quadro da queda usa a mesma silhueta com ajuste no recorte claro. |
| Pivô normal | (256, 480) na célula, ou (512 × i + 256, 480) na folha, com índice i começando em zero. Repouso, deslocamento e impacto posicionam a borda sólida inferior em y = 472. |
| Apoio invertido | (256, 32) na sexta célula da inversão. A borda sólida superior fica em y = 40. O arquivo termina com o mesmo perfil do primeiro quadro, espelhado em y e ainda voltado à direita. |
| Centro gráfico da virada | (256, 256), usado para envolver o giro inteiro na célula. O quadro 3 representa 90°. Os quadros aéreos conservam as coordenadas do atlas e a barra pode ficar acima da âncora. |
| Contrato de integração | Célula íntegra de 512 × 512. Com a origem do nó no apoio e `centered=false`, use o deslocamento (−256, −480) para a pose normal. O sexto quadro já vem invertido e usa (−256, −32) quando instalado pelo apoio do teto. Compense a mudança de posição da origem durante a transição para que a troca de célula seja contínua. |

A cota de largura em repouso vem da vista lateral da UM01. A cota da vista frontal serve para aquela vista, e a de 360 × 196 px serve ao plano de voo. Inversão, Atravessar e salto mudam a pose dentro da mesma escala de autoria. O branco de impacto e as mudanças de alfa da dissolução são estados da figura. O rastro do Atravessar pertence à UM14.

## Paleta de produção

| Uso | Hex |
|---|---|
| Forro frio do capuz | `#101923` |
| Sombra do manto | `#1C2944` |
| Plano médio do manto, mangas e mão | `#4C658B` |
| Recorte claro frio | `#A8B8F0` |
| Marca do Traje Âncora e olho | `#39E6FF` |
| Clarão de impacto | `#FBFDFF` como destino da mistura |

## Aferição DA-02 e DA-03

| Régua | Meta | Resultado |
|---|---|---|
| R1 · Escala | Perfil 0,85 D. Fator uniforme de 0,2275. | Origem 130 × 340 px e planar 360 × 196 px da UM01. A prévia mantém a escala de jogo em todos os estados. |
| R3/R9 · Contorno escuro | ≤ 50% do perímetro. Mediana ≤ 4 px e P90 ≤ 6 px quando houver traço. | 0% de traço escuro externo dedicado. A sombra encosta na borda como parte dos planos do tecido. O forro usa `#101923`. Espessuras de traço não se aplicam. |
| R4 · Tons | Dois ou três tons no material dominante. Até 12 cores efetivas. | Três planos do tecido, um forro e um ciano. Cinco cores-base herdadas. Nas bordas há antialias e mistura local dos planos. |
| R5 · Saturação | Média 0,20–0,55. Até 10% com S > 0,80. | S médio 0,448–0,468 em pixels sólidos dos cinco estados opacos de movimento. Área S > 0,80 de 0,0%. O ciano puro tem S = 0,776. |
| R6 · Contraste em cena | Fundo jogável ≤ 0,20. \|ΔY′\| ≥ 0,10 em pelo menos ⅔ do perímetro. | Nos quatro recortes de Umbra, pelo menos 79,2% nos quadros mensuráveis de movimento, impacto e dissolução. Pelo menos 71,2% nos cinco quadros do Atravessar. Os valores dentro do feixe estão abaixo. |
| R7 · Foco de ataque | Para inimigos. | A UM10 representa uma forma jogável. |
| R10 · Desenho | Planos definidos, luz de recorte coerente. | Capuz, olho oval, Traje Âncora e três pontas do manto preservados. O recorte claro já existente foi reforçado sobre o manto do Atravessar e do planar. |
| R11 · Montagem | Grade, alinhamento, loops e leitura em escala de jogo. | 44 quadros em oito atlases carregados em Godot 4.7.2, em projeto isolado. O validador do repositório passou nas oito folhas com margem mínima exigida de 8 px. O código de Umbra continua com desenho provisório até a integração. |

O contraste usa Y′ sRGB e diferenças locais em janela de 9 px da figura reduzida. O cálculo compara os pixels mesclados sobre o fundo com a vizinhança externa e usa a borda relativa à opacidade da pose. Os valores são os menores por estado. As partículas finais da dissolução ficam pequenas demais para amostra estável de perímetro.

| Recorte | Y′ médio do fundo | Repouso | Deslocamento | Salto | Queda | Inversão | Atravessar | Impacto | Dissolução |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| Margem do Vazio | 0,106 | 93,3% | 91,5% | 97,3% | 88,0% | 95,2% | 76,1% | 100,0% | 91,5% |
| Jardim de Faróis | 0,159 | 87,3% | 87,2% | 85,9% | 84,9% | 79,2% | 71,2% | 100,0% | 88,3% |
| O Instante | 0,145 | 90,9% | 84,8% | 91,6% | 86,8% | 90,3% | 75,0% | 100,0% | 87,5% |
| Coração de Umbra | 0,123 | 90,9% | 89,6% | 92,8% | 83,1% | 85,7% | 74,5% | 100,0% | 91,5% |
| Dentro do feixe | 0,211 | 69,7% | 69,3% | 70,1% | 67,6% | 66,9% | 52,7% | 97,1% | 65,0% |

A faixa normal usada como teste principal é o Jardim de Faróis, que tem a maior luma jogável da UM00. O Coração de Umbra também foi testado, pois foi o menor resultado do gabarito provisório da UM00. Dentro do feixe, a luma de 0,211 excede a meta geral da cena. O Atravessar conserva o alfa máximo solicitado de 128/255 mesmo quando o feixe reduz o contraste. A aprovação visual precisa considerar essa passagem. A aferição cobre amostras estáticas da mesma arte montada em escala de jogo, não substitui a validação na fase.

## Bordas e fechamento dos ciclos

A margem usa a menor distância de qualquer pixel com alfa diferente de zero à borda da sua célula.

| Folha | Menor margem |
|---|---:|
| idle | 37 px |
| move | 36 px |
| jump | 37 px |
| fall | 30 px |
| inversao | 39 px |
| atravessar | 9 px |
| hurt | 38 px |
| death | 39 px |

A variação do alfa é a diferença absoluta entre as duas máscaras, dividida pela maior área das duas, após redução a 116 px por célula. Nos três ciclos, a passagem do último quadro ao primeiro é da mesma ordem que as transições internas.

| Loop | Último → primeiro | Maior entre quadros internos |
|---|---:|---:|
| idle | 11,4% | 13,9% |
| move | 22,3% | 28,8% |
| fall | 33,1% | 35,3% |

`UM10_comparacao.png` mostra Daymon e Lince de Verdâmia ao lado do Espectro, a Sombra Imitadora da UM02 e os recortes da UM00. A Sombra copia a silhueta de propósito. O olho vermelho e a ausência da marca ciano distinguem a imitação. A prévia animada é material de revisão separado.

## Referências

- DA-01, DA-02, DA-03 e DA-04 em `colaboracao/entregas/00_padrao_visual/`.
- Ficha oficial de Daymon Sagan, `D0_lince.png`, fichas UM00, UM01 e UM02 e guias de produção em `colaboracao/`.
- `scripts/espectro.gd` e `docs/fases/umbra_final/roteiro_fase4_e_final.md`.

## SHA-256

- `UM10_idle.png` · `0235f2e7e7bc5d04f36d349a3c51b91a0823b8ff9d32de1dcfe5e7e7eadeb22a`
- `UM10_move.png` · `123b6ce7165442d672350a28fb5462de88bf37dc3c448d6d0b2cedd5d24820ef`
- `UM10_jump.png` · `ad246ef5accd14916f1f7d0f20a7e32a165369fcf898aeca8ce9f0cdea5ad70c`
- `UM10_fall.png` · `007e7ced9db2e82cdc25a91a4c1583b61be9991972fb07688278b6f9775edad6`
- `UM10_inversao.png` · `d61955ee34755f157c0286de3ec8780e7aebb16f6f0eaad9b709c07a0fd951fa`
- `UM10_atravessar.png` · `909d82c8f0fb8e85704c7d6558ee55624ab930197a5f473331989af60d62b25e`
- `UM10_hurt.png` · `3ec7011ca2d0e2b84043882813aa996960f4701aaf00dffcf81737109a081f58`
- `UM10_death.png` · `ad0ed983b419f7b5ecd50986b370d7c7b0c3220ad79e896a5447dd627271ac5d`
- `UM10_comparacao.png` · `c1058f9ce80dec3a0f57b9f1bf670af66ab8bf6ecdb84cd81c12df69ab40483a`
