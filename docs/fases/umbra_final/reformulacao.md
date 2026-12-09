# Reformulação de Umbra e da Câmara Central (04/12/2026)

Pedido do João: as mecânicas de Umbra e da luta final ficaram confusas e pouco explicadas, há bugs (Relógio do Instante) e a luta final precisa ser mais impactante, com mais cenas. Decisões dele: **Umbra refeita do zero**, **as três salas do Instante ficam** (corrigidas e explicadas), **ensino em sala segura com falas da IRIS**, luta final sem a "dança" de copiar formas e com cutscenes.

## Princípios

1. **Uma coisa nova por vez.** Cada capítulo começa numa **sala segura** (sem inimigos, sem dano de queda, luz que não fere) onde a IRIS explica e o jogador pratica até acertar. Só depois vem a prova.
2. **A tela diz o objetivo.** Uma linha de objetivo no topo do HUD ("Apague a Lâmpada", "Leve a Sombra para a luz") troca a cada capítulo.
3. **Menos regras, mais bem usadas.** Saem as Correntes laterais (câmera girando) e o Espelho de Fase com placas e portas. Ficam Inversão, Luz e Exposição, Toque Drenante, Atravessar e Membranas, Eclipse, Faróis e Pontes de Sombra, Sombra Imitadora, Olho Farol, Rasga-Vão e o Instante.
4. **Lanterna Negra no fim de cada capítulo** (cura, zera a Exposição e salva).

## Umbra 2.0 (≈ 12.000 px, 7 capítulos)

| # | Capítulo | Sala segura (IRIS ensina) | Prova |
| --- | --- | --- | --- |
| 1 | Chegada | Mover e planar (segurar pulo) | Ilhas curtas até a 1ª Lanterna |
| 2 | Inversão | Sala fechada com teto: K inverte, pousa no teto, volta | Vãos com teto contínuo; um com Célula no teto |
| 3 | A luz | Uma Lâmpada: o olho da Exposição enche; J encostado apaga por 6 s | Corredor de três Lâmpadas; a última volta a acender enquanto você passa |
| 4 | A Sombra | Sala com uma Sombra Imitadora presa atrás de um vidro: ela repete você com 1 s de atraso | Leve duas Sombras até uma Lâmpada acesa |
| 5 | Atravessar | Shift passa pela Membrana e ignora a luz | Membranas e Rasga-Vão (esquive o bote, drene preso) |
| 6 | Faróis | F: Eclipse apaga a luz em volta por 4 s; a Ponte de Sombra só existe onde não há luz | Ponte sob o Farol; Olho Farol drenado por cima (Inversão) |
| 7 | O Instante | Uma sala de cada vez (abaixo) | — |
| 8 | Coração | Cena: o Eco nasce da sombra do Espectro e foge com o fragmento | Perseguição; três alcances; fenda de volta |

### O Instante (as três salas, corrigidas)

- **Relógio**: E entra, A/D mexe o tempo, **E ou pulo sai** (sem reabrir no mesmo toque). Um painel mostra o tempo da sala (0–100%) e a trajetória dos destroços. Objetivo: "Monte a escada".
- **Ponteiro**: pegar o Ponteiro libera **segurar E** para voltar o tempo de qualquer lugar do Instante; o painel mostra o mesmo medidor. Objetivo: "Volte no tempo em cima da bancada".
- **Contagem**: o loop de 10 s com a contagem da IRIS; o medidor mostra quanto falta para o clarão; voltar o tempo empurra o clarão.

## Câmara Central 2.0: a luta final

Sem a cópia de forma com atraso. Cada ato tem **uma regra** e cada passagem é uma **cutscene** curta (faixas pretas, câmera guiada, falas), que pode ser pulada.

| Momento | O que acontece |
| --- | --- |
| Cena 1 · O despertar | A máquina liga com os quatro fragmentos, o anel rasga e o Eco sai (grito). Câmera fecha nele. |
| Ato I · Reflexo | Só humano. O Eco devolve os tiros (Reflexo). Ele avança com o Abraço (aviso vermelho): esquive e ele fica **exposto** (anel no núcleo): é a hora de atirar. 3 ciclos. |
| Cena 2 · Os mundos | O Eco grita, os soquetes piscam e a arena se dobra. IRIS: "Ele está puxando os quatro mundos. O Seletor liberou." Roda de formas explicada na tela. |
| Ato II · Quatro mundos | Um mundo de cada vez, cada um com um **cartão de título** e a forma certa grande na tela ("VERDÂMIA · 2 LINCE"). O Eco vira a forma nativa e usa o golpe do chefe daquele mundo; depois do golpe fica exposto. **Só a forma do mundo causa dano**, e o Eco não copia. 3 acertos por mundo, sem dobras duplas. |
| Cena 3 · O colapso | O chão se desfaz; a câmera sobe o Poço inteiro e mostra o Eco virando colosso no topo. |
| Ato III · O Poço | Subida pelos quatro trechos, com a forma de cada trecho indicada; o vazio sobe; o colosso arremessa destroços (aviso no chão). |
| Cena 4 · A queda | O colosso despenca sobre a máquina com o núcleo exposto. |
| Golpe final | Seis tiros carregados, uma cor por tiro, com câmera lenta e zoom a cada acerto; o sexto é uma cena. |
| A Inversão | A cena interativa com as folhas EC107, como já está. |

