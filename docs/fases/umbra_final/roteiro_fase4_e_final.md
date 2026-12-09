# Fase 4 e final: Umbra e Câmara Central (roteiro completo)

**Estado:** EM PRODUÇÃO. Decisões D09–D14 tomadas em 30/11/2026 (o João deu liberdade ao Claude para decidir; seção 14). Prévia jogável da Zona A e do começo da Zona B no menu ("Prévia: Umbra").
**Autor:** Claude (design e desenvolvimento).
**Branch:** `dev/fase-final`. Nada aqui altera Nivária: a fase 3 continua com o Caio (`dev/neve-fase`), e esta proposta só depende de ela entregar o **3º fragmento**.
**Diretrizes de arte:** DA-01, DA-02, DA-03 e DA-04 (`colaboracao/entregas/00_padrao_visual/`), que prevalecem sobre qualquer pedido.
**Esboços:** [percurso de Umbra](esboco_umbra.png) · [arena e poço da Câmara Central](esboco_camara_central.png) (gerados por `tools/esboco_umbra_final.py`).
**Pedidos de arte:** gerados por `tools/gen_pedidos_umbra_final.py` em `colaboracao/pedidos/UM_lote1_fichas.md`, `UM_lote2_producao.md` e `EC_lote3_final.md`.

---

## 1. A ideia em uma frase

> Em Umbra, a **luz machuca e a sombra é chão**; no fim, o jogador descobre que o Eco é a cópia de Daymon que ficou presa na explosão, e o vence usando **as cinco formas ao mesmo tempo**, trocando entre elas no meio da luta pela primeira vez no jogo.

O que é novo em relação às fases anteriores (nada disso existe no Hélix, em Verdâmia, no Deserto ou em Nivária):

| Novidade | Onde | Por que é diferente |
| --- | --- | --- |
| **Luz como perigo, sombra como esconderijo** | Umbra inteira | Até aqui a luz era só cenário. Em Umbra ela é o principal perigo, e o jogador desliga luzes para abrir caminho |
| **Pontes de Sombra** | Jardim de Faróis | Plataformas que só existem onde a luz não bate. Um farol girando "apaga" o chão por onde o feixe passa |
| **Inversão de gravidade** | Umbra inteira | O teto vira chão. Prevista no GDD e nunca usada |
| **Correntes laterais** (gravidade para os lados, câmera gira 90°) | Salão Torto | A primeira sala do jogo em que "para baixo" muda de direção |
| **Tempo congelado da explosão** | O Instante | O jogador volta e avança o tempo da explosão do Hélix; os destroços viram plataformas que andam pela trajetória da explosão |
| **Espelhos de Fase** (gravação) | Jardim e Instante | O jogador grava 5 s de movimento e uma sombra repete; prepara o Ato I do chefe |
| **Perseguição invertida** | Coração de Umbra | No Hélix o Eco perseguia o Daymon; aqui o Daymon persegue o Eco |
| **Seletor de Dobra** (troca livre entre as cinco formas) | Luta final | "Cinco jogos em um" vira mecânica de verdade: o jogador troca de forma no ar, no meio dos ataques |
| **Arena que se dobra** em quatro universos | Luta final, Ato II | O chão, os perigos e a física mudam a cada 14 s |
| **Fim interativo** sem tela de derrota | Final | O último gesto é estender a mão ao Eco |

---

## 2. Contexto e história

### 2.1 Onde a fase entra

| Ordem | Universo | Fragmento |
| --- | --- | --- |
| 1 | Verdâmia | 1/4 |
| 2 | Ferrumgrado (Deserto de Ferrugem) | 2/4 |
| 3 | Nivária (Caio) | 3/4 |
| **4** | **Umbra** | **4/4** |
| Final | **Câmara Central do Hélix** | os quatro instalados |

Com o fragmento de Nivária no Receptáculo, IRIS detecta "um sinal que não é sinal, um buraco" e o Arco de Dobra ganha o destino **Umbra**, cor **violeta #9D6BFF** (Laboratório ciano, Verdâmia lima, Deserto âmbar, Nivária rosa). A calibração do portal é a mais difícil do jogo: a terceira onda está **invertida** (o pico do painel aponta para baixo), um aviso visual do que vem.

### 2.2 O que é Umbra

Umbra é o **avesso do tecido da realidade**: o espaço entre os universos, por onde as fraturas passam. Não tem sol, só um vazio violeta-escuro com ilhas de rocha negra flutuando e **pedaços de outros mundos** que caíram pelas fraturas (um cogumelo de Verdâmia, uma esteira do Deserto, uma estação de Nivária, um corredor do próprio Hélix). Tudo que é luz ali é **estrangeiro** e queima.

O fragmento 4 não "caiu" em Umbra como os outros: ele **é o ponto zero da explosão**. A Máquina de Dobra rasgou o tecido exatamente ali, e o fragmento ficou no centro do rasgo, cercado pelo **Instante**: o momento da explosão, congelado.

### 2.3 A revelação: quem é o Eco

O GDD diz que o Eco tem a silhueta de Daymon e que nasceu da explosão; a ficha A0 diz que ele tem 99,7% de correspondência com as ondas cerebrais de Daymon. Umbra explica por quê:

1. O **Traje Âncora** preserva a mente de Daymon nas transformações. Para isso, ele mantém um **espelho neural**: uma cópia da mente de Daymon, calibrada antes do teste.
2. No segundo da sobrecarga, o espelho estava em 99,7% de sincronia. A explosão lançou os fragmentos para quatro universos e **lançou a cópia para Umbra**.
3. A cópia acordou sozinha no avesso da realidade, sem corpo, alimentando-se das fraturas. É o Eco. Ele não quer destruir Daymon: quer **ser** Daymon, sair de Umbra e ocupar o lugar dele.

O jogador descobre isso em três Registros e numa memória jogável do Instante (seção 5.3). A revelação muda o sentido do final: Daymon não "mata" o Eco; ele o **traz de volta**.

### 2.4 Tom e sensação

