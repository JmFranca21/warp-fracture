# UM60 — Pontes de Sombra

**Estado** · Entregue. João Marcelo aprovou explicitamente a UM60 em 03/12/2026.

**Referências** · UM04 aprovada, UM00, DA-01 a DA-04, roteiro de Umbra e prévia do Jardim de Faróis na `dev/fase-final`.

## Arquivos

| Arquivo | Formato | Uso |
|---|---|---|
| `UM60_ponte.png` | 768 × 264 px · PNG RGBA | Atlas 8 × 3 com células de 96 × 88 px. São 16 quadros ativos e oito posições transparentes reservadas na terceira fileira. |
| `UM60_cena.png` | 1.920 × 1.080 px · PNG RGB | Captura no Godot, passagem do farol com gabarito da colisão, leitura em cinza e teste sobre a faixa crítica da UM00. |

## Grade, escala e âncoras

A ficha UM04 fixa a célula em **24 × 22 px de jogo**. O atlas usa **4×**, e a projeção uniforme é **0,25×**. Origem do atlas no canto superior esquerdo, com x para a direita e y para baixo. Cada quadro tem pivô local **(48, 0)** e linha de apoio em **y = 0**. A posição do arquivo é o canto da célula somado a (48, 0). Na escala de jogo, a âncora do centro do topo é (12, 0).

As marcas (108, 494), (276, 494) e (446, 513) da ficha UM04 referem-se aos recortes agrupados da prancha. A UM60 mantém o topo fixo também no estado iluminado. A diferença da marca iluminada na ficha representa a trama aparente abaixo do apoio, que desapareceu. Nenhum quadro altera a cota de colisão.

| Coluna | Linha 1 · y = 0 | Linha 2 · y = 88 | Linha 3 · y = 176 |
|---:|---|---|---|
| 1 · x = 0 | Sólida | Formar 3 | Reservada |
| 2 · x = 96 | Sólida · variação | Formar 4 | Reservada |
| 3 · x = 192 | Aviso · forte | Abrir 1 | Reservada |
| 4 · x = 288 | Aviso · contido | Abrir 2 | Reservada |
| 5 · x = 384 | Iluminada A | Abrir 3 | Reservada |
| 6 · x = 480 | Iluminada B | Abrir 4 | Reservada |
| 7 · x = 576 | Formar 1 | Ponta esquerda | Reservada |
| 8 · x = 672 | Formar 2 | Ponta direita | Reservada |

Use a matriz em ordem de leitura. A variação sólida mantém a mesma união. O aviso alterna forte e contido durante a janela de 0,25 s anterior à chegada da luz. O apoio continua visível nesse estado. A abertura inicia junto à desativação da colisão e usa quatro quadros sem filete. Os dois estados iluminados mantêm somente a trama residual. A formação começa junto à reativação da colisão e restabelece o filete no primeiro quadro, enquanto o corpo de tecido se recompõe. As pontas fecham os extremos externos, com uma face de união cada.

## Paleta

| Componente | Base aprovada / derivação | Aplicação |
|---|---|---|
| Corpo | `#1C1538` | Faixa de tecido escura. |
| Trama | `#3B2B70` | Fibras cruzadas. |
| Apoio | `#B98CFF` | Filete contínuo nas células que sustentam, inclusive em aviso e formação. |
| Pulso | `#7456A4` | Variante de valor sobre a trama nas células em aviso. |
| Estado iluminado | Trama violeta com alfa baixo | Corpo e filete cedem lugar à trama residual. A luz dourada vem do feixe do farol em jogo. |

As misturas de sombra e antialias conservam as três amostras funcionais exatas no PNG. A borda externa das pontas é suavizada.

## Aferição DA-02 e DA-03

