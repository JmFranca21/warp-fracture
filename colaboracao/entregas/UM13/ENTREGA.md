# UM13 — Transformação Daymon ↔ Espectro

**Estado** · Entregue. João Marcelo aprovou explicitamente a publicação em 03/12/2026.
**Projeto** · Warp Fracture · Umbra, cena C2 · 1º de dezembro de 2026.  
**Base** · `dev/fase-final` (`4c3cfd7`), ficha oficial de Daymon e UM01 aprovada. O quadro final é o primeiro quadro de repouso da UM10, na versão usada no ensaio.

## Folha de produção

`UM13_transformar.png` · **5.120 × 512 px, PNG RGBA**, com 10 células consecutivas de **512 × 512 px**. Vista lateral direita. C2 lê da esquerda para a direita. A saída lê a folha em ordem inversa e conserva a orientação lateral. Ambas tocam uma vez.

| Quadro | Origem X na folha | Tempo de referência | Pose | Caixa sólida (x₀, y₀) – (x₁, y₁) |
|---|---:|---:|---|---|
| 1 | 0 | 160 ms | Perfil da ficha oficial em queda | (207, 66) – (304, 464) |
| 2 | 512 | 150 ms | Joelhos flexionam e o jaleco abre | (164, 83) – (305, 465) |
| 3 | 1024 | 130 ms | Faixas do Traje Âncora ganham luz | (207, 81) – (304, 479) |
| 4 | 1536 | 130 ms | Botas se desfazem em filetes | (214, 86) – (306, 472) |
| 5 | 2048 | 120 ms | Duas voltas de fumaça chegam aos joelhos | (189, 94) – (307, 478) |
| 6 | 2560 | 130 ms | Índigo sobe à cintura e ao jaleco | (159, 104) – (306, 477) |
| 7 | 3072 | 130 ms | A fumaça vira pontas de tecido e alcança o capuz | (129, 119) – (311, 486) |
| 8 | 3584 | 130 ms | O capuz envolve o rosto, com uma fresta humana | (168, 134) – (312, 480) |
| 9 | 4096 | 130 ms | Perfil do Espectro, com a pálpebra fechada | (185, 133) – (321, 472) |
| 10 | 4608 | 190 ms | Perfil da UM10, com o olho ciano aberto | (185, 133) – (321, 472) |

As caixas usam alfa ≥ 128 e limites finais exclusivos. A duração sugerida soma **1,40 s**, igual ao temporizador da prévia da C2. Os tempos individuais são sugestões de ritmo. A prévia GIF dá uma pausa nos extremos para a revisão. A troca da forma e a liberação dos controles continuam responsabilidade do roteiro da cena.

## Escala e âncoras

- **Apoio local** · (256, 480) em todas as células. Na folha, (512 × i + 256, 480), com índice i iniciando em zero.
- **Daymon humano** · arte oficial dimensionada a 400 px em autoria. A máscara sólida do primeiro quadro mede 97 × 398 px por causa do antialias nas pontas. O corpo fica levemente acima da âncora nos quadros de queda e atinge a linha y = 480 junto ao lampejo do traje. Isso corresponde a cerca de 91 px de altura no jogo.
- **Espectro** · a ficha UM01 mede 130 × 340 px na pose lateral de referência. O quadro 10 copia os pixels da célula UM10 idle 1 da revisão local. A máscara sólida dessa pose animada mede 136 × 339 px, assenta em y = 472 e conserva os 8 px até o apoio, com aproximadamente 77 px de altura no jogo. Os 6 px a mais de largura vêm da ondulação do manto já presente nessa célula.
- **Capuz** · o centro de referência da UM01 (392, 185) é representado por (263, 183) na célula e o olho visível do quadro 10 fica em (297, 196), com arredondamento. O fecho do capuz preserva o perfil voltado à direita.
- **Montagem** · escala uniforme `Vector2.ONE * 0.2275`. Com o sprite sem centralização e o nó na linha de apoio, use `offset = Vector2(-256, -480)`, filtro linear e regiões de 512 × 512 px sem aparar. Se espelhar a orientação, espelhe em torno do pivô. No fim de C2, passe a tocar o idle a partir do quadro que serviu de referência.

## Paleta

| Material ou função | Cores de referência |
|---|---|
| Daymon humano | Pele, cabelo, tecido prateado e uniforme preservados da ficha oficial. |
| Fumaça subindo | `#232C52` · `#3A4A7E`, com opacidade nas extremidades. |
| Manto final | `#1C2944` · `#4C658B` · `#A8B8F0`. |
| Forro do capuz | `#101923`. |
| Traje Âncora e olho do Espectro | `#39E6FF`. Brilho localizado no quadro 3 e abertura do olho no quadro 10. |

