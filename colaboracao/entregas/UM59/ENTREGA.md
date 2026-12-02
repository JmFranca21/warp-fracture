# UM59 — Efeitos de ambiente de Umbra

**Estado** · Aprovada por João Marcelo em 02/12/2026.

**Referências** · UM00 aprovada em 01/12/2026, DA-01 a DA-04, roteiro da Fase 4 e prévia do Godot na `dev/fase-final`. A prova usa peças de cenário dos lotes anteriores e a pose de espera do Espectro da UM10.

## Arquivos

| Arquivo | Formato | Uso |
|---|---|---|
| `UM59_ambiente.png` | 1.024 × 1.024 px · PNG RGBA | Atlas de 4 × 4 células de 256 × 256 px, com 16 quadros. |
| `UM59_cena.png` | 1.920 × 1.080 px · PNG RGB | Prancha de revisão com as quatro zonas no Godot, a faixa crítica da UM00, os 16 quadros e as referências de Hélix e Verdâmia. |

O atlas tem margens transparentes. Os efeitos preservam sua silhueta, sem texto, sombra projetada ou cor de perigo. A cabeça da poeira aponta para cima, com cauda curta abaixo. A névoa usa a transparência suave reservada à atmosfera pela DA-04.

## Quadros, escala e pivô

Origem no canto superior esquerdo do atlas. Em cada célula, o pivô fica no **centro local (128, 128)**. Na escala de jogo, o fator uniforme do atlas é **0,5×**, com centro (64, 64). A linha e a coluna começam em zero para o recorte. Para o centro absoluto do quadro, some (128, 128) ao canto.

| Linha | Efeito | Quadros em ordem de leitura | Retângulos no atlas | Maior dimensão visível a 0,5× |
|---:|---|---|---|---:|
| 1 | Poeira ascendente | Contida, sobe a intensidade, pico, recua | x = 0 / 256 / 512 / 768 · y = 0 | 24,5–26,0 px |
| 2 | Fio de fratura | Apagado, acende, pulso, diminui | x = 0 / 256 / 512 / 768 · y = 256 | 37,0–38,5 px |
| 3 | Névoa lenta | Contida, ganha corpo, pico, suaviza | x = 0 / 256 / 512 / 768 · y = 512 | 32,5–36,0 px |
| 4 | Faísca parada | Variantes A, B, C e D para manter congeladas | x = 0 / 256 / 512 / 768 · y = 768 | 26,5–27,0 px |

A dimensão foi medida no suporte com alfa ≥ 16/255. As 16 células têm **pelo menos 88 px de margem transparente** pelo alfa completo. As formas conservam o registro de centro. Pequenas variações na caixa visível vêm da opacidade do efeito. A UM00 fixa D em 400 px, Daymon em 91 px para a prova e a direção ascendente da poeira. A prancha aprovada não cota a máscara de partículas. Dimensões e pontos do atlas vêm do pedido e foram aferidos nos pixels do novo PNG.

### Montagem sugerida para o código

- **Poeira.** Repetir os quadros 1 → 2 → 3 → 4 → 1. A subida da amostra é de 18,5 px/s. O emissor esmaece na entrada e na saída, faz a troca de posição com alfa zero e preserva a direção de subida mesmo na região invertida.
- **Fio.** Repetir 1 → 2 → 3 → 4 → 1 com fase independente por instância. A prova usa 4 quadros/s. O pulso é suave e não requer luz no cenário.
- **Névoa.** Repetir 1 → 2 → 3 → 4 → 1 a 2 quadros/s na prova. O emissor faz uma deriva lenta de até 13 px em torno da posição, com transparência baixa.
- **Faísca do Instante.** Selecionar uma das quatro variantes e reter a mesma imagem e posição para cada instância congelada. Os quatro quadros são variantes de intensidade. A prova mantém a variante e o centro fixos dentro do enquadramento. Na integração, a instância deve ser ancorada à sala.

A prova usa no máximo duas famílias simultâneas em cada zona. A Margem e o Coração usam poeira e névoa. O Jardim usa poeira e fios. O Instante usa fios e faíscas. Os apoios e as fontes de risco mantêm as cores da UM00.

## Paleta

| Efeito | Bases de cor | Aplicação |
|---|---|---|
| Poeira ascendente | `#372E4C` · `#79659A` · `#B39CCD` | Recorte lilás contido na cabeça e corpo frio. |
| Fio de fratura | `#30264D` · `#6D4D9C` · `#9D6BFF` | Família funcional violeta com transparência. |
| Névoa lenta | `#151323` · `#2A1B4D` · `#625D7A` | Violeta do vazio com núcleo pouco saturado e franjas de alfa. |
| Faísca parada | `#3A4A5E` · `#5B6B80` · `#9FD8FF` | Aço congelado e fio azul gelo da UM00. |

