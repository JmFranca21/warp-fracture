# EC102 — Eco-Autômato na luta final

**Estado** · Entregue em 03/12/2026. João Marcelo avançou para a EC103, confirmando a aprovação pelo fluxo combinado.

**Base consultada** · `dev/fase-final` em `d78e451`, DA-01 a DA-04, [prancha 2 da UM03](../UM03/ENTREGA.md), [UM05](../UM05/ENTREGA.md), DF90, DF92, DF95, DF97, `DF97_ancoras.json` e `scripts/df_art.gd`. O corpo vem das poses de autoria do Autômato do Daymon. O braço reaproveita a articulação e os quatro quadros da DF97, recoloridos na paleta D13. O desenho da placa usa a peça destacada da UM03 como referência.

## Arquivos e quadros

As três folhas usam PNG RGBA, células de **384 × 512 px** e leitura da esquerda para a direita. O Eco olha à direita. Fundo transparente, sem texto, marcadores ou sombra no chão.

| Arquivo | Dimensões | Conteúdo |
|---|---:|---|
| `EC102_automato.png` | 2.304 × 2.048 px | Quatro fileiras de 6 células, com 20 poses do corpo e 4 células vazias. Montar braço e placa conforme o estado. |
| `EC102_braco.png` | 1.536 × 512 px | 4 quadros do braço-ímã em peça móvel. Neutro, dois recuos e pontas carregadas. |
| `EC102_placa.png` | 1.920 × 512 px | 1 placa montada e 4 vistas do giro no ar. O movimento em direção ao ímã vem da montagem. |
| `EC102_ancoras.json` | — | Pivôs e posições de ombro, núcleo e encaixe por quadro. Inclui ângulo de montagem, índice do braço e visibilidade da placa. |
| `EC102_comparacao.png` e `EC102_quadros.png` | 1.920 × 1.080 e 1.920 × 1.130 px | Prova no Godot, comparação com UM03, DF90–DF97 e faixas UM05. As cruzes ficam aqui e os dados no JSON. |
| `EC102_previa.gif` | 866 × 490 px | Capturas a 1× e detalhe ampliado do ímã, da placa e do núcleo. |

| Fileira | Estado | Quadros | Sequência |
|---:|---|---:|---|
| 1 | Repouso | 6 | Os pistões e a cabeça oscilam com a placa montada. Repete. |
| 2 | Chamar martelos | 6 | Prepara, baixa o corpo, levanta o ímã, carrega no alto, sustenta e baixa. O martelo da arena continua como peça do jogo. |
| 3 | Placa arrancada | 4 | Abre a guarda, recua e retoma o apoio. O núcleo fica visível e a placa toca a fileira avulsa nos quadros 2–5. |
| 4 | Núcleo exposto | 4 | Placa ausente, braço atrás do corpo e núcleo em pulso. Repete. |

## Apoios e encaixes

Origem no canto superior esquerdo de cada célula. Corpo e braço usam os pivôs medidos na DF97. A placa mantém o centro durante as quatro vistas em giro.

| Peça | Pivô local | Montagem |
|---|---:|---|
| Corpo | (192, 472) | Origem nos pés em todos os 20 quadros. |
| Braço | (60, 256) | Encaixar no ombro da pose. Os repousos usam x = 178 e y = 277–279. Rotacionar a partir do encaixe. |
| Placa avulsa | (192, 256) | Montar no encaixe da pose até o evento de remoção. Depois, deslocar esse pivô rumo ao ímã durante o giro. |

Os pontos do núcleo na UM03 são (667, 313) no perfil e (529, 875) na vista exposta. O centro da placa isolada na prancha é (675, 858). A posição anatômica correspondente nasce na faixa do peito da DF90 e acompanha a pose. A peça montada tem **91 × 95 px com alfa > 0** na célula de placa. No repouso 1, o encaixe da placa no corpo fica em **(255, 295)**.

| Estado | Núcleo por quadro, em pixels locais à célula do corpo |
|---|---|
| Repouso | (252, 290) · (253, 289) · (253, 288) · (253, 289) · (253, 289) · (253, 290) |
| Chamar martelos | (253, 288) · (239, 330) · (253, 287) · (249, 285) · (253, 290) · (252, 290) |
| Placa arrancada | (250, 289) · (203, 254) · (250, 289) · (253, 289) |
| Núcleo exposto | (252, 290) · (253, 289) · (253, 288) · (253, 289) |

Posicionar cada componente com o deslocamento entre sua marca e o apoio do corpo, multiplicado por **0,214**. Espelhar o componente x de cada deslocamento e o sinal da rotação do braço para trocar de lado. A DF90/DF97 é carregada a meia resolução no jogo e escalada por 0,428, equivalente aos 0,214 da nova folha de autoria. O JSON mede ângulos positivos para cima no perfil direito. Na placa arrancada e no núcleo exposto, o braço fica atrás do corpo para liberar a leitura do peito.

**Diferença de cota.** A UM03 mede 270 × 400 px na pose de ficha. A máscara de repouso do corpo da EC102 reproduz a primeira célula da DF90, com **200 × 397 px**. Com o braço de comprimento original no ângulo de repouso, a caixa montada mede **310 × 397 px**, igual à montagem DF90/DF97 no mesmo ângulo. São **66,3 × 85,0 px** no jogo a 1×. A prova preserva a escala do Autômato do jogador e o apoio das folhas de produção. A referência do Daymon humano de 400 px se projeta a cerca de 91 px pela régua geral.

## Paleta

