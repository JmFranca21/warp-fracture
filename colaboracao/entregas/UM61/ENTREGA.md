# UM61 — Destroços do Instante

**Estado** · Entregue. João Marcelo aprovou explicitamente a UM61 em 03/12/2026.

**Referências** · DA-01 a DA-04, UM00 e UM04 aprovadas, fundo UM53, assets oficiais do Hélix, roteiro de Umbra e prévia da `dev/fase-final`.

## Arquivos

| Arquivo | Formato | Uso |
|---|---|---|
| `UM61_destrocos.png` | PNG RGBA de 3.840 × 1.600 px | Atlas 3 × 5. Células de 1.280 × 320 px a 4×. Doze quadros de plataformas, um módulo de rastro e duas células transparentes. |
| `UM61_comparacao.png` | PNG RGB de 1.920 × 1.440 px | Apoios e dois estados na faixa crítica da UM00. Bancada em resolução de produção, Daymon a 400 px, ficha UM04 e referência de Verdâmia. |
| `UM61_cena.png` | PNG RGB de 2.560 × 1.624 px | Quatro painéis de 1.280 × 720 px. Sala do Relógio parada e avançando, Laboratório Hélix e Verdâmia. |

## Quadros, cotas e âncoras

Origem no canto superior esquerdo da célula. O topo jogável é horizontal em **y = 32**. O ponto de apoio, no centro dessa linha, é sempre **(640, 32)** e equivale a **(160, 8)** no quadro projetado. Os intervalos da linha de apoio usam `[início, fim)`. O centro indicado é o centro geométrico da caixa do corpo. As marcas da ficha UM04 indicam o apoio na prancha e são reproduzidas funcionalmente no atlas. A posição absoluta é o canto da célula mais a coordenada local.

| Peça | Jogo (px) | Apoio na UM04 | Linha de apoio no quadro | Centro local (px) | Canto parado | Canto em movimento |
|---|---:|---:|---:|---:|---:|---:|
| Bancada | 160 × 55 | (991, 479) | x = [320, 960) | (640, 142) | (0, 0) | (0, 320) |
| Painel de parede | 155 × 57 | (1193, 479) | x = [330, 950) | (640, 146) | (1280, 0) | (1280, 320) |
| Monitor | 108 × 50 | (1396, 480) | x = [424, 856) | (640, 132) | (2560, 0) | (2560, 320) |
| Tubo | 90 × 24 | (989, 592) | x = [460, 820) | (640, 80) | (0, 640) | (0, 960) |
| Porta de emergência | 165 × 60 | (1191, 592) | x = [310, 970) | (640, 152) | (1280, 640) | (1280, 960) |
| Laje de piso | 300 × 60 | (1396, 592) | x = [40, 1240) | (640, 152) | (2560, 640) | (2560, 960) |

| Célula | Canto no atlas | Pivô local | Uso |
|---|---:|---:|---|
| Rastro | (0, 1.280) | (640, 160) | Eixo horizontal em y = 160. Alinhe ao centro do corpo e gire pelo vetor da trajetória. Pode ser alongado no eixo local x ou repetido com período de 1.280 px do atlas. Recorte antes de repetir. |
| Reservas | (1.280, 1.280) e (2.560, 1.280) | — | Transparentes. |

### Montagem

- Projete cada célula a 0,25× nos dois eixos. Se a posição do nó for o canto superior esquerdo da colisão, o canto da textura fica em `(largura_da_peça / 2 − 160, −8)` relativo ao nó.
- Mantenha a peça horizontal e vincule a colisão ao corpo móvel. Use o quadro em movimento quando `abs(t_atual − t_anterior) > 0,0001` e o quadro parado quando o tempo estiver constante. São estados, sem sequência de animação em loop.
- O rastro usa a direção de `p1 − p0`. Na prova, acompanha o sentido inverso durante o retrocesso. A textura e a colisão do corpo permanecem horizontais. O rastro tem transparência própria e não participa de colisão ou da máscara de luz.
- A UM04 fixa o intervalo do grupo, de 90 × 24 a 300 × 60 px de jogo. As cotas individuais e o registro de 32 px da folha foram definidos nesta produção. O tubo ocupa o mínimo e a laje o máximo. A laje amplia o motivo de vigas da ficha para alcançar a largura aprovada na mesma altura.

## Paleta por material

| Material ou função | Bases | Aplicação |
|---|---|---|
| Aço do Hélix | `#253045`, `#3A4A5E`, `#5B6B80` | Sombra, face principal e bisel. |
| Vidro apagado e ferragens | `#1D2A3C`, `#738399` | Cavidades, tela e pequenos pontos de união. |
| Apoio de Umbra | `#B98CFF` | Filete superior contínuo de 6 px no atlas, 1,5 px em jogo. |
| Bisel congelado | `#9FD8FF`, `#77A4C5` | Azul-gelo da UM04 encostado no filete violeta. O quadro em movimento amplia a faixa com o azul-gelo. |
| Rastro | `#5B6B80`, `#9FD8FF` | Interpolação azul-aço com alfa baixo. O brilho fica confinado aos filamentos. |

A UM04 descreve a face jogável com filete azul-gelo. A UM00 reserva `#B98CFF` para os apoios de Umbra. A face usa o violeta na linha de contato e preserva `#9FD8FF` no bisel logo abaixo. O dourado visto na cena pertence aos elementos ativos do jogo.