## O que entrou no jogo (04/12/2026)

### Umbra 2.0 (`scripts/umbra.gd`, `Umbra.layout()`)

| # | Capítulo | x | Sala segura e falas da IRIS | Prova |
| --- | --- | --- | --- | --- |
| 1 | Chegada | −300 a 2.550 | Planar (segurar o pulo) | Degraus e um vão de 360 px que só se cruza planando; Lanterna em 2.300 |
| 2 | Inversão | 2.550 a 5.700 | Sala com teto (2.700–3.450): K e o teto vira chão | Abismo de 700 px só pelo teto; do fim do teto, inverter no ar; Núcleo 1 no fim do teto |
| 3 | A luz | 5.700 a 8.800 | Lâmpada que enche a Exposição sem ferir; Toque (J) | Quatro Lâmpadas, duas juntas no fim |
| 4 | A Sombra | 8.800 a 11.450 | Sombra de ensaio (translúcida, não machuca) levada até a luz | Duas Sombras que se levantam atrás do Espectro; Lâmpada alta mais à frente |
| 5 | Atravessar | 11.450 a 14.050 | Membrana (Shift) com Lâmpada atrás | Rasga-Vão no chão, segunda Membrana, Rasga-Vão de cima; Núcleo 2 embaixo da rocha |
| 6 | Os Faróis | 14.050 a 18.600 | Lâmpada para a energia, Farol pendular e Ponte sobre um fosso com degrau de volta: Eclipse (F) | Ponte sob o Farol que gira, Olho Farol drenado pelo teto (Núcleo 3), Ponte sob o Farol pendular |
| 7 | O Instante | 18.600 a 24.000 | Uma fala por sala | Relógio, Ponteiro e Contagem (a sala c4 saiu; o trecho dela virou a sala segura da Contagem) |
| 8 | O Coração | 24.000 em diante | — | A perseguição do Eco (igual, só deslocada) |

- **Saíram:** Correntes laterais (Salão Torto), Espelho de Fase, Placas e Portas, a sala c4 do Instante e o Olho Farol do Relógio.
- **Falas e objetivo:** `cfg["falas"]` = `[x0, x1, id, falas, objetivo]`. A fala toca uma vez (fica em `events[id]`); o objetivo vale enquanto o Espectro está no trecho. Na perseguição o objetivo vira "Alcance o Eco".
- **Salas seguras:** `cfg["seguras"]` = retângulos onde a Exposição não passa de 0,9 (a luz ensina sem tirar Integridade).
- **Capítulos:** `UmArt.CAPITULOS` (fim em x, nome, tons de terreno e fundo, névoa, ilhas viradas, jardim). Título "CAPÍTULO N" na primeira entrada; terreno, fundo, poeira e moldura mudam de tom, misturados 350 px em volta de cada divisa. A Inversão tem as ilhas do fundo de cabeça para baixo; A Sombra é escura e dessaturada; Os Faróis têm o jardim UM52.
- **Sombras:** acordam só depois que o Espectro passa por elas (60–460 px à frente delas). `ensaio = true` não machuca.
- **Instante:** a barra do tempo no alto (`hud.set_medidor`), com a marca da escada no Relógio e a do clarão na Contagem. O Relógio não reabre com o mesmo toque de E que o solta.
- **Paralaxe:** poeira presa ao mundo em camadas (0,8–1,15) e moldura UM57 presa a posições do mundo (1,3); nada mais acompanha a câmera.

### Câmara 2.0 (`scripts/camara.gd`, `scripts/eco_final.gd`, `scripts/cena.gd`)

- **Cenas:** `Cena.tocar(main, etapas, ao_fim)` com faixas pretas, câmera guiada, falas (pulo avança), título, tremor, câmera lenta e som. Segurar E por 0,9 s pula (as etapas "chama" rodam assim mesmo).
- **Ato I · Reflexo:** Seletor travado no humano. O Eco espelha a posição e devolve os tiros; o agarrão (aviso de 0,6 s) que erra deixa o Eco caído e exposto por 2,8 s. 8 de vida; tiro carregado tira 2.
- **Ato II · Quatro mundos:** um mundo por vez, aberto por uma cena com o cartão "MUNDO · forma que fere · tecla". Só a forma do mundo fere, sempre com o núcleo exposto pelo golpe do mundo. O Eco não copia a forma. A cada 3 acertos, o mundo seguinte (sem Dobras Duplas).
- **Ato III e final:** cena do colapso, a câmera sobe o Poço até o colosso, objetivo por trecho; cena da queda; tiros finais com câmera lenta curta e zoom; cena antes da alavanca.

### Mecânicas revisadas

- **Lince:** encostar na parede basta (sem precisar empurrar); o pulo apertado um instante antes de chegar na parede vira pulo na parede (não gasta o pulo duplo); pular da parede devolve o pulo duplo e a esquiva no ar; o controle no ar volta em 0,12 s + 0,3 s de rampa (antes ficava preso a 900 de aceleração).
- **Todas as formas:** perdão de quina no teto (10 px) e de beira de degrau (12 px; não vale para o Yeti, por causa das barreiras de Nivária), no Espectro também invertido. Bancada `tools/test_mecanicas.gd` na suíte.
