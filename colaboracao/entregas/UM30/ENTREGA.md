# UM30 — Sombra Imitadora

**Estado** · Entregue. João Marcelo aprovou explicitamente a publicação em 03/12/2026.
**Projeto** · Warp Fracture · Umbra, fase 4 · 1º de dezembro de 2026.  
**Base** · `dev/fase-final` (`4c3cfd7`), UM02 aprovada e UM00 como cenário de referência. O deslocamento usa as poses da UM10 para preservar a semelhança com o Espectro.

## Folha de produção

`UM30_sombra.png` tem **4.096 × 2.560 px**, em PNG RGBA, com 8 colunas e 5 fileiras de **512 × 512 px**. São 34 quadros em perfil à direita. As duas últimas células das fileiras 1, 2 e 4 ficam transparentes e fora da animação. As colunas são lidas da esquerda para a direita.

| Fileira | Estado | Quadros | Ciclo | Ritmo de referência |
|---|---|---:|---|---|
| 1 | Surgir do chão | 6 | Único | 0,50 s, como o progresso de surgimento na prévia |
| 2 | Repouso | 6 | Loop | 9 fps |
| 3 | Mover | 8 | Loop | 13 fps, acompanhando as poses da UM10 |
| 4 | Inverter | 6 | Único | 0,20 s como referência da virada visual do Espectro |
| 5 | Desfazer na luz | 8 | Único | 0,60 s, como `DESFAZ` em `scripts/um_sombra.gd` |

A renderização deve usar as células completas, sem aparar pixels. As poses de teto podem ser mostradas com espelhamento vertical do repouso ou do deslocamento. Os quadros da virada já têm a rotação desenhada.

## Escala e apoios

| Cota | Medida |
|---|---|
| Daymon | D = 400 px em autoria, 91 px de jogo |
| Perfil de repouso | 340 × 130 px (altura × largura) na ficha. Alfa ≥ 128 dá 339 × 130 px na folha, pela suavização das bordas. A/D ≈ 0,85, L/D = 0,325, L/A ≈ 0,383. |
| Projeção | Escala uniforme 0,2275×. Sombra em repouso com cerca de 77 × 30 px de jogo. |
| Apoio na célula | (256, 480), com a caixa sólida em repouso e ao mover terminando em y = 472. |
| Âncora no atlas | (512 × coluna + 256, 512 × fileira + 480), com índices a partir de zero. |
| Inversão | A virada desenhada ocorre em torno do centro da célula. O quadro 6 tem a barra sólida a partir de y = 40 e a referência de apoio do teto em (256, 32). |
| Ponta do olho de referência | Centro aproximado em (296, 196) no quadro 1 do repouso. |

Para montar, use `centered = false`, `offset = Vector2(-256, -480)`, filtro linear e `filter_clip = true`. A coordenada de autoria (256, 480) é comum a toda a folha. Ao alinhar a última célula de inversão ao teto, compense o deslocamento da barra já virada. Quando a origem do nó estiver no teto, o deslocamento dessa célula é (−256, −32). Mantenha a posição do centro visual durante essa troca e ao passar para o repouso já espelhado. Se alternar a direção em X, espelhe em torno do pivô.

O surgimento revela a pose em escala integral acima da linha de nascimento. O quadro final do surgimento coincide com o primeiro repouso. A dissolução segue a UM02 do capuz para a barra, com poucos fiapos em índigo. Os segundos do atraso, o dano de contato e a regra da luz são dados da lógica existente em `scripts/um_sombra.gd`. A folha representa a animação desses estados.

## Lista de quadros

Caixas locais com limites finais exclusivos. O alfa total inclui vapor e bordas suaves.

