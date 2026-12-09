# EC107 — A Inversão

**Estado** · Aprovada por João Marcelo em 04/12/2026 ao encaminhar o pedido CC50, conforme o fluxo combinado.  
**Base** · `dev/fase-final`, referências revisadas até `67904fc`. Diretrizes DA-01, DA-02, DA-03 e DA-04.  
**Referências de arte** · [UM03 — ficha do Eco](../UM03/ENTREGA.md), [UM05 — Câmara Central](../UM05/ENTREGA.md), [EC100 — perfil e abraço](../EC100/ENTREGA.md), ficha oficial `arte_original/00_Referencias_oficiais/Ficha de Personagem Daymon Sagan.png`. Roteiro `docs/fases/umbra_final/roteiro_fase4_e_final.md`, seção 7.4, cena C8 e decisão D13.

## Folhas

| PNG | Dimensões | Quadros em ordem de leitura |
|---|---:|---|
| `EC107_agarrar.png` | 4.608 × 512 | 1–2, aproximação pelas costas. 3, estende a garra. 4–5, contato no ombro e fechamento. 6, sustenta o abraço. |
| `EC107_espelho.png` | 4.608 × 512 | 1–6, respiração discreta do Eco na metade escura. Loop. |
| `EC107_mao.png` | 4.608 × 1.024 | Fileira 1, Daymon. Fileira 2, Eco. Nas duas fileiras, 1–2, elevação da mão. 3–4, extensão. 5, aproximação. 6, contato. |
| `EC107_dissolver.png` | 7.680 × 512 | 1, contato. 2, início da fumaça. 3–7, fumaça entra no Traje Âncora e as faixas ficam violetas. 8–9, recuperação do ciano. 10, ciano restaurado e Eco absorvido. |
| `EC107_comparacao.png` | 1.920 × 1.400 | Montagem de revisão. Capturas do Godot, poses em D = 400 comparadas com EC100, recorte da UM05 a 1× e sequência de cores do traje. |

As 34 células de produção têm 768 × 512 px e são PNG RGBA com fundo transparente. A posição de cada célula no atlas é `(coluna × 768, fileira × 512)`, com índices começando em zero. Todas as células têm margem de alfa de pelo menos 9 px. Arte lateral voltada à direita no espelho e nas duas fileiras da mão. Nas composições de abraço e dissolução, os dois já estão posicionados. A ficha mede 399 px de altura na pose neutra do Eco, preservados na folha de mão. Os 398–400 px do espelho resultam da respiração. No abraço, a inclinação do Eco reduz a altura da caixa para 278–341 px, com fator de escala constante.

## Âncoras

| Marca | Coordenadas locais em pixels |
|---|---:|
| Pivô comum das quatro folhas | (384, 496) |
| Daymon em todas as poses visíveis | Apoio em (384, 496), limite inferior da máscara sólida em y = 496 |
| Eco no espelho e na mão | Origem em (384, 496), limite inferior da máscara sólida em y = 495, como na base EC100 |
| Último quadro da mão, Daymon | Contato em (518, 241), deslocamento (134, −255) relativo ao apoio |
| Último quadro da mão, Eco | Contato em (498, 241), deslocamento (114, −255) antes do reflexo |
| Primeiro quadro da dissolução | Apoio de Daymon em (384, 496), apoio do Eco refletido em (632, 496), toque em (518, 241) |

O JSON `EC107_ancoras.json` registra origens no atlas, caixas de alfa medidas, mãos e posição secundária do Eco por quadro. Para a mão, com eixo de divisão `X` e escala uniforme `s`, coloque Daymon em `X − 134 × s` e Eco espelhado em `X + 114 × s`, ambos na mesma altura. A ponta das duas mãos coincide em `X`. A máscara de contato medida tem 9 pixels sobrepostos em alfa ≥50% no quadro final à escala de produção. Passe para a dissolução mantendo a origem do Daymon. Na espera, use Daymon na primeira célula da mão e o Eco espelhado por X em `EC107_espelho.png`. O halo, a barra e a divisória da tela são elementos da montagem da cena.

Na dissolução, a sugestão de duração em milissegundos é `150, 95, 200, 200, 200, 200, 200, 170, 130, 390` (1.935 ms). As faixas ficam em violeta pleno nos quadros 3–7, somando 1.000 ms. A implementação provisória de `CcFinal` usa seu próprio temporizador para colorir a figura. Na integração, a sequência do atlas fornece a cor das faixas.

## Paleta por material

| Material | Amostras |
|---|---|
| Eco, corpo e roupa | `#1E1430` · `#2E1F4A` · `#4A3270` |
| Eco, recorte e contato | `#715C92` · `#B294CD` na ponta da mão no contato |
| Eco, olhos e rachadura | `#F2E9FF` · `#C04BFF` (D13) |
| Eco, fumaça | Roxo-grafite e recorte da mão acima, com opacidade variável |
| Daymon, jaleco e manga | Azul-cinza claro da ficha · amostras de manga `#A9ADBF` · `#CCD0DF` · `#E1E4EE` |
| Daymon, cabelo, traje, luva e bota | Azul-marinho da ficha · recorte frio `#596F8D` |
| Daymon, pele e olhos | Pêssego, sombra rosada e olho escuro da ficha oficial |
| Daymon, faixas | Ciano `#39E6FF` → violeta `#9D6BFF` → ciano `#39E6FF` |