| Régua | Meta | Resultado |
|---|---|---|
| R1 · Escala | 24 × 22 px a 0,25× e topo registrado. | Atlas a 4×, dimensões da UM04. Espectro de 77 px na captura a 1,1× de zoom, equivalente a Daymon de cerca de 91 px. |
| R3 / R9 · Contorno | Traço frio quando aplicado. | Traço escuro de contorno ausente. O filete violeta é sinal de apoio, com 2 px de espessura nominal em jogo. |
| R4 · Tons | 2–3 planos dominantes no material. | Corpo, trama e filete. As variantes usam alfa e modulação de valor. |
| R5 · Saturação | S médio 0,20–0,55, até 10% da área sólida acima de 0,80. | S médio 0,451–0,546 nas áreas com alfa ≥ 128. Área acima de 0,80 de 0,0%. Os quadros sem área sólida ficam fora desse cálculo. |
| R6 / C2 · Valores | Luma jogável ≤ 0,20. Diferença ≥ 0,10 em ao menos ⅔ do contorno do avatar. | Luma jogável entre 0,074–0,075. Contorno legível de 85,6%–100,0% no Godot e 99,4% sobre a UM00. |
| R7 · Foco | Perigo dos inimigos em vermelho. | Não se aplica à ponte. A luz de risco aparece no farol. |
| R8 / C7 · Cor | Apoio e luz de risco com sinais próprios. | Violeta contínuo só nas células com colisão. Luz dourada vem do feixe da cena. |
| R10 · Construção | Trama em massas legíveis. | Faixa de tecido trançada, com recortes claros na redução a 24 px. |
| R11 / C5 · Montagem | Emendas, colisão e estados distinguíveis em cinza. | Junções compatíveis com diferença máxima de 0/255 no atlas e 1/255 a 0,25×. Forma de colisão conferida nas quatro capturas. |

### Encaixe e leitura

- **Emendas.** Comparação RGBA de última coluna contra primeira coluna. A diferença máxima entre sólida, variação, avisos e faces internas das pontas é 0/255 no atlas e 1/255 em escala de jogo. As duas variantes iluminadas têm 0/255 no atlas e 0/255 em escala de jogo. A linha de apoio mantém continuidade durante a formação. A interrupção aparece onde o estado deixa de sustentar.
- **Cinza.** Na faixa crítica, o filete sólido mede Y′ 0,596 nos dois pixels de cima, contra 0,168 no quadro iluminado. O aviso forte tem Y′ médio de 0,223 na célula composta. A área com alfa ≥ 128 da célula sólida é 67,8%. As duas variantes iluminadas têm 0,0% nessa faixa de alfa. A ficha UM04 demonstra 62,7% na sólida em seu recorte de prancha. A cota aprovada de 24 × 22 px foi preservada, e a ocupação final foi medida na célula do atlas.
- **Ciclo.** O aviso alterna dois valores com o mesmo pivô e a mesma borda. Formação e abertura são sequências de passagem. A perda do filete sinaliza a retirada de colisão desde o primeiro quadro de abertura.

### Ensaio no Godot

Foram amostrados **420 passos** ao longo de um período do farol pendular. O ensaio usou os cálculos de luz e aviso da cena, com o atlas aplicado numa cópia local. A comparação da arte com as formas de colisão foi feita nos quatro instantes capturados. O gabarito da prancha marca em violeta o apoio, em lilás claro o aviso e em cinza a ausência de colisão. Capturas em 1.280 × 720 px, HUD oculto.

| Tempo do farol (s) | Aviso | Iluminadas | Y′ da região jogável | Contorno legível | ΔY′ médio |
|---:|---:|---:|---:|---:|---:|
| 0,199 | 4 | 4 | 0,074 | 100,0% | 0,321 |
| 0,319 | 4 | 4 | 0,074 | 100,0% | 0,321 |
| 0,439 | 5 | 4 | 0,074 | 100,0% | 0,321 |
| 0,559 | 4 | 4 | 0,075 | 85,6% | 0,284 |

Y′ calculada com 0,2126 R′ + 0,7152 G′ + 0,0722 B′. O recorte jogável cobre y = 130–689 sem avatar. A leitura do contorno usa uma janela de 9 px e o sprite isolado. A faixa crítica de menor contraste da UM00 é o recorte do Coração.

## Aprovação e pendências

A UM60 foi aprovada por João Marcelo em 03/12/2026. A montagem foi verificada no trecho de 700 px do Jardim de Faróis. Essa medida deixa 29 células completas e uma célula final de 4 px, recortada na prova. Para aplicar a ponta direita completa em jogo, o trecho precisa usar um comprimento múltiplo de 24 px. O atlas tem a ponta direita completa e a demonstração em cinza mostra seu encaixe. A distribuição nas demais pontes e o ajuste da extensão final ficam para a integração.

## SHA-256

| Arquivo | SHA-256 |
|---|---|
| `UM60_ponte.png` | `cb9ef5d9ad4203e94ca5f2006123757fa57a95ad44eb159452ed7c784f7a5aac` |
| `UM60_cena.png` | `03f8691c473c53a071b2e3ce944770758a4ad305c0a763d7d12b4ea90190608e` |