| Estado | Quadro | Leitura | Caixa RGBA |
|---|---:|---|---|
| Surgir do chão | 1 | A ponta do capuz emerge | (209, 413) – (321, 473) |
| Surgir do chão | 2 | O olho aparece rente ao chão | (201, 390) – (321, 473) |
| Surgir do chão | 3 | Capuz e ombros emergem | (192, 323) – (321, 473) |
| Surgir do chão | 4 | O torso se levanta | (184, 245) – (326, 474) |
| Surgir do chão | 5 | As pontas do manto saem da sombra | (177, 171) – (337, 476) |
| Surgir do chão | 6 | Perfil inteiro | (191, 133) – (321, 473) |
| Repouso | 1 | Pose de referência | (191, 133) – (321, 473) |
| Repouso | 2 | A barra ondula para trás | (185, 133) – (323, 473) |
| Repouso | 3 | As pontas se abrem | (182, 133) – (323, 473) |
| Repouso | 4 | A barra retorna ao eixo | (190, 133) – (321, 473) |
| Repouso | 5 | As pontas se recolhem | (196, 134) – (320, 474) |
| Repouso | 6 | A ondulação volta à pose de referência | (195, 133) – (320, 473) |
| Mover | 1 | Inclinação para a frente | (133, 170) – (365, 475) |
| Mover | 2 | O manto se alonga para trás | (127, 164) – (368, 476) |
| Mover | 3 | As pontas se abrem | (130, 164) – (366, 476) |
| Mover | 4 | Recuperação das abas | (150, 153) – (361, 474) |
| Mover | 5 | O manto se recolhe | (174, 151) – (356, 475) |
| Mover | 6 | A barra volta a descer | (173, 151) – (353, 475) |
| Mover | 7 | A inclinação retorna | (163, 154) – (354, 474) |
| Mover | 8 | Preparação da emenda | (147, 163) – (359, 475) |
| Inverter | 1 | 0° · Apoio normal | (191, 133) – (321, 473) |
| Inverter | 2 | 42° · Capuz vira à frente | (81, 158) – (369, 404) |
| Inverter | 3 | 90° · Meio da inversão | (39, 222) – (379, 291) |
| Inverter | 4 | 122° · O manto acompanha a virada | (59, 150) – (369, 327) |
| Inverter | 5 | 153° · Aproximação da pose de teto | (123, 77) – (352, 368) |
| Inverter | 6 | 180° · Perfil invertido | (191, 39) – (321, 379) |
| Desfazer na luz | 1 | Forma inteira ao tocar a luz | (191, 133) – (321, 473) |
| Desfazer na luz | 2 | Fibras se soltam do capuz | (191, 99) – (321, 473) |
| Desfazer na luz | 3 | O olho se apaga | (191, 122) – (316, 473) |
| Desfazer na luz | 4 | O capuz se desfaz | (191, 185) – (311, 473) |
| Desfazer na luz | 5 | A fumaça alcança o torso | (191, 252) – (304, 473) |
| Desfazer na luz | 6 | Resta a barra | (191, 310) – (308, 473) |
| Desfazer na luz | 7 | Últimas pontas | (191, 356) – (272, 473) |
| Desfazer na luz | 8 | Últimos fiapos | (188, 399) – (263, 473) |

## Paleta e aferição DA-02 / DA-03

| Material | Hex |
|---|---|
| Manto e fumaça | Sombra `#1D1728`, plano médio `#3D2F4D`, recorte `#8C789E`. |
| Cavidade do rosto | `#101923`. |
| Olho de perigo | `#E0303A`. |

