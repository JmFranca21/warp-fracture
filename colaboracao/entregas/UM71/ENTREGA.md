# UM71 — Interação e coletáveis de Umbra

**Estado** · Entregue. João Marcelo aprovou explicitamente a publicação em 03/12/2026.

**Base do ensaio** · `dev/fase-final` em `cb99faa`, DA-01 a DA-04, paleta UM00 e ficha UM04 aprovada. Daymon e Espectro da UM10 para leitura em escala. Porte dos coletáveis conferido com os desenhos e dimensões de referência do controlador de coletáveis usado em Verdâmia.

## Folhas e ordem de leitura

| Arquivo | Dimensões | Quadros, numerados a partir de 1 |
|---|---:|---|
| `UM71_lanterna.png` | 6.656 × 512 | 1 apagada · 2–7 acender · 8–13 acesa, ciclo de respiração do halo |
| `UM71_espelho.png` | 6.656 × 512 | 1 parado · 2–7 gravar, contagem de cinco a zero marcas · 8–13 reproduzir, ciclo das setas |
| `UM71_relogio.png` | 3.584 × 512 | 1 parado · 2–7 em uso, giro em passos de 60° |
| `UM71_ponteiro.png` | 3.072 × 512 | 1–6 pulso do recorte metálico, ciclo |
| `UM71_coletaveis.png` | 3.072 × 1.536 | Linha 1 Núcleo 1–6 · linha 2 Registro 1–4, duas reservas transparentes · linha 3 Célula 1–6 |
| `UM71_comparacao.png` | 1.920 × 1.500 | Escala no Coração e no Jardim da UM00, poses, Daymon e ficha UM04 |
| `UM71_cena.png` | 1.920 × 1.220 | Provas no Godot e catálogo dos três coletáveis aplicado sobre recorte na escala do jogo |

As cinco folhas de produção usam PNG RGBA com células de **512 × 512**. São 55 células ocupadas. As duas pranchas usam RGB. Cada quadro começa em (512 × coluna, 512 × linha), com índices a partir de zero.

## Cotas e pivôs

A projeção é uniforme em 0,2275×. D = 400 px, equivalente a 91 px de Daymon em jogo. A âncora é a base dos três dispositivos e o centro dos quatro itens. O pedido dá a cota do espelho pela largura e as demais principais pela altura. As marcas da UM04 pertencem à prancha; as da folha estão medidas abaixo.

| Peça | Marcas de referência na UM04 | Pivô na célula | Corpo em autoria · jogo |
|---|---|---:|---:|
| Lanterna Negra | (122, 662) · (324, 662) | (256, 472) | 202 × 360 px · 46,0 × 81,9 px |
| Espelho de Fase | (546, 662) · (762, 662) | (256, 472) | 480 × 184 px · 109,2 × 41,9 px |
| Relógio do Instante | (164, 805) | (256, 472) | 383 × 400 px · 87,1 × 91,0 px |
| Ponteiro | (446, 778) | (256, 256) | 122 × 120 px · 27,8 × 27,3 px |
| Núcleo de Integridade | (986, 778) | (256, 256) | 130 × 132 px · 29,6 × 30,0 px |
| Registro | (1192, 778) | (256, 256) | 139 × 101 px · 31,6 × 23,0 px |
| Célula de Fase | (1396, 774) | (256, 256) | 48 × 88 px · 10,9 × 20,0 px |

O mostrador do relógio tem eixo em (256, 244). A caixa com alfa ≥ 128 permanece fixa, com variação lateral de até 1 px no limite da Lanterna quando o halo se mistura ao antialias. Os coletáveis conservam seus centros enquanto o recorte e o indicador variam. O movimento flutuante continua a cargo do motor.

## Estados no motor

- **Lanterna Negra** · Apagada até ser ativada como checkpoint. As seis células de acender formam uma sequência única. A respiração ativa repete seis células a 9 quadros/s no ensaio. O halo escuro do PNG é local e não emite luz de dano. A cura e a Exposição pertencem ao código.
- **Espelho de Fase** · Durante a gravação, escolha a célula pelo número de segundos restantes arredondado para cima. As cinco marcas se apagam uma por segundo. A célula com zero marcas fecha a contagem. Ao completar 5 s, a reprodução usa as seis células com setas lilases a 8 quadros/s. Uma nova gravação recoloca cinco marcas. O contador não deve voltar a cinco durante a mesma gravação.
- **Relógio do Instante** · Parado segue o quadro 1. Em uso, indexe os seis quadros por fase do tempo da sala. O sentido do ponteiro acompanha avanço e retorno.
- **Ponteiro, Núcleo, Registro e Célula** · Aplique os quadros em ordem cíclica, com a mesma origem. O Ponteiro foi ensaiado a 9 quadros/s. Os demais, a 8 quadros/s. As taxas de apresentação podem ser ajustadas no motor.

## Paleta e régua visual