Os quadros intermediários misturam os planos indigo com o tecido em transição. O recorte frio de entrada aparece sobre cabelo e traje na transição, com o rosto oficial mantido nos primeiros quadros.

## DA-02 e DA-03

| Régua | Meta | Resultado |
|---|---|---|
| R1 · Proporções | Daymon 1,00 D, Espectro 0,85 D. Fator uniforme. | As máscaras sólidas dos extremos medem 398 e 339 px. Relações A/D, L/D e L/A de 0,995 / 0,242 / 0,244 para Daymon e 0,848 / 0,340 / 0,401 para a pose de repouso animada. |
| R3/R9 · Contorno | Até 50% de traço escuro externo quando aplicado. Espessura mediana ≤ 4 px e P90 ≤ 6 px. | Nenhum traço escuro externo dedicado foi adicionado. Bordas escuras do humano são os planos da arte oficial. O forro do Espectro usa `#101923`. O recorte de chegada é claro. |
| R4 · Tons | Dois ou três planos por material, até 12 cores efetivas. | O manto final usa os três planos de tecido da UM01 e cinco cores-base no corpo. Os intermediários têm planos de roupa e vapor antialiasado. A contagem efetiva por material foi tomada da UM01 para a forma final e não foi aferida nos cruzamentos de fumaça. |
| R5 · Saturação | S médio 0,20 a 0,55. Até 10% da região sólida acima de S = 0,80. | S médio 0,309–0,470 em alfa ≥ 95%. Maior área acima de 0,80 foi 2,0%. |
| R6 · Separação do fundo | Y′ de fundo ≤ 0,20. Separação ≥ 0,10 em pelo menos ⅔ da borda. | Os quatro fundos comuns medem 0,106 a 0,159. O menor perímetro legível da sequência foi 59,9% nesses fundos. O Espectro do quadro 10 passou nas cinco montagens. |
| R7 · Foco | Régua de inimigos. | O Espectro é a forma jogável. O ciano marca o Traje Âncora e a abertura do olho. |
| R10/R11 · Montagem | Leitura na escala de jogo, apoio comum, bordas suaves e sequência reversível. | Dez retângulos de atlas validados no Godot 4.7.2 isolado, com início no quadro 1 e no quadro 10 nos respectivos sentidos. O verificador passou com margem exigida de 16 px. Menor margem observada contando todo o alfa de 22 px. |

A tabela traz os quatro recortes de cena da UM00 e o interior do feixe. Cada coluna registra o menor valor de separação na fase indicada. O percentual usa Y′ sRGB e janela de 9 px junto à borda do sprite reduzido a 0,2275×. Os estágios humanos ou híbridos abaixo de dois terços foram mantidos com a paleta da ficha, sem clareamento amplo do traje. O Coração de Umbra teve a pior separação do Espectro provisório na UM00, e o Jardim é a faixa comum mais clara.

| Fundo | Y′ | Queda/Traje 1–3 | Fumaça 4–7 | Capuz 8–9 | Olho aberto 10 |
|---|---:|---:|---:|---:|---:|
| Margem do Vazio | 0,106 | 62,7% | 77,4% | 93,8% | 99,4% |
| Jardim de Faróis | 0,159 | 59,9% | 60,2% | 88,2% | 93,8% |
| O Instante | 0,145 | 62,7% | 69,9% | 88,2% | 94,9% |
| Coração de Umbra | 0,123 | 62,2% | 71,9% | 86,5% | 92,1% |
| Dentro do feixe | 0,211 | 58,6% | 74,5% | 75,3% | 74,2% |

O interior do feixe apresenta luma local de 0,211. A verificação mediu os quadros sobre os fundos de referência e carregou o atlas em um projeto isolado. A reprodução na fase, junto ao portal e às falas de IRIS, depende da integração no projeto.

## Referências

- DA-01, DA-02, DA-03 e DA-04, em `colaboracao/entregas/00_padrao_visual/`.
- Ficha de Personagem Daymon Sagan, UM00 (recortes e luma), UM01 (transformação de entrada e perfil lateral) e UM10 (idle 1).
- Cena C2 de `docs/fases/umbra_final/roteiro_fase4_e_final.md`, pedido UM13 e temporizador em `scripts/espectro.gd`.

## SHA-256

- `UM13_transformar.png` · `253f1f55fd1424eb4cdccec8de68b589f451e8ce3f6e4b37bec070cb3444818d`
- `UM13_comparacao.png` · `e7287ee37aff52343d4c81b0e26ea8256b3f25cba720d1292d86df18ebc3a2b5`