| Régua | Meta | Resultado |
|---|---|---|
| R1 · Escala | 0,85 D. Geometria de perfil da UM02. | Apoio com 8 px de folga até o manto. Escala uniforme. A largura muda com os gestos do tecido. |
| R3/R9 · Contorno | Traço escuro até 50%, mediana ≤ 4 px e P90 ≤ 6 px quando houver traço. | 0% de traço escuro externo dedicado. As áreas frias na borda são planos do tecido. O forro usa `#101923`. A espessura de traço dedicado não se aplica. |
| R4 · Tons | 2–3 planos no material dominante, até 12 cores efetivas. | Três planos de manto, um de cavidade e um de olho. Cinco cores de referência com transições locais de antialias. O recorte lilás existente ganha presença nas poses rápidas. |
| R5 · Saturação | 0,20–0,55 em média e até 10% acima de 0,80. | Pixels de alfa ≥ 95% em repouso, deslocamento e inversão têm S médio 0,300–0,355. Área acima de 0,80 de 0,0%. O vermelho puro tem S = 0,786. |
| R6 · Fundo e figura | Fundo ≤ 0,20. Diferença ≥ 0,10 em dois terços da borda. | A tabela abaixo registra os piores quadros em cada estado. |
| R7 · Foco | 4–10% ou exceção aprovada. ΔY′ ≥ 0,20 e eixo menor ≥ 2 px de jogo. | Olho único de perfil, exceção da UM02. Nos estados ativos a área é de 1,3%–1,6%, o menor eixo tem 2 px e o ΔY′ medido varia de 0,212–0,222. |
| R10/R11 · Montagem | Leitura, pivô constante, folhas sem cortes e ciclos contínuos. | 34 regiões e 6 reservas transparentes conferidas. Menor folga com qualquer alfa de 36 px. A folha carregou em Godot 4.7.2 isolado e passou no verificador do repositório com margem exigida de 16 px. |

A diferença de luma do olho compara o vermelho com uma vizinhança de 7 px de autoria dentro do corpo. Quando tabulada, a caixa do vermelho em jogo usa a máscara após redução. A porcentagem de contorno usa diferenças locais em janelas de 9 px sobre o sprite reduzido a 0,2275×. As amostras de fumaça residual sem perímetro suficiente estão fora da métrica.

| Fundo | Y′ médio | Surgir | Repouso | Mover | Inverter | Desfazer |
|---|---:|---:|---:|---:|---:|---:|
| Margem do Vazio | 0,106 | 74,0% | 80,0% | 98,2% | 79,2% | 62,2% |
| Jardim de Faróis | 0,159 | 37,9% | 72,6% | 83,5% | 58,3% | 52,4% |
| O Instante | 0,145 | 69,7% | 78,2% | 93,7% | 69,0% | 63,4% |
| Coração de Umbra | 0,123 | 48,5% | 67,1% | 76,8% | 56,5% | 57,0% |
| Dentro do feixe | 0,211 | 26,7% | 26,8% | 38,7% | 28,6% | 28,6% |

O Coração de Umbra teve a menor leitura do gabarito da UM00. O Jardim de Faróis tem a maior luma jogável da UM00 e foi o pior recorte para a Sombra na UM02. Ambos foram usados. Dentro do feixe, o fundo local tem Y′ de cerca de 0,211. O teste mantém a paleta escura aprovada. Quadros abaixo de ⅔ aparecem na tabela, incluindo a dissolução na luz. A comparação e a prévia mostram as poses em cena. A integração na fase e a checagem do atraso de 1 s com os controles ficam para o código.

### Fechamento dos loops

A diferença de alfa compara as máscaras após redução a 116 × 116 px, dividida pela maior área das duas máscaras. A emenda é comparável às transições internas em ambos os ciclos.

| Ciclo | Último → primeiro | Maior diferença interna |
|---|---:|---:|
| Repouso | 7,5% | 7,7% |
| Mover | 22,3% | 28,8% |

## Referências

- DA-01, DA-02, DA-03 e DA-04 em `colaboracao/entregas/00_padrao_visual/`.
- Ficha de Personagem Daymon Sagan, UM00, UM01, UM02 e poses de movimento da UM10.
- `colaboracao/pedidos/UM_lote2_producao.md`, `docs/fases/umbra_final/roteiro_fase4_e_final.md` e `scripts/um_sombra.gd`.

## SHA-256

- `UM30_sombra.png` · `976e1c148c15bff0e20b7082364bda131ee0979e35d9eb23c7157144da27a864`
- `UM30_comparacao.png` · `b47d04d97ab2f8dff5ec6c69016bcabdd103f55135894ae967cb3503f00c333c`