| Material ou função | Bases |
|---|---|
| Aço frio | `#253045`, `#3A4A5E`, `#5B6B80`. Acento de face exposta em `#7688A2`. |
| Sombra e halo da Lanterna Negra | `#170F26`, com um recorte suave do vidro violeta |
| Vidro e mostrador | `#695186`, com tons derivados em planos de sombra e face |
| Indicação de estado | `#C2B0EF`. Acento claro `#DBCDF5` no ponteiro em uso. |
| Marca dos itens | Lilás nas três formas aprovadas. Cruz do Núcleo, linhas do Registro e vidro da Célula. |

| Régua | Meta | Resultado |
|---|---|---|
| R1 | 0,9 D de altura, 1,2 D de largura e 1,0 D de altura nos dispositivos. Ponteiro de 0,3 D. | Lanterna 360 px, Espelho 480 px, Relógio 400 px e Ponteiro 120 px nos eixos prescritos. |
| R3 / R9 | Contorno frio quando aplicado. | Sem traço externo dedicado. A borda é formada pelas faces do aço. Espessura de traço inaplicável. |
| R4 | 2–3 planos principais por material e detalhe funcional. | Três bases estruturais de aço, vidro e acentos lilases. Transições de pintura e antialias à parte. |
| R5 | S médio de 0,20 a 0,55 e S > 0,80 em até 10% da área sólida. | 0,289–0,363 de S médio. 0,0% de pico acima de 0,80. Pixels com alfa ≥ 128. |
| R6 | Fundo jogável ≤ 0,20. ΔY′ ≥ 0,10 em ⅔ do contorno do avatar. | Coração Y′ 0,113 e Espectro 92,9%. Jardim Y′ 0,148 e Espectro 83,2%. |
| R7 | Sinal vermelho de ameaça dos inimigos. | Inaplicável. Os objetos usam as indicações lilases da ficha. |
| R8 / R10 | Cor de função e planos grandes. | Chapas frias, vidro violeta e símbolos no painel do Espelho. O halo escuro é do checkpoint. |
| R11 | Pivôs estáveis, ciclos e montagem. | 55 quadros verificados. Bases e centros preservados de quadro a quadro. |

Os dispositivos são inertes. As caixas e os sinais se leem em montagem. No teste estrito de borda dos objetos, algumas bordas escuras ficaram abaixo de ⅔ no fundo mais próximo de seu valor. A tabela usa o menor resultado entre quadros. Y′ sRGB foi amostrada na diferença entre pixel composto e pixel de fundo, sobre a borda da máscara a 0,2275×.

| Peça | Coração · contorno | Jardim · contorno |
|---|---:|---:|
| Lanterna Negra | 35,6% | 47,1% |
| Espelho de Fase | 66,7% | 29,9% |
| Relógio do Instante | 62,1% | 39,9% |
| Ponteiro | 80,3% | 67,1% |
| Núcleo de Integridade | 57,1% | 73,8% |
| Registro | 52,2% | 60,9% |
| Célula de Fase | 88,5% | 82,7% |

A transição do último para o primeiro quadro teve diferença média de RGB pré-multiplicado de 0,0013 na Lanterna, 0,0006 na reprodução do Espelho, 0,0031 no Relógio e de 0,0035 a 0,0244 nos quatro itens. Os valores, na escala normalizada 0–1, não excederam a maior transição interna dos respectivos ciclos. A contagem do Espelho é indexada pelo tempo restante.

## Ensaio e pendências

O ensaio em cópia local do Godot acionou a Lanterna para gravar o checkpoint e zerar a Exposição, gravou 5 s no Espelho e confirmou a criação da reprodução, abriu e fechou o terminal do Relógio e recolheu o Ponteiro. Os três coletáveis receberam o atlas no ensaio e aparecem juntos em uma montagem de escala na prancha. A colisão e a concessão de recompensas desses três itens não foram retestadas individualmente. A montagem permanente das folhas fica para a integração na fase.

## SHA-256

| Arquivo | SHA-256 |
|---|---|
| `UM71_cena.png` | `b7402cf4f1c9bb0b4b6a3c6da86d0762f1c2953e1c02824487297a31d2ffcc2d` |
| `UM71_coletaveis.png` | `74c0a47e920ec6f51bb0fccd576528b5152b804c450ed8518a0578a2fec877b8` |
| `UM71_comparacao.png` | `24d647ffb0881aaec4ae1ca7590455b0d8d77598b91ea8954b1d9e7ee1875167` |
| `UM71_espelho.png` | `8bb86c31c1026c014cda78e411557a719ae65e33f0f635fc780de2069915deab` |
| `UM71_lanterna.png` | `6716ebda0ac7161349f8d0edc79347e70e5e430bd37c4536992fdd81b249a5a5` |
| `UM71_ponteiro.png` | `0c7d8dbe5d6db78c5749874fd9d92dc2cf4e674fe8cd57611b2b2097098d966c` |
| `UM71_relogio.png` | `f7997bdea02496b5f0daa987743baff62d19b1828bdaad0e8e6fb56321a00f40` |