## Aferição DA-02

| Critério | Meta | Resultado |
|---|---|---|
| R1 · Escala | 1 D para cada figura ereta, com escala uniforme | Daymon 400 px; Eco 399 px na mão e 398–400 px no espelho. No repouso do espelho, Eco 184–185 px de largura (0,460–0,463 D). Na primeira célula da mão, Daymon 97 × 400 px (L/D 0,243). Projeção 0,2275×, com aproximadamente 91 px de altura. |
| R2 · Formas | Daymon reconhecível | Mantidos franja, olho, jaleco e Traje Âncora da ficha oficial. O Eco usa a geometria da EC100, derivada da UM03. |
| R3 e R9 · Contorno | Amostras frias, até 50% do perímetro. Mediana ≤ 4 px, P90 ≤ 6 px | As poses novas usam bordas de material e luz fria. Traço externo escuro aplicado adicionalmente: 0%. A espessura e a cobertura herdadas da ficha e da EC100 não foram reclassificadas. |
| R4 · Tons | 2–3 por material dominante e ≤12 cores efetivas por figura | Roxo-grafite em três tons de corpo e três planos na manga do Daymon. Os valores intermediários da pintura original, da luz de contato e das transparências foram mantidos. Limite de 12 cores efetivas não aferido. |
| R5 · Saturação | HSV 0,20–0,55; S > 0,80 até 10% | Médias por quadro 0,283–0,443. Pico de 0,85% de área com S > 0,80 na faixa do Daymon, medido em alfa ≥ 242/255 na projeção de jogo. |
| R6 · Luma | Fundo ≤0,20 e ΔY′ ≥0,10 em pelo menos ⅔ do perímetro | Y′ médio 0,149 na amostra da Câmara e 0,166 na do corredor. Abraço ≥67,8%, espelho ≥90,5%, mão ≥72,2%. Dissolução ≥73,8%, com exceção do quadro 3 no corredor (63,9%) durante a perda de opacidade do Eco. O contorno individual do Daymon na dissolução chega a um mínimo de 73,8%. |
| R7 · Foco | Vermelho de perigo em ataques | O agarrão pertence à cena C8, sem dano nem janela de ataque. Mantidos olhos e fissura narrativa magenta da D13. |
| R8 · Paleta | Ciano do Traje Âncora e magenta do Eco | Os dois acentos ficam separados. A passagem do traje ao violeta ocorre na absorção prevista no roteiro. |
| R10 · Construção | Planos grandes e recorte coerente | Silhuetas e mangas pintadas, iluminação fria, fumaça restrita à trajetória para as faixas. |
| R11 · Montagem | Ver a arte em cena | 34 células renderizadas no Godot com troca temporária do desenho em `CcFinal`. O teste acionou o script do jogo, confirmou E para completar a barra, pausa ao soltar, toque e chegada à montagem. |

R6 usa Y′ sRGB, ΔY′ local absoluto em janela de 9 × 9 px e máscara alfa ≥50%, com a silhueta reduzida uniformemente a 0,2275× sobre dois recortes da prancha UM05. No loop do espelho, a diferença entre o último e o primeiro quadro em RGB pré-multiplicado é 2,63%, dentro do intervalo das passagens internas (0,89%–2,80%). O maior fator visível nas capturas cinematográficas (0,55×) foi aplicado igualmente aos dois; a prancha inclui a aferição de jogabilidade em 0,2275× à parte.

## Limites da validação

A prova do Godot foi local, com um adaptador de renderização e avanço de quadros para a captura. A integração permanente com a cena do jogo e a substituição do temporizador provisório ficam pendentes. O Godot registrou avisos de recursos ao encerrar a prova após capturar as imagens.

## SHA-256

- `EC107_agarrar.png` · `bd8d88fea8367eb8afd94310aac28245c84940ff4aba3c890b41f7d613c75c40`
- `EC107_ancoras.json` · `34c4f758d69c326c4907c705e4573ff79ff192c84e6b2ecca1eefd52eb618978`
- `EC107_comparacao.png` · `56facb9544bb2ae3a4d194e3a9c461957726a28cc073bd87440e6cc05477b8e9`
- `EC107_dissolver.png` · `0d5a836efbb6740471c97adc3e22d93b1cbf98a0381c10aed31adb6de9faf9e2`
- `EC107_espelho.png` · `67235f602ee9114a4c9eeec2eb86fecb187e96ede41193f87d5146c67bf49322`
- `EC107_mao.png` · `f1b9eaee2e219be10ee8dd3aaed0c4ee5a67070725dc1119174b2dce5b9cde26`