A amostra exata da UM00 `#9D6BFF` aparece na família de fratura e o recorte `#9FD8FF` na faísca parada. `#2A1B4D` ancora a névoa. As demais amostras são misturas da família fria. A cena conserva o dourado `#FFE9A8` e `#FFD27A` como sinais exclusivos das fontes de dano da fase.

## Aferição DA-02 e DA-03

| Régua | Meta | Resultado |
|---|---|---|
| R1 · Escala | 8–40 px de jogo a 0,5× uniforme. | As caixas de alfa visível medem 24,5–38,5 px em jogo. O Espectro mede 77 px nas capturas. |
| R2 · Forma | Espectro legível no contexto. | Os efeitos ficam espaçados. Cada família tem uma silhueta própria. |
| R3 / R9 · Contorno | Arestas frias quando houver traço. | Arestas suavizadas. Os corpos têm 0% de traço escuro dedicado. |
| R4 · Tons | 2–3 planos dominantes por material. | Três bases por efeito. A névoa usa uma transição ampla de alfa. |
| R5 · Saturação | S médio 0,20–0,55. Até 10% acima de 0,80. | S médio ponderado pelo alfa 0,347–0,526 por quadro e área S > 0,80 de 0,0%. |
| R6 / C2 · Valores | Luma jogável ≤ 0,20. Pelo menos ⅔ do contorno do Espectro com diferença ≥ 0,10. | Y′ de 0,088–0,115 e contorno de 80,4%–99,4% nos 16 instantes do Godot. |
| R7 · Foco | Sinal de ataque de inimigo. | Inaplicável aos efeitos de ambiente. |
| R8 / C7 · Cor | Hierarquia de apoio, dano, energia e cenário. | Os efeitos usam violeta atmosférico e azul-aço. |
| R10 · Construção | Gestos claros, acabamento limpo. | Poeira com cauda, fio bifurcado, névoa baixa e faísca de aço com duas pontas. |
| R11 / C1 · Montagem | Pivôs estáveis, sequência sem salto na volta e leitura no jogo. | Grade, pivôs e transições conferidos. A faísca mantém a mesma variante. |
| C3 · Estrutura | Bordas 0,04–0,11. Área lisa até 60%. | A prova mantém a leitura da cena. As vistas do Jardim e do Coração seguem abaixo da meta de bordas na montagem provisória. |

### Ensaio no Godot

Capturas de 1.280 × 720 px em Godot 4.7.2 com zoom 1,1 e HUD oculto. Y′ sRGB usa pesos 0,2126 / 0,7152 / 0,0722. A faixa jogável foi medida em y = 130–689 sem avatar. O contorno usa o Espectro isolado e janelas de 9 px do procedimento do projeto. Para cada zona, foram capturados quatro instantes de 0,50 a 1,25 s e comparados com a mesma cena sem UM59.

| Zona | Y′ jogável | Contorno legível | ΔY′ médio | Bordas com UM59 | Bordas sem primeiro plano | Área lisa |
|---|---:|---:|---:|---:|---:|---:|
| Margem do Vazio | 0,102–0,103 | 99,4% | 0,345 | 0,0424 | 0,0426 | 51,4% |
| Jardim de Faróis | 0,088 | 99,4% | 0,350 | 0,0313 | 0,0310 | 54,4% |
| O Instante | 0,115 | 80,4% | 0,311 | 0,0459 | 0,0454 | 36,4% |
| Coração de Umbra | 0,094 | 97,2% | 0,301 | 0,0330 | 0,0323 | 67,1% |

No teste da UM00, os quatro motivos foram compostos à escala de 0,5× sobre a faixa de menor contraste. A névoa foi o elemento mais discreto, com diferença média de luma de 0,015 na região coberta. O Espectro ao lado dos efeitos manteve **97,8%** do contorno legível.

Nos 16 instantes de Godot, a diferença de luma ≥ 0,012 entre os quadros com e sem efeitos atingiu 315–556 pixels da tela por amostra. A comparação registrou até 0 pixels afetados da máscara do Espectro, 0 dos apoios violeta e 0 das fontes douradas detectadas por cor. A trajetória uniforme da poeira e o quadro fixo da faísca foram verificados no código da prova. As mudanças de alfa no fechamento dos ciclos seguem as transições dos demais quadros.

## Aprovação e pendências

Aprovação explícita de João Marcelo recebida em 02/12/2026. O encaixe de emissores por sala e o vínculo da faísca ao ponto do mundo ficam para a integração. Os ensaios medem as vistas da prancha, com a câmera travada. A distribuição final ao longo do percurso completo e a densidade de bordas no Jardim e no Coração ficam pendentes. A área lisa no recorte do Coração também passa da referência de 60%.

Entrega registrada em `colaboracao/STATUS.md`.

## SHA-256

| Arquivo | SHA-256 |
|---|---|
| `UM59_ambiente.png` | `a21a637484e4adbf47c233524fb5cbefa2b68f11d5dd150c97648a0ac79a942f` |
| `UM59_cena.png` | `0b451e3e4f9b222493085ea98fefbd99fed98e173f4f626e4be096c560371d55` |