| Momento | Sensação |
| --- | --- |
| Chegada em Umbra | Estranhamento e medo controlado (GDD, pág. 5) |
| Jardim de Faróis | Tensão de esconde-esconde, alívio a cada sombra |
| O Instante | Culpa. É o pior momento da vida de Daymon, parado no ar |
| Perseguição | Virada: pela primeira vez, Daymon caça o Eco |
| Câmara Central | Clímax: tudo que o jogador aprendeu, ao mesmo tempo |
| Fim | Alívio e esperança (GDD, pág. 6), seguido do quinto sinal |

---

## 3. A forma de Umbra: o Espectro

### 3.1 Visual (D09)

O GDD prevê o **Espectro**: "inverte a gravidade, atravessa paredes finas; toque drenante; invisível na sombra; luz causa dano". O risco é ele ficar parecido com o Eco, que também é escuro e tem a forma de Daymon. Proposta:

| Item | Espectro (Daymon) | Eco |
| --- | --- | --- |
| Silhueta | **Manto com capuz, sem pernas**; a barra se desfaz em 3 pontas que flutuam. Mãos longas e finas | Humanoide: o corpo inteiro do Daymon, "errado" |
| Cores | Azul-noite e índigo (#141A33, #232C52, #3A4A7E) | Roxo-grafite (#1E1430, #2E1F4A, #4A3270) |
| Marca | As **faixas ciano #39E6FF** do Traje Âncora viram costuras do manto; olhos ovais ciano (os olhos do Daymon) | Rachadura ciano fina (A0); no final, magenta (D13) |
| Altura | ~0,85 D flutuando (a barra a 8 px do chão) | 1,0 D |

### 3.2 Controles e números

As teclas são as mesmas do jogo (GDD, pág. 3). Física pensada sobre a do humano (pulo ≈144 px, corrida + pulo ≈240 px).

| Ação | Tecla | Espectro |
| --- | --- | --- |
| Mover | A / D | 300 px/s, aceleração macia (flutua) |
| Pular | Espaço | Altura ≈170 px; gravidade 1.400 px/s²; queda máxima 600 px/s. **Segurar no ar = planar** (queda limitada a 200 px/s) |
| Atacar | J / clique | **Toque Drenante**: alcance 70 px, 0,25 s. 1 de dano; o alvo drenado devolve +1/6 de energia. Numa **Lâmpada de Fase**, apaga a luz por 6 s |
| Habilidade | K / clique direito | **Inversão** (sem custo de energia; regra do universo): a gravidade troca de sinal na hora, a velocidade vertical zera e a horizontal é mantida. Uma inversão no ar; recarrega ao tocar chão ou teto |
| Esquiva | Shift / L | **Atravessar**: 0,18 s, 300 px, invulnerável à luz e aos golpes; passa pelas **Membranas** (paredes finas de fratura, com trama violeta) |
| Arpão | F | O Espectro não tem braço nem Arpão: a tecla vira o **Eclipse** (1/3 de energia): por 4 s, nenhum ponto a até 360 px de onde foi lançado conta como iluminado (Lâmpadas, Faróis e Olhos), e as Pontes de Sombra ficam inteiras ali. Antes era "segurar K"; separar em outra tecla deixa a Inversão instantânea |
| Interagir | E | Terminais, Relógios, Espelhos, Lanternas Negras |

### 3.3 Regra do universo: Exposição

| Item | Valor |
| --- | --- |
| Luz direta | Medidor de Exposição sobe 0,85/s (enche em ~1,2 s) |
| Sombra | Desce 1,2/s |
| Medidor cheio | 1 de dano, volta a 0,4 e dá 0,6 s de invulnerabilidade |
| Aviso | 1/3: o manto solta fumaça fina; 2/3: a borda do manto fica branca e o som chia; cheio: clarão branco e recuo |
| Na sombra | Os inimigos perdem o rastro do Espectro depois de 0,8 s (o corpo fica 50% transparente) |
| HUD | Um **olho** ao lado da Integridade, com três pétalas que se enchem de branco (lê sem cor) |
| Checkpoint | **Lanterna Negra**: uma lanterna de luz escura que zera a Exposição, cura e salva |
| Melhoria nova | **Filtro de Penumbra** (25 células): a Exposição sobe 40% mais devagar |

O que conta como "luz direta" é calculado por raio (do Espectro até a fonte, bloqueado por sólidos e Véus), não pelo desenho: o jogo é justo mesmo com a arte provisória.

### 3.4 Transformação de entrada

Ao atravessar o portal, Daymon cai em câmera lenta; o traje acende as faixas ciano, a silhueta se desfaz de baixo para cima em fumaça índigo e se fecha no manto (cena C2, seção 9). IRIS: *"Assinatura física… instável. Daymon, você está virando sombra. Fique longe da luz."*

---

## 4. Mecânicas de Umbra

| # | Mecânica | Como funciona | Leitura (telegrafia) |
| --- | --- | --- | --- |
| M1 | **Inversão** | Teto e chão trocam (3.2). Corredores com teto contínuo são o "trilho" do Espectro | Superfícies onde ele pode pousar têm a borda violeta-clara; o vazio não tem borda |
| M2 | **Lâmpada de Fase** | Luz fixa (raio 240 px) presa em ilhas. Toque Drenante apaga por 6 s; volta piscando 1 s antes | Cone e partículas douradas; ao voltar, pisca |
| M3 | **Farol** | Torre com feixe que gira (período 6–9 s). Não pode ser drenado; só bloqueado por rocha ou Eclipse | Feixe com borda nítida e poeira dourada; som de rotação que aumenta quando o feixe se aproxima |
| M4 | **Pontes de Sombra** (Véus) | Faixas de "tecido do vazio" sólidas **só onde a luz não bate**, em células de 24 px. O feixe do Farol abre um buraco que anda pela ponte | Célula sólida: trama escura; 0,25 s antes de a luz chegar, a célula pisca; iluminada: transparente com brilho |
| M5 | **Membrana** | Parede fina de fratura: sólida, mas o Atravessar passa | Trama violeta translúcida (sempre a mesma em todo o jogo) |
| M6 | **Corrente lateral** | Zona em que a gravidade aponta para a esquerda ou a direita. Ao entrar, a câmera gira 90° em 0,5 s, e "para baixo" fica sempre embaixo na tela. A Inversão continua valendo (esquerda ↔ direita) | Setas de poeira na direção da corrente; borda da zona marcada no chão |
| M7 | **Espelho de Fase** | Placa no chão. E: grava 5 s do movimento; depois, uma **Sombra Gravada** repete o percurso em loop até o jogador sair da sala. Ela aperta placas e segura portas | Contagem de 5 s no Espelho; a sombra gravada é lilás e não fere |
| M8 | **Relógio do Instante** | Terminal na zona do Instante. E + A/D: volta ou avança o tempo da sala (t de 0 a 1). Todos os destroços andam pela trajetória da explosão | Linha pontilhada mostra a trajetória de cada destroço enquanto o Relógio está em uso |
| M9 | **Ponteiro** | Depois da 1ª sala do Instante, Daymon leva o ponteiro do Relógio: segurar E em qualquer lugar do Instante **volta o tempo** (0,6× velocidade); soltar faz o tempo andar para a frente a 0,5×. O destroço onde o Espectro está o leva junto | Halo de relógio em volta do Espectro; o som do mundo toca ao contrário |
| M10 | **Rasgo** | Fenda nas paredes por onde sai o Rasga-Vão (inimigo) | Brilho vermelho de 0,6 s antes da mordida |
| M11 | **Vazio** | Cair fora da área (ou longe demais de qualquer ilha) = 1 de dano e volta à última superfície firme | Abaixo das ilhas, poeira subindo |

**Partículas que caem para cima.** Em toda Umbra, a poeira ambiente sobe em vez de descer. Custa quase nada e diz ao jogador, desde o primeiro segundo, que ali a gravidade não é confiável.

---

## 5. Percurso de Umbra (~11.000 px, 4 zonas, 4 Lanternas Negras)

Densidade parecida com a de Nivária: **13 inimigos** (~1,2 por 1.000 px), **3 Núcleos de Integridade**, **3 Registros**, ~60 Células. Ver [esboço](esboco_umbra.png).

### 5.1 Zona A: Margem do Vazio (x 0–2.600)

| Trecho | Conteúdo | Ensina |
| --- | --- | --- |
| Chegada | Portal, cena C2 (transformação). Primeira ilha no escuro total; só as faixas ciano do Espectro iluminam a borda | Mover e planar |
| A1 | Uma Lâmpada de Fase acesa sobre o único caminho. O jogador sente a Exposição; IRIS sugere drenar | M2 e Exposição |
| A2 | Vão de 600 px com teto contínuo: só passa invertendo | M1 |
| A3 | Membrana com uma Célula visível atrás; mais à frente, outra Membrana com o **Núcleo 1** atrás, longe do caminho (o jogador volta depois de aprender a mirar a esquiva na diagonal) | M5 |
| A4 | Primeira Sombra Imitadora: ela copia o jogador com 1 s de atraso; IRIS: "Ela faz o que você faz. Faça ela ir para a luz." O jogador atravessa uma Lâmpada acesa com o Atravessar; a Sombra vem atrás andando e se desfaz | Inimigo e "isca" |
| A5 | **Registro 1** num tablet caído de um corredor do Hélix que flutua no vazio. Lanterna Negra 1 | História |

Inimigos: 2 Sombras Imitadoras, 1 Olho Farol (no fim, só observando de longe, para apresentar).

### 5.2 Zona B: Jardim de Faróis (x 2.600–5.400)

| Trecho | Conteúdo | Ensina |
| --- | --- | --- |
| B1 | Primeiro **Farol** girando sobre um campo de ilhas pequenas; sombras de rochas formam "corredores" seguros que giram com o feixe | M3 |
| B2 | **Ponte de Sombra** de 700 px: o feixe passa pela ponte a cada 7 s abrindo um buraco que anda. O jogador espera, corre atrás do buraco ou usa o Eclipse | M4 |
| B3 | Dois Olhos Farol varrendo uma subida; só se chega por trás invertendo pelo teto e drenando (GDD) | Olho Farol |
| B4 | **Espelho de Fase**: duas placas abrem uma porta; o jogador grava a si mesmo apertando a primeira e passa enquanto a gravação segura | M7 |
| B5 | **Salão Torto**: sala de 900 × 900 px com Correntes laterais alternadas. A câmera gira; o jogador "cai" para a direita, inverte para a esquerda e sobe uma torre deitada. Rasga-Vão nas paredes que viraram chão. **Núcleo 2** no centro da sala, só alcançável na terceira corrente | M6 |
| B6 | Lanterna Negra 2 | — |

Inimigos: 2 Olhos Farol, 2 Rasga-Vão, 1 Sombra Imitadora.

### 5.3 Zona C: O Instante (x 5.400–8.200)

O momento da explosão, parado no ar. O fundo é o **Hélix por dentro no segundo da sobrecarga**: a sala da Máquina com o anel de luz explodindo, tudo imóvel. Os destroços (bancadas, pedaços de parede, monitores, tubos, uma porta de emergência) estão suspensos em volta do ponto zero, com rastro de movimento congelado. A música para; só um tique-taque grave.

| Trecho | Conteúdo | Ensina |
| --- | --- | --- |
| C1: Sala do Relógio | Relógio (M8). O jogador volta o tempo até os destroços formarem uma escada e sobe. Errar não mata: o tempo só anda quando ele quer | M8 |
| C2: O Ponteiro | O jogador pega o Ponteiro (M9). Uma bancada que ele monta é levada de volta para dentro da máquina quando ele segura E: ele "anda para trás no tempo" sobre ela, por um corredor de destroços | M9 |
| C3: Memória (Registro 2) | Silhuetas do passado aparecem quando o jogador volta o tempo: técnicos correndo, IRIS no monitor. Ao parar no tempo certo, o tablet do **Registro 2** fica alcançável | Narrativa jogável |
| C4: Sombras e espelhos | Duas Sombras Imitadoras numa sala com uma Lâmpada que só acende num certo t. O jogador ajusta o tempo para a luz pegar as Sombras; um Espelho grava a passagem pela porta. **Núcleo 3** em cima do monitor que gira | M7 + M9 |
| C5: A Contagem | O replay dos 10 últimos segundos roda sozinho, em loop: IRIS do passado conta "noventa e oito… noventa e nove…". No fim do loop, a onda de choque varre a sala (dano). O jogador atravessa 1.200 px pulando entre destroços que voam, e o Ponteiro "compra" tempo voltando a onda (que volta junto com os destroços). Ao chegar, a memória final: **Registro 3**, a mão de Daymon apertando o botão de autorização | Tudo junto, sob pressão |
| C6 | Lanterna Negra 3 | — |

Inimigos: 2 Sombras Imitadoras, 1 Olho Farol.

### 5.4 Zona D: Coração de Umbra (x 8.200–11.000)

| Trecho | Conteúdo |
| --- | --- |
| D1: Ponto zero | Uma esfera de silêncio (sem som nenhum) com o **fragmento 4** girando no centro, onde a explosão começou. Ao tocá-lo, a cena C4: a **sombra do próprio Espectro se solta do chão**, vira o Eco, arranca o fragmento e foge. IRIS: "Isso não era a sua sombra." |
| D2: Perseguição invertida | 2.200 px de corredor e um poço vertical. O Eco voa 300–600 px à frente e: inverte a gravidade de trechos (setas de aviso 0,6 s antes); fecha passagens com **Membranas** (o jogador atravessa); **acende Lâmpadas** atrás de si (drenar ou Eclipse); joga destroços do Instante (sombra de aviso no chão). Se o jogador fica 900 px para trás, o Eco espera numa fenda e provoca ("Vem, Daymon.") — a perseguição nunca "falha" por distância, só pelo dano |
| D3: Três alcances | Três vezes o Eco para para abrir uma fenda (1,2 s). Se o jogador o tocar com o Toque Drenante nesse tempo, arranca um pedaço de energia do fragmento (anel ciano sai do Eco). Na terceira, o Eco solta o fragmento, que cai na mão do Espectro |
| D4: Fenda de volta | O fragmento abre a fenda para o Hélix (como nas outras fases). O Eco, fraco, ri e entra numa fenda própria: "Nos vemos em casa." Fim da fase; volta ao Hélix como humano |

Inimigos: 2 Rasga-Vão (na perseguição, saindo das paredes); 4 Lanternas no total (a 4ª fica antes do ponto zero).

---

## 6. Inimigos de Umbra (13)

| Inimigo | Tamanho (DA-02) | Comportamento | Como vencer | Onde |
| --- | --- | --- | --- | --- |
| **Sombra Imitadora** | 0,85 D (silhueta do Espectro, sem as faixas ciano, olhos vermelhos) | Repete o percurso do jogador com **1 s de atraso**, inclusive Inversões. Encostar dá 1 de dano. **Imune ao Toque Drenante na sombra**; na luz, se desfaz em 0,6 s | Atravessar uma área iluminada para que ela venha atrás e se desfaça, ou fazer uma luz pegá-la (Lâmpada que volta a acender, Relógio do Instante). No escuro ela é imune: só a luz a vence | A (2), B (1), C (2) |
| **Olho Farol** | voador, L ≥ 0,70 D | Um olho de pedra com pálpebra que flutua e varre um cone de luz (50° de abertura, 300 px), que vai e volta 40° para cada lado em 6 s. Ao ver o Espectro, para o cone sobre ele por 1,5 s (Exposição rápida). O foco vermelho é a pupila | Chegar por trás ou pelo teto (Inversão) e drenar: 2 toques. O Eclipse fecha a pálpebra por 4 s | A (1), B (2), C (1) |
| **Rasga-Vão** | corpo 1,0 D de comprimento (enguia de vazio) | Vive dentro dos Rasgos (M10). Quando o Espectro passa na frente, o rasgo brilha 0,6 s e ele dá um bote em linha reta de 260 px; depois fica **preso 1,8 s** no fim do bote | Esquivar o bote (Atravessar) e drenar enquanto ele está preso: 3 toques | B (2), D (2) |

O comportamento da Sombra Imitadora é a base do Ato I do chefe: o jogador chega à luta final já sabendo que "o que copia pode ser enganado".

---

## 7. Câmara Central (final)

### 7.1 Chegada

A fenda de Umbra solta Daymon (humano) no **Hélix tomado pelas fraturas**: o mesmo corredor da fuga do Eco (v0.7), agora com as rachaduras roxas atravessando o teto e pedaços de Umbra (ilhas negras) flutuando dentro do laboratório. Um corredor curto (~1.200 px), sem inimigos, com o Receptáculo e uma última Estação de Recarga. IRIS: *"Quatro fragmentos. Câmara Central liberada. Daymon… o sinal do Eco está lá dentro."*

### 7.2 A instalação (interativa)

A Câmara é uma sala circular em volta da Máquina de Dobra (anel vertical de 700 px). Quatro soquetes no anel. O jogador instala os fragmentos um a um (E em cada soquete). Cada soquete acende com a cor do seu universo (lima, âmbar, rosa, violeta) e **acrescenta um instrumento ao tema principal**: flautas de Verdâmia, percussão industrial, sinos de vidro, coral. No quarto, o tema completo toca pela primeira vez. A máquina liga, o anel abre um rasgo no centro e o Eco sai dele, agora com a rachadura **magenta** (D13): absorveu a energia dos fragmentos pela ligação com Umbra.

### 7.3 Novo: Seletor de Dobra

Com os quatro fragmentos na máquina, o Traje Âncora consegue **dobrar o corpo sob demanda** enquanto estiver na Câmara (só ali: a máquina é a fonte).

| Item | Valor |
| --- | --- |
| Formas | Humano, Lince-Vagalume, Autômato, Yeti, Espectro (as cinco do GDD) |
| Troca | Teclas **1–5** (direto na forma), **roda do mouse** (próxima/anterior) ou **gatilhos LT/RT** do controle (as únicas entradas livres: o direcional já move e o Q fecha menus). Uma roda de 5 ícones aparece no HUD; a troca é **instantânea**, inclusive no ar, com 0,8 s de recarga |
| Efeito | Flash da cor do universo + as faixas ciano piscam. A velocidade é preservada (trocar de Lince para Yeti no ar faz despencar) |
| Habilidades | Cada forma com o seu kit completo: tiro e Arpão (humano), pulo duplo, salto na parede e clarão (Lince), ímã, arranque e Pulso (Autômato), bola de neve e chute (Yeti), Inversão, Atravessar e Eclipse (Espectro). A energia é compartilhada |

### 7.4 Chefe final: o Eco

**Arena:** 1.600 × 900 px, chão plano, duas plataformas suspensas, a Máquina ao fundo (a 4ª camada de cena). Câmera fixa e aberta (GDD). Vida: **3 atos**, cada um com barra própria; **cada ato é um ponto de retorno** (morrer no Ato II recomeça no Ato II).

#### Ato I: Espelho (~3 min)

O Eco **espelha** o jogador: fica na posição simétrica em relação ao centro da arena e repete tudo com **0,8 s de atraso**, inclusive **a forma**. Os tiros do jogador saem também do Eco, espelhados: quem atira sem parar leva os próprios tiros de volta.

**Ciclo de formas (só o vencedor causa dano):**

```
Lince ──vence──▶ Espectro   (o clarão desfaz a sombra)
Espectro ──vence──▶ Autômato (drena o núcleo, atravessa a blindagem)
Autômato ──vence──▶ Yeti     (não é empurrado; o Pulso racha o gelo)
Yeti ──vence──▶ Lince       (a bola de neve derruba do ar; o chute esmaga)
Humano: o Eco NÃO copia (ele nunca teve corpo). O tiro carregado tira 1 de qualquer forma.
```

**A dança:** o jogador está de Lince; 0,8 s depois o Eco vira Lince. O jogador troca para **Yeti** e tem 0,8 s para acertar antes de o Eco virar Yeti também. Aí troca para **Autômato**, e assim por diante. Um anel em volta do Eco fecha durante os 0,8 s (a janela fica visível). O HUD mostra o ciclo pequeno, no canto, só neste ato.

Ataques próprios do Eco: **Reflexo** (os tiros espelhados) e, a cada 10 s, o **Abraço** (o agarrão da fuga do Hélix, A4) com aviso de 0,4 s; o Atravessar ou a esquiva passam.

**Fim do ato:** com a barra zerada, o Eco grita, e a máquina perde o controle: os quatro soquetes piscam.

#### Ato II: Quatro Mundos (~4 min)

A arena **se dobra** num universo de cada vez, por 14 s, com transição de 0,8 s (fendas atravessam a tela e o cenário troca por faixas). O Eco assume a forma nativa e usa o golpe-assinatura do chefe daquele mundo, remixado. Depois do golpe, o **núcleo** do Eco fica exposto 2,5 s.

| Dobra | O chão e os perigos | O Eco | Forma que encaixa |
| --- | --- | --- | --- |
| **Verdâmia** | Paredes de cogumelo nas laterais; esporos caem em arco | Eco-Lince ricocheteia entre as paredes e mergulha com o quique; as **raízes da Rainha Micélia** sobem do chão em fileira | **Lince**: pulo duplo e salto na parede para alcançar o poleiro dele |
| **Ferrumgrado** | Esteira no chão empurrando para uma prensa | Eco-Autômato chama os **braços-martelo da Forja-Mãe** do teto | **Autômato**: não é empurrado pela esteira; o ímã arranca a placa do peito do Eco |
| **Nivária** | Chão de gelo escorregadio; estalactites | Eco-Yeti rola uma bola de neve gigante; as **estacas do Guardião** sobem em sequência | **Yeti**: o chute devolve a bola de neve no Eco |
| **Umbra** | Teto vira chão; duas Lâmpadas e um Farol | Eco-Espectro some na sombra e ataca de lá | **Espectro**: Inversão, Eclipse revela, Toque drena |

Ordem: Verdâmia → Ferrumgrado → Nivária → Umbra, e repete mais rápido. **Nos últimos 30% da barra, "Dobras Duplas":** metade da arena é um mundo e a outra metade é outro, com a costura andando de um lado para o outro. O jogador troca de forma ao cruzar a costura.

#### Ato III: Colapso (~2 min)

A máquina se abre para cima. O chão da arena se desfaz em vazio e o jogador sobe por dentro do **Poço da Máquina** (900 × 3.200 px), com o vazio subindo atrás (90 px/s; sobe mais devagar perto do jogador se ele ficar muito para trás, para não punir quem está aprendendo). O poço é feito de quatro trechos de 800 px, um por universo, cada um pedindo uma forma:

| Trecho (de baixo para cima) | Desafio | Forma |
| --- | --- | --- |
| Verdâmia | Paredes de cogumelo paralelas: subir com salto na parede | Lince |
| Ferrumgrado | Trilhos magnéticos no teto: o ímã puxa de um a outro | Autômato |
| Nivária | Ganchos de gelo e bolas de neve caindo | Yeti (gancho e peso) |
| Umbra | Sem paredes: só teto e chão alternados, inverter para "cair para cima" | Espectro |

O Eco, no topo, joga destroços (sombra de aviso circular no chão). No alto, o Eco cai sobre a máquina, com o **núcleo exposto**. O golpe final é **humano**: o Estabilizador de Fase carrega com as quatro cores (cada tiro carregado tem um anel de cor), 6 tiros carregados. Nenhum ataque do Eco nesse momento: é o momento de alívio do controle.

#### Final: A Inversão (cena interativa, sem derrota)

1. Daymon chega à alavanca de inversão. Ao segurar **E**, o Eco o agarra pelas costas.
2. A tela se **divide ao meio**: à esquerda, Daymon na luz da máquina; à direita, o Eco no escuro, espelhado. O jogador continua segurando E (uma barra enche devagar). Se soltar, a barra para, não volta: não há como perder.
3. O Eco fala enquanto a barra enche (linhas na seção 10). Na última linha: *"Eu sou o que ficou do lado de lá."*
4. A barra cheia. O jogo pede um último botão: **Estender a mão** (E). Não há outra opção.
5. As mãos se tocam. O Eco se desfaz em fumaça que entra nas faixas do Traje Âncora; as faixas ficam **violeta por um segundo** e voltam ao ciano.
6. A máquina inverte. Montagem dos quatro universos se curando (cena C8).

#### Epílogo

O Hélix em silêncio, de manhã (primeira luz natural do jogo, por uma rachadura no teto). IRIS reinicia: *"Sistemas estáveis. Daymon… o traje registra uma assinatura a mais. Ela é sua."* Créditos com o tema completo. Depois dos créditos, o monitor: **"quinto sinal detectado"** e som de bolhas (gancho para Hidrópolis e "O Quinto Sinal"). Salva `jogo_completo`, libera o Modo Fratura (GDD, pág. 9).

---

## 8. Animações

Ritmo de referência: 10–12 quadros por segundo nos loops, 14–18 nos golpes. Todas as folhas na escala D = 400 px (o jogo reduz com o fator 0,2275, sempre uniforme). "Evento" é o quadro em que o código dispara a ação.

### 8.1 Espectro

| Animação | Quadros | Loop | Evento e observações |
| --- | --- | --- | --- |
| idle (flutuar) | 8 | sim | O manto ondula; as 3 pontas da barra balançam em fase diferente |
| move | 8 | sim | Inclina para a frente; as pontas ficam para trás |
| jump | 3 | não | O manto se estica para cima |
| fall / planar | 4 | sim | Manto aberto como um paraquedas quando planando |
| inversão | 6 | não | Gira 180° no próprio eixo; quadro 3 = troca da gravidade |
| atravessar | 5 | não | Silhueta esticada e translúcida (alfa 50%); rastro de 3 cópias |
| toque drenante | 6 | não | Mão longa estica; quadro 3 = acerto; fios de luz voltam para a mão |
| eclipse | 8 | não | Abre o manto e "engole" a luz; quadro 4 = luzes apagam |
| exposto (sobreposição) | 4 | sim | Fumaça branca saindo das bordas; desenhada por cima de qualquer animação |
| dano | 2 | não | Clarão branco |
| morte | 8 | não | O manto se desfaz de baixo para cima |
| transformar (entrada) | 10 | não | Daymon humano → manto (cena C2); ao contrário na saída |

### 8.2 Inimigos

| Inimigo | Animações (quadros) | Eventos |
| --- | --- | --- |
| Sombra Imitadora | surgir do chão 6 · idle 6 · mover 8 · inverter 6 · desfazer na luz 8 | "desfazer" no quadro 1 já desliga o dano de contato |
| Olho Farol | flutuar 6 · varrer (o cone é peça separada) · alerta 3 · fixar 2 · fechar (drenado ou Eclipse) 4 · morte 6 | O cone acompanha o ângulo da pupila |
| Rasga-Vão | dentro do rasgo 4 · aviso 4 · bote 4 · preso 4 · recolher 4 · morte 6 | Bote: quadro 2 = hitbox ativa |

### 8.3 Eco (final)

| Peça | Animações (quadros) | Observações |
| --- | --- | --- |
| Eco base (humanoide) | idle 6 · flutuar 6 · espelhar (copiar forma) 8 · Abraço aviso 3 + agarrar 4 · dano 2 · grito (fim de ato) 8 | A rachadura magenta pulsa no idle |
| Dobra de forma | 8 | O corpo se desfaz e refaz na forma nova; o anel da janela de 0,8 s é peça separada |
| Eco-Lince | idle 6 · salto na parede 4 · mergulho 4 · preso nas raízes 4 · núcleo exposto 4 | Mesma silhueta do Lince-Vagalume, paleta do Eco |
| Eco-Autômato | idle 6 · chamar martelos 6 · placa arrancada 4 · núcleo exposto 4 | A placa do peito é peça separada (o ímã a puxa) |
| Eco-Yeti | idle 6 · rolar bola 6 · atingido pela bola 4 · núcleo exposto 4 | |
| Eco-Espectro | idle 8 · sumir 6 · bote da sombra 4 · revelado 4 · núcleo exposto 4 | |
| Eco no topo do poço (Ato III) | arremessar 6 · cair sobre a máquina 6 · núcleo exposto 6 · tiro final recebido 4 | Vista grande (2,5 D) |
| Final | agarrar Daymon 6 · espelhado (tela dividida) 6 · estender a mão 6 · dissolver 10 | |

### 8.4 Daymon (cenas da Câmara)

instalar fragmento 8 · alavanca 6 · ser agarrado 4 · estender a mão 6 · olhar o monitor (epílogo) 4. O Seletor de Dobra usa as folhas que já existem de cada forma.

### 8.5 Efeitos

Exposição (fumaça, 3 estágios) · Toque Drenante (fios) · Eclipse (onda escura, 360 px) · Inversão (anel de poeira no chão e no teto) · Atravessar (rastro) · feixe do Farol · luz da Lâmpada (acender, apagar, piscar) · Pontes de Sombra (formar, abrir, piscar de aviso) · Membrana (ondular ao atravessar) · rastro do Ponteiro · onda de choque do Instante · dobra da arena (fendas) · troca de forma (flash por universo) · tiro carregado de 4 cores · vazio subindo · desfazer do Eco nas faixas.

---

## 9. Cenas (storyboard)

| Cena | Duração | Quadros-chave |
| --- | --- | --- |
| C1 Calibração | jogável | Terceira onda invertida no painel; o portal fica violeta |
| C2 Chegada e transformação | 6 s | Queda lenta no vazio · faixas ciano acendem · corpo vira fumaça de baixo para cima · manto se fecha · olhos abrem |
| C3 Memórias do Instante | jogável | Silhuetas do passado (técnicos, IRIS no monitor, Daymon na mesa de controle) só aparecem quando o tempo volta |
| C4 A sombra que se solta | 5 s | O Espectro estende a mão para o fragmento · a sombra no chão não acompanha · ela se levanta e vira o Eco · arranca o fragmento · foge |
| C5 "Nos vemos em casa" | 4 s | Eco fraco sorri · entra na fenda própria · a fenda de volta ao Hélix se abre para Daymon |
| C6 Hélix fraturado | jogável | Corredor da fuga do Eco, agora com ilhas de Umbra flutuando dentro do laboratório |
| C7 Instalação | jogável | Quatro soquetes; cada cor acende e soma um instrumento; o Eco sai do anel |
| C8 A Inversão | 25 s | Tela dividida · mão estendida · fumaça nas faixas (violeta → ciano) · montagem: Verdâmia com luzes calmas, as fábricas do Deserto paradas, o céu de Nivária clareando, Umbra só com o vazio quieto · portais se fechando um por um |
| C9 Epílogo | 20 s + créditos | Luz da manhã pela rachadura · IRIS reinicia · créditos · "quinto sinal detectado" |

---

## 10. Falas

**IRIS em Umbra**

| Quando | Fala |
| --- | --- |
| Chegada | "Assinatura física… instável. Daymon, você está virando sombra. Fique longe da luz." |
| Primeira Lâmpada | "Essa luz está te desfazendo. Encoste nela e puxe a energia." |
| Primeira Sombra Imitadora | "Ela faz o que você faz, um segundo depois. Faça ela ir para a luz." |
| Salão Torto | "A gravidade daqui não tem opinião. Escolha uma." |
| Entrada do Instante | "Daymon… eu conheço esta sala. É a Câmara Central. É o segundo da explosão." |
| Registro 3 | (silêncio de 2 s) "Eu avisei três vezes. Eu sei que você lembra." |
| A sombra se solta | "Isso não era a sua sombra." |

**O Eco**

| Quando | Fala |
| --- | --- |
| Perseguição (se o jogador ficar para trás) | "Vem, Daymon." · "Você também correu, naquele dia." |
| Fuga para o Hélix | "Nos vemos em casa." |
| Começo da luta | "Eu tenho a sua mente. Só me falta o resto." |
| Ato II | "Todos esses mundos. Você quebrou cada um deles." |
| A Inversão (enquanto a barra enche) | "Se você fechar, eu fico sozinho de novo." · "Eu lembro de tudo que você lembra." · "Eu sou o que ficou do lado de lá." |

### Registros de Umbra

| # | Título | Texto |
| --- | --- | --- |
| 31 | Diário de D. Sagan: espelho neural | "O Traje Âncora precisa de uma cópia minha para me trazer de volta. Hoje o espelho bateu 99,7%. IRIS diz que é perto demais de ser outra pessoa. Eu disse que é perto o bastante para ser eu." |
| 32 | IRIS: registro de segurança, T−00:00:12 | "Sobrecarga prevista. Alerta 1 ignorado. Alerta 2 ignorado. Alerta 3 ignorado. Autorização Sagan recebida. Iniciando." |
| 33 | IRIS: espelho neural, T+00:00:00 | "Espelho neural em 99,7%. Cópia transferida. Destino: desconhecido. Origem do corpo: intacta. Daymon sobreviveu. A cópia também." |
| 34 (Câmara) | Diário de D. Sagan, sem data | "Se alguém ler isto: fui eu. Não a máquina, não o Conselho. Eu. E eu vou consertar." |

---

## 11. Áudio

| Item | Proposta |
| --- | --- |
| Trilha de Umbra | O tema principal tocado **ao contrário** como base, com coral distorcido (GDD); no Instante, só tique-taque e o coral parado num acorde |
| Trilha final | Na instalação, os 4 arranjos entram um a um. No Ato II, a trilha troca de arranjo junto com a dobra (stems sincronizados). No Ato III, todos juntos. Na Inversão, silêncio e um piano com o tema |
| Efeitos novos | exposição (chiado), drenar, apagar lâmpada, Eclipse, Inversão (prato invertido), Atravessar, Farol girando, Ponte se abrindo, Ponteiro (som invertido), onda de choque, troca de forma (um acorde por universo), dobra da arena, voz do Eco (a mesma síntese de IRIS, mais grave e com eco) |

---

## 12. Implementação (fica comigo, com arte provisória por código até a arte chegar)

**Feito em 30/11/2026 (prévia jogável, menu → "Prévia: Umbra"): Umbra inteira, etapas 1 a 6.** Zona A (Margem do Vazio), Zona B (Jardim de Faróis com Espelho de Fase, Rasga-Vão e o Salão Torto com as Correntes laterais e a câmera girando), Zona C (O Instante: Relógio, Ponteiro, memórias, lâmpada do passado e a Contagem com o clarão) e Zona D (Coração: a sombra que se solta, a perseguição invertida com as Dobras do Eco, três alcances e o fragmento 4). Com o fragmento instalado no Hélix, a versão termina (a Câmara Central é a próxima etapa). Arquivos: `scripts/umbra.gd` (layout e regras), `espectro.gd`, `um_*.gd` (um por objeto ou inimigo) e `um_art.gd` (desenhos provisórios); sons e trilha em `tools/gen_audio.py --so-umbra`; teste `tools/test_umbra.gd` (54 verificações por input real); capturas em `tools/captura_umbra.gd`. Falta: etapas 7 a 10 (Câmara Central, Seletor de Dobra, o Eco e o fim).

**Feito em 01/12/2026 (menu → "Prévia: Câmara Central"; na campanha, pela fenda que abre no laboratório depois do 4º fragmento): etapas 7 a 9.** Câmara Central com o corredor do Hélix fraturado, a instalação nos quatro soquetes (as camadas do tema entram uma a uma), o Seletor de Dobra, o Eco nos três atos (Espelho; Quatro Mundos com Dobras Duplas; Colapso no Poço com o vazio subindo e o golpe final humano), a Inversão, a montagem, o epílogo, os créditos e o "quinto sinal detectado". Arquivos: `scripts/camara.gd`, `eco_final.gd`, `cc_*.gd`; teste `tools/test_camara.gd`. Ajustes ao roteiro decididos na implementação: o Poço tem 3.600 px (chaminé de 172 px no trecho de Verdâmia; beirais de mão única em Ferrumgrado e Nivária); no Ato II, a dobra de Umbra escurece a arena em vez de trocar teto e chão; a fenda para a Câmara abre no laboratório (a instalação dos quatro fragmentos acontece de novo na Máquina da Câmara). Falta da etapa 10: a arte (lotes UM, EC e CC) e as pranchas da DA-02.

| Etapa | Conteúdo | Teste novo |
| --- | --- | --- |
| 1 | Destino Umbra no Arco (calibração invertida), save com o 4º fragmento, atalho de depuração para começar com 3 fragmentos (enquanto Nivária não chega) | `test_portal` ampliado |
| 2 | Forma Espectro: física, Inversão, Atravessar, Toque Drenante, Eclipse | `test_espectro.gd` (por input real) |
| 3 | Luz e sombra: fontes de luz (Lâmpada, Farol, Olho), Exposição por raio, Pontes de Sombra em células | `test_umbra_luz.gd` |
| 4 | Zonas A e B, com Correntes laterais (gravidade em 4 direções, câmera girando) | `test_umbra_ab.gd` |
| 5 | O Instante: Relógio, Ponteiro, destroços em trajetória, onda de choque | `test_instante.gd` |
| 6 | Coração e perseguição | `test_perseguicao.gd` |
| 7 | Câmara Central, instalação e Seletor de Dobra | `test_seletor.gd` |
| 8 | Eco: Atos I, II e III, pontos de retorno por ato | `test_eco_final.gd` (luta completa por input) |
| 9 | Cenas C2–C9, Registros 31–34, epílogo e créditos | — |
| 10 | Áudio, pranchas da DA-02 (`tools/lineup.gd`), documentos e executável | todos |

**Riscos e como evitá-los**

| Risco | Plano |
| --- | --- |
| Luz e sombra injustas | A Exposição é calculada por raio contra a física, não pelos pixels; os cones são desenhados a partir do mesmo cálculo |
| Correntes laterais (câmera girando) custam caro | Hoje a física do Daymon usa gravidade só para baixo (um número, não um vetor). A Inversão só troca o sinal e é barata; as Correntes pedem passar para um vetor de gravidade, numa etapa isolada. **Plano B:** só a Inversão, sem Correntes, e o Salão Torto vira uma sala de inversões |
| Seletor de Dobra depende do Yeti | O Yeti já existe no `player.gd`. Sem ele, o ciclo do Ato I fica com 3 formas (Lince → Espectro → Autômato → Lince) e a dobra de Nivária usa o Autômato |
| Nivária ainda não está pronta | O atalho de depuração da etapa 1. Nada em `dev/neve-fase` é tocado |
| Fase longa demais | Umbra ~25–30 min; final ~12–15 min. Cada ato do chefe é ponto de retorno |

---

## 13. Arte: o que vai para o diretor de arte

Prefixos novos, sem colisão com os do `STATUS.md`: **UM** (Umbra), **EC** (Eco final), **CC** (Câmara Central). Os prompts completos saem do gerador (`python3 tools/gen_pedidos_umbra_final.py`), no formato dos pedidos GL.

| Lote | Peças | Começa quando |
| --- | --- | --- |
| **1. Fichas** | UM00 prancha de Umbra · UM01 ficha do Espectro · UM02 ficha dos inimigos · UM03 ficha do Eco final (base + 4 formas + colosso) · UM04 prancha de objetos, perigos e coletáveis · UM05 prancha da Câmara Central | UM00 já; UM04, UM05 e UM01 depois da UM00; UM02 e UM03 depois da UM01 |
| **2. Produção de Umbra** | Espectro (UM10–UM14), inimigos (UM30–UM32), cenário (UM50–UM63), objetos (UM70–UM72), glifo e ícone (UM90) | a ficha correspondente aprovada |
| **3. Final** | Eco (EC100–EC107), Câmara Central (CC50–CC55), Daymon das cenas (CC60), cenas-chave (CC70–CC72) | UM03 e UM05 aprovadas |

Como nas fases anteriores, os prompts de produção pedem as **âncoras, cotas e cores medidas nas fichas aprovadas**: as folhas não podem herdar erros de fichas que ainda não existem.

---

## 14. Decisões

| # | Decisão | Recomendação |
| --- | --- | --- |
Em 30/11/2026 o João deu liberdade ao Claude para decidir. Ficaram as recomendações, com um ajuste de controle (Eclipse no F).

| # | Decisão | Decidido |
| --- | --- | --- |
| D09 | Visual do Espectro | **Manto com capuz, sem pernas**, azul-noite, faixas ciano como costuras (3.1), para não se confundir com o Eco |
| D10 | Estrutura | **Umbra (fragmento 4) + Câmara Central como a fase final contínua**, liberada só com os quatro fragmentos. Enquanto Nivária não liga a campanha, o menu tem a **Prévia: Umbra** (não lê nem grava o save) |
| D11 | Seletor de Dobra na luta final | **Sim, com as cinco formas**. É o "cinco jogos em um" do GDD virando mecânica |
| D12 | Desfecho | **O Eco é a cópia de Daymon do espelho neural; Daymon o reabsorve no traje** (o GDD diz que Daymon "inverte a máquina e fecha os portais"; isso continua igual, só ganha o motivo) |
| D13 | Cor do Eco no final | **Rachadura magenta #C04BFF** depois que ele absorve os fragmentos, para o jogador (ciano) nunca confundir os dois no Ato I |
| D14 | Pontos de retorno no chefe | **Um por ato** (morrer no Ato III recomeça no Ato III) |
