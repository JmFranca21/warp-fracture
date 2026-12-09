# UM70 — Lâmpada de Fase e onda de choque

**Estado** · Entregue. João Marcelo aprovou a UM70 em 03/12/2026, antes de solicitar a UM71.

**Base** · `dev/fase-final` em `cb99faa`, DA-01 a DA-04, UM00 e ficha UM04. O roteiro e os controladores existentes distinguem o dano, a leitura do aviso e o efeito visual.

## Arquivos e ordem

| Arquivo | Dimensões | Uso |
|---|---:|---|
| `UM70_lampada.png` | 1.536 × 2.048 RGBA | 4 × 4 células de 384 × 512. Em ordem de leitura, 1–4 acesa em ciclo, 5–8 apagar, 9 apagada, 10–13 piscar, 14–16 acender. |
| `UM70_onda.png` | 1.536 × 2.880 RGBA | 3 × 2 células de 512 × 1.440. Seis quadros em ciclo. |
| `UM70_comparacao.png` | 1.920 × 1.250 RGB | Estados, referências da UM04 e montagem na escala da UM00. |
| `UM70_cena.png` | 1.920 × 840 RGB | Capturas da lâmpada e ensaio visual da frente no Godot. |

Para localizar uma célula, multiplique a coluna e a linha, a partir de zero, pela largura e pela altura do respectivo quadro.

## Cotas e medidas locais

| Elemento | Pivô local no PNG | Cota ou marca da ficha |
|---|---:|---|
| Lâmpada · fixação | (168, 328) | (109, 276) acesa, (273, 276) drenada, (437, 276) piscando |
| Lâmpada · centro da luz | (248, 225) | (125, 238) acesa, (289, 238) drenada, (450, 235) piscando |
| Onda · frente e meio da altura | (512, 720) | (1383, 258) na UM04 |

A Lâmpada tem altura de 160 px de autoria. Redução uniforme a 0,2275×, resultando em 36,4 px de jogo. Use a âncora da lente como origem do raio de 240 px calculado pelo motor. No ensaio o pé encaixou em um ponto do chão e a fonte foi movida localmente para corresponder à diferença entre as âncoras.

A onda usa 0,5× com envelope de 256 × 720 px em jogo. A pintura tem 1.431 px de altura e termina em x = 505, inclusive. A margem transparente preserva a suavização. O ponto visual de vanguarda está 3,5 px de jogo atrás da face de montagem em x = 512. O mesmo recuo vale em todos os quadros. Posicione o nó pela frente, y no meio da tela. O deslocamento e, ao retroceder, a fase do ciclo são comandados pelo tempo da sala.

## Paleta e aferição

| Régua | Meta | Resultado |
|---|---|---|
| R1 | 0,4 D na lâmpada e 720 px no envelope da onda. | 160 px na lâmpada, célula da onda de 1.440 px a 2× e margem suave. |
| R3 / R9 | Contorno frio quando aplicado. | Sem traço externo dedicado. Sombra do aço vem de suas faces. |
| R4 / R8 / R10 | Poucos planos e cores ligadas a função. | Metal `#253045`, `#3A4A5E` e `#5B6B80`. `#FFE9A8` e `#FFD27A` na lente e na frente perigosa. Variação de valor na borda da onda. Fragmentos frios. |
| R5 | S médio 0,20–0,55 nos sólidos e até 10% acima de 0,80. | Aço da lâmpada S médio 0,389. 0% acima de 0,80. O dourado tem função de perigo. |
| R6 | Fundo ≤ 0,20 e avatar com ΔY′ ≥ 0,10 em ⅔ do contorno. | Y′ 0,116 e 91,9% da borda do Espectro no Coração, a 77 px. |
| R7 | Sinal de ataque do inimigo. | Inaplicável. Perigo de luz usa dourado. |
| R11 | Estados íntegros e pivôs fixos. | 16 células de lâmpada e 6 de onda. O corpo da lâmpada conserva a caixa. A onda conserva a vanguarda em todas as células. |

## Ensaio e pendências

O teste no Godot acionou o dreno na lâmpada real e confirmou desligamento por 6 s, entrada na janela de aviso de 1 s e retorno da luz. A arte mantém o brilho local junto à lente. Os polígonos de iluminação e o recorte pelos sólidos são calculados pelo controlador de Umbra.

A onda foi montada na Contagem para validar posicionamento e escala. A prévia na branch ainda usa o clarão radial para a consulta de dano. A sincronização da frente vertical com o tempo da sala, a colisão e o retrocesso do Ponteiro fica para a integração. A montagem de prova não altera as regras do jogo.

## SHA-256

| Arquivo | SHA-256 |
|---|---|
| `UM70_cena.png` | `f63c695bb909aeeb97aef834ee7352fccb48f655641d3dcf0440fd8dd46a1e63` |
| `UM70_comparacao.png` | `a609357002e1238b502235169b16f29d5244848f647f18a65bc42ce6db7e48fc` |
| `UM70_lampada.png` | `1d5de6b6c82bc389ce7995edfe8531d1f78fc77f56baf74acf2ecc5dfa090909` |
| `UM70_onda.png` | `873a4d2c8da998eeb99a9e1ed818ddb106e574f015d8767bc4c93cea2b89649a` |