## Aferição DA-02 e DA-03

| Régua | Meta | Resultado |
|---|---|---|
| R1 · Escala | 90 × 24 a 300 × 60 px. Redução uniforme. | Dimensões medidas na máscara com alfa ≥ 128. Projeção a 0,25× no Godot. |
| R2 / R11 · Leitura | Distinguir as seis peças a ~91 px de Daymon. | Pés da bancada, painel embutido, vidro rachado, flanges do tubo, batente duplo e aberturas da laje se leem no ensaio. |
| R3 / R9 · Contorno | Contorno frio e fino quando aplicado. | 0% de traço externo dedicado. Cores escuras são planos de material. Espessura de traço inaplicável. |
| R4 · Tons e cores | 2–3 tons principais no material dominante, até 12 cores efetivas. | Três planos dominantes no aço. Oito bases no corpo, incluindo vidro, bisel e apoio. Antialias e misturas do recorte excluídos da contagem. |
| R5 · Saturação | S médio de 0,20 a 0,55. Área com S > 0,80 em até 10%. | S médio de 0,336 a 0,381 e pico de 0,0% da área sólida acima de 0,80. HSV, alfa ≥ 128. |
| R6 / C2 · Fundo | Luma jogável ≤ 0,20. | Y′ de 0,138 a 0,142 nas quatro capturas. |
| R6 · Contraste | ΔY′ ≥ 0,10 em ≥ ⅔ do contorno. | Espectro no Godot de 94,3% a 100,0%. Destroços na faixa crítica da UM00 de 76,7% a 96,3%. |
| R7 · Foco | Região focal vermelha para inimigos. | Inaplicável às plataformas. |
| R8 · Paleta | Apoio, aço, recorte e perigo com funções fixas. | Violeta no topo jogável e azul-gelo no bisel. Vidro apagado. |
| R10 · Construção | Planos grandes e incidência única. | Luz superior, concentrada no topo. Dano e desgaste restritos às quinas, juntas quebradas e vidro do monitor. |
| R11 / C5 · Montagem | Pivô invariável e colisor alinhado nos estados. | Os dois estados compartilham 100% da máscara alfa. Rastro unido com diferença máxima de 0/255 no PNG e 0/255 a 0,25×. |

### Prova em jogo

As capturas usam uma cópia local da Sala do Relógio com o pano da UM53 e as seis plataformas nas cotas do atlas. O Relógio recebeu 24 passos de avanço e 24 de retrocesso. O teste do Ponteiro recebeu 12 passos com E pressionado e 12 após soltar E. As posições dos corpos conferiram com a trajetória. A colisão em cada captura usou o topo do corpo e as mesmas cotas da arte a 0,25×. O Espectro ficou com 77–78 px na câmera do ensaio, equivalente a Daymon a cerca de 91 px.

| Ensaio no Godot | t | Y′ jogável | Perímetro do Espectro com ΔY′ ≥ 0,10 |
|---|---:|---:|---:|
| Parado | 0,40 | 0,142 | 95,3% |
| Avanço | 0,58 | 0,142 | 94,3% |
| Retrocesso | 0,40 | 0,140 | 100,0% |
| Parada no retorno | 0,40 | 0,138 | 100,0% |

| Plataforma na faixa crítica da UM00 | Parada | Em movimento |
|---|---:|---:|
| Bancada | 76,7% | 76,7% |
| Painel de parede | 81,0% | 81,0% |
| Monitor | 93,7% | 93,7% |
| Tubo | 82,4% | 82,9% |
| Porta de emergência | 96,3% | 96,3% |
| Laje de piso | 77,8% | 77,8% |

Y′ usa 0,2126 R′ + 0,7152 G′ + 0,0722 B′. O fundo jogável no Godot foi medido de y = 130 a 689, com HUD oculto e sem avatar. O perímetro usa janelas de 9 px nas máscaras. Na faixa do Coração, foram ensaiadas duas posições para cada estado e reportado o pior caso. Luma média dos três primeiros pixels de altura do apoio de 0,667 a 0,671 parado e 0,715 a 0,717 em movimento.

## Aprovação e pendências

João Marcelo aprovou a entrega em 03/12/2026. A prévia da fase ainda usa cotas provisórias em algumas trajetórias, inclusive 110 × 24 px para os corpos originais na Sala do Relógio. O ensaio reconfigurou essa sala em uma cópia local com as cotas do atlas. O ajuste das trajetórias e colisões definitivas fica para a integração. A prova do Ponteiro validou avanço e retrocesso pela trajetória existente, com o colisor provisório da sala do Ponteiro. O código da prova não faz parte da entrega de arte.

## SHA-256

| Arquivo | SHA-256 |
|---|---|
| `UM61_cena.png` | `1bac10e773cf45d0c57abd08f943e34d51757e32ade1681730ea53bef2b4da76` |
| `UM61_comparacao.png` | `0bea1700d85f9556d775edd3eec241cf59d6b120c0aed29187bf0e60c329f212` |
| `UM61_destrocos.png` | `82ffca2a68e202963f82397077cca2e4e313a719ff7c582d043579a6a1e68bec` |
