# UM54 — Fundo do Coração de Umbra

**Estado** · Aprovada por João Marcelo em 02/12/2026.

**Base** · DA-01 a DA-04 e UM00 aprovada em 01/12/2026. A prova usa a geometria da `dev/fase-final` (`4c3cfd7`). As revisões posteriores até `e7528d8` preservam a geometria do Coração.

## Arquivos

| Arquivo | Quadros | Dimensões | Aplicação |
|---|---|---|---|
| `UM54_coracao.png` | 1, estático | 3.200 × 1.440 px, RGB opaco | Plano de fundo do ponto zero e material para o corredor da perseguição. |
| `UM54_cena.png` | 1, prancha | 1.920 × 1.080 px, RGB | Capturas do ponto zero, Laboratório Hélix e Verdâmia na mesma escala. Inclui a perseguição no teto e a textura inteira com o pivô. |

Cinco filamentos finos de fratura convergem até o limite da esfera. Dentro dela, o matiz quase desaparece. As massas de rocha ficam nas laterais. A textura reserva o centro para o fragmento, que o Godot desenha sobre a cena.

## Escala e âncoras

As coordenadas no PNG partem do canto superior esquerdo. A cruz do centro aparece na prancha de revisão.

| Medida | Arquivo | Projeção a 0,5× |
|---|---:|---:|
| Fundo inteiro | 3.200 × 1.440 px | 1.600 × 720 px |
| Centro da esfera | (1.599, 677) | (799,5 / 338,5) px locais |
| Raio médio do contorno | 300 px | 150 px |
| Ponto zero na fase | — | (14.760, −165) no mundo |
| Canto superior esquerdo do pano no ponto zero | — | (13.960,5 / −503,5) no mundo |

A UM00 mostra a esfera e a direção visual. O `ENTREGA.md` aprovado da UM00 não cota seu centro no arquivo da UM54. A âncora do PNG foi medida no novo raster. O raio reproduz os 150 px do gabarito de `scripts/umbra.gd`.

A prévia cobre x = 14.300–17.400. O pano à escala pedida ocupa 1.600 px de jogo. Para o corredor, a prova usa a faixa direita do próprio fundo, com caixa-fonte (2.290, 0)–(3.200, 1.440), a 0,5×, alternada no espelho horizontal. O escurecimento lateral da faixa assenta as junções sobre o fundo local. A esfera fica fixa no ponto zero. A camada de poeira foi recortada na prova para preservar o interior da esfera.

## Paleta por material

| Grupo | Bases do projeto | Aplicação |
|---|---|---|
| Vazio e névoa | `#07060F`, `#120E24`, `#2A1B4D` | Violeta fechado e névoa ampla em baixo contraste. O enchimento do entorno e as bordas do pano usam `#161323`. |
| Rocha-vazio | `#1A1730`, `#2C2650`, `#4A3F7A` | Planos de pedra nas bordas, atenuados pela profundidade. |
| Esfera | Família fria próxima a `#1D2A3C` | Interior quase neutro. Limite cinza-frio, com brilho muito discreto. |
| Fraturas | `#9D6BFF` como base funcional | Filamentos desaturados e de baixo contraste. A integração do fragmento usa o código da fase. |
| Borda de apoio | `#B98CFF` | Aparece no terreno jogável da prancha. O fundo usa facetas fechadas. |

Os valores da ficha são referências da paleta. O acabamento inclui misturas de profundidade e suavização de arestas. O violeta claro de apoio e as lâmpadas que causam dano pertencem à camada jogável.

## DA-02 e DA-03