| Material ou função | Hex de referência |
|---|---|
| Carcaça, sombra e placas | `#1E1430` · `#2E1F4A` · `#4A3270` |
| Recorte frio | `#715C92` |
| Cavidade do peito e articulações | `#253045` |
| Fissura, pontas do ímã e anel do núcleo | `#C04BFF` |
| Olho e núcleo claro | `#F2E9FF` · `#FBE5FF` |

Da cor de Ferrumgrado, o âmbar fica nos sinais do cenário e da dobra. A cópia usa exclusivamente o magenta de D13 como acento funcional.

## DA-02 · meta e resultado

| Régua | Meta | Resultado |
|---|---|---|
| R1 · escala | Mesmo fator e apoio do Autômato. | Rig DF90–DF97 a 0,214×. Visível em repouso montado com A/D 0,993, L/D 0,775, L/A 0,781. A diferença para a pose da UM03 consta acima. |
| R2 · forma | Daymon e Eco reconhecíveis e distinguíveis. | A primeira pose de corpo tem a mesma máscara alfa ≥ 50% da DF90. A fenda no peito, a única pupila clara e as pontas magenta separam a cópia. |
| R3 · contorno | Traço frio, até 50% do perímetro. | Sem novo traço externo escuro na figura. Conservados os traços estruturais pintados do DF90 e DF97. A cobertura desses traços preexistentes não foi aferida separadamente. |
| R4 · tons | 2–3 planos por material dominante e até 12 cores efetivas. | Três bases para a carcaça e o recorte frio, com oito amostras de referência no conjunto. Foram mantidas misturas intermediárias de pintura e suavização do Autômato original. |
| R5 · saturação | S média 0,20–0,55. Até 10% com S > 0,80. | Figura montada com alfa ≥ 95% teve média de 0,483 a 0,497 e 0,0% acima de 0,80. A placa em voo foi excluída da máscara da figura. |
| R6 · contraste | Y′ jogável ≤ 0,20 e ΔY′ ≥ 0,10 em ⅔ do contorno. | Corredor fraturado da UM05 com Y′ jogável 0,164. Eco passou em 70,7–87,9% do perímetro medido no corredor e 70,7–88,0% na Câmara da UM05. Na filmagem de Ferrumgrado, o recorte provisório teve Y′ médio 0,108 sem o Eco. |
| R7 · foco | Área 4–10%, ΔY′ ≥ 0,20 e miolo com eixo menor ≥ 2 px. | Núcleo exposto em magenta D13. Mancha de 9 × 9 a 10 × 11 px, miolo claro de 5 × 6 a 6 × 6 px e ΔY′ médio de 0,332–0,337. Área focal de 1,8–2,7%, abaixo da referência geral para manter o núcleo compacto da UM03. |
| R8 · paleta | Roxo-grafite no corpo, magenta no Eco. | Ciano do Autômato do jogador preservado só na comparação. A chapa, o braço e o núcleo seguem a D13. |
| R9 · espessura | Mediana ≤ 4 px, P90 ≤ 6 px. | Sem traço escuro novo no corpo. Traços estruturais preexistentes não foram mensurados. |
| R10 · construção | Planos amplos, recorte frio e ação reconhecível. | Chanfros e juntas do Autômato preservados. O ímã sobe no chamado e libera o peito no estado exposto. |
| R11 · montagem | Mesmo apoio, sem cortes e ciclos contínuos. | 20 poses, 5 quadros de placa, 4 de braço e 4 células vazias verificados. Menores margens de alfa de 21 px no corpo, 15 px no braço e 142 px na placa. |

R6 compara a luma sRGB do interior da máscara com a vizinhança externa em janelas de 9 px, após projeção a 0,214×. R7 mede a mancha magenta ou branca perto da âncora do peito. Nos ciclos, a diferença RGB média entre último e primeiro quadro da figura em jogo foi de 0,015 no repouso e 0,027 no núcleo exposto. Os retornos foram conferidos no GIF.

## Prova em jogo e pendências

Prova em Godot 4.7.2 em viewport de 1.280 × 720 px a 1×. Renderizou os 20 quadros com corpo, braço e placa independentes e conferiu o espelhamento. A captura passou pelo Ato I e pela dobra de Ferrumgrado, invocou um martelo com a lógica da arena e acionou a abertura do núcleo com o Autômato do jogador. A seleção dos quadros e a trajetória da placa foram controladas pelo ensaio. A ligação automática ao evento do ímã, os tempos da animação, e a trajetória definitiva ficam pendentes.

## SHA-256

- `EC102_ancoras.json` · `4699dd5ee9c795b068fbea76689684c8353f17dad30968ea6b64948ac3a25bc1`
- `EC102_automato.png` · `dacc4bc42ec4234d03ed3b9ad23b968a49881b0362f115fcbec1b59936fd3e46`
- `EC102_braco.png` · `fed0c6a8a6b5c9d999831c7e8c55e7575883becfe930f0559dcba2e5de416552`
- `EC102_comparacao.png` · `a58ac9b26ed4f1024089691d5338d4f39cae3b23dfeb2d504c6d8ff2e51b1406`
- `EC102_placa.png` · `7d83676ab2558d99e6e830f9b967858c35524cde5136224ea8321e2c67425712`
- `EC102_previa.gif` · `c0086b643e72f2c63a46124209c155bee6ed86ba350fae323fab35fa5fb2c1f2`
- `EC102_quadros.png` · `04fe452df70608c9dc52fe3bc62bea9189743dbab96a48dce510c98def092df5`