| Régua | Meta | Resultado |
|---|---|---|
| R1 / C4 · Escala | 0,5× uniforme no fundo. Daymon a cerca de 91 px em jogo. | Projeção com a mesma escala nos dois eixos. Espectro medido a 77 px, equivalente a 0,85 D. |
| R2 · Forma | Personagem separado do fundo. | Manto legível em piso e teto. |
| R3 / R9 · Contorno | Traço frio e fino quando aplicado. | A pedra não tem traço externo dedicado. O limite da esfera é uma transição atmosférica. |
| R4 · Tons | Dois ou três planos dominantes nos materiais sólidos. | Facetas amplas em sombra e meio-tom com recorte discreto. Névoa em gradiente amplo. Limite de cores do corpo inaplicável a cenário. |
| R5 · Saturação | Média 0,20–0,55 e até 10% acima de 0,80. | S médio 0,503 no PNG. Área acima de 0,80 de 0,0%. Interior da esfera 0,116 e entorno imediato 0,541. |
| R6 / C2 · Valores | Y′ jogável ≤ 0,20, contraste ≥ 0,10 e pelo menos ⅔ do contorno legível. Tela 0,08–0,18 e terço alto ≤ 0,15. | Quatro capturas passam. Fundo isolado Y′ 0,085. Perímetro entre 98,9% e 99,4%. |
| R7 · Foco | Sinal de ataque de inimigo. | Inaplicável ao fundo. |
| R8 / C7 · Cor | Família escura e cores de função separadas. | Violeta escuro no entorno, esfera dessaturada e fundo livre de dourado funcional. |
| R10 · Construção | Formas grandes e detalhe em função da cena. | Massas verticais laterais e cinco linhas de fratura. |
| R11 / C1 · Montagem | Conferir pivô, escala e distinção entre fundo e terreno. | Pivô conferido no Godot. Prova do corredor a partir do mesmo PNG, com alternância horizontal. |
| C3 · Estrutura | Densidade de bordas 0,04–0,11. Até 60% de área lisa. | O recorte de chegada ficou abaixo da meta de bordas e ligeiramente acima do teto de área lisa. É a vista mais vazia do Coração. |
| C6 · Luz | Poucos focos que preservam a silhueta. | A esfera e os filamentos têm brilho contido. O fragmento e as lâmpadas da cena são montados pelo jogo. |

### Capturas no Godot

Godot 4.7.2, janela de 1.280 × 720 px, zoom 1,1, sem HUD. Máscara isolada do sprite UM10. A luma jogável cobre y = 130–689 sem personagem. A densidade de bordas e a separação seguem `tools/scene_metrics.py`. O protótipo ainda usa o terreno e os efeitos da fase de referência. Os quadros da perseguição mostram o Espectro invertido e o Eco à frente em posições de teste.

| Posição do Espectro | Y′ tela | Y′ topo | Y′ jogável | Contorno legível | ΔY′ médio | Bordas | Bordas sem primeiro plano | Área lisa |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 14.570 / −121 | 0,083 | 0,074 | 0,083 | 99,4% | 0,344 | 0,0374 | 0,0374 | 60,8% |
| 14.900 / −121 | 0,086 | 0,091 | 0,086 | 99,4% | 0,336 | 0,0440 | 0,0440 | 54,6% |
| 15.590 / −419 | 0,087 | 0,108 | 0,088 | 98,9% | 0,318 | 0,0411 | 0,0411 | 59,4% |
| 16.380 / −419 | 0,087 | 0,110 | 0,088 | 99,4% | 0,306 | 0,0422 | 0,0422 | 59,9% |

## Aprovação e pendências

Aprovação explícita de João Marcelo recebida em 02/12/2026. A repetição do corredor e a supressão de poeira na esfera são montagens da prova local. O acabamento e a continuidade em movimento com os demais assets ficam para a integração. O primeiro plano definitivo da zona também fica para a integração. As duas variantes de densidade coincidem onde o protótipo não tem primeiro plano independente.

Entrega registrada em `colaboracao/STATUS.md`.

## SHA-256

| Arquivo | SHA-256 |
|---|---|
| `UM54_coracao.png` | `88ad8c099c668a4319d81d63ec6c27c4d9f70301fbb8cb87ee34f59309d1b0b1` |
| `UM54_cena.png` | `38b1334fd7532805aa009b3def5faebbf6438cdea18d73badcfc06511888aa5a` |
