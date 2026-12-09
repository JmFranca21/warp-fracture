# UM63 — Membrana de fratura

**Estado** · Entregue. João Marcelo aprovou explicitamente a publicação em 03/12/2026.

**Base** · `dev/fase-final`, revisão `8238677`. DA-01 a DA-04. UM00 e UM04 aprovadas, UM10 para a escala do Espectro e UM32 para a referência ao rasgo da Enguia do Vazio.

A UM63 entrega a trama translúcida atravessada pelo Espectro. O título do pedido também menciona o Rasgo. A animação desse elemento está em `colaboracao/entregas/UM32/UM32_rasgo.png`, no conjunto aprovado da Enguia do Vazio.

## Arquivos

| Arquivo | Formato | Conteúdo |
|---|---|---|
| `UM63_membrana.png` | PNG RGBA, 576 × 768 px | 12 células de 96 × 384 px em 6 colunas × 2 linhas. |
| `UM63_comparacao.png` | PNG RGB, 1.920 × 1.620 px | Folha anotada, UM04, Daymon na escala de ficha e montagem na escala do Espectro sobre a UM00. |
| `UM63_cena.png` | PNG RGB, 1.920 × 1.202 px | Capturas nativas da Margem do Vazio com bloqueio, passagem, ondulação e instância horizontal. |

## Cotas, encaixes e quadros

A UM04 fixa os segmentos em **24 × 96 px de jogo**, a **0,25×** uniforme a partir do atlas. As marcas de exemplo na prancha são **(625, 494)** para a pose parada e **(790, 494)** para a ondulação. Ambas representam o centro do módulo. Na UM63, o centro local de toda célula é **(48, 192)**, correspondente a **(12, 48)** em jogo. A montagem horizontal gira pela mesma âncora, em 90°, com caixa visível de 96 × 24 px.

| Tipo | Âncora ou união local | Uso |
|---|---|---|
| Centro do módulo | (48, 192) | Pivô de renderização e alinhamento com o centro do trecho correspondente. |
| União superior | (48, 0) | Estado central e ponta inferior. |
| União inferior | (48, 384) | Estado central e ponta superior. |
| Ponta superior | Primeira linha pintada em y = 15 | Encerra a trama no início da pilha vertical. |
| Ponta inferior | Última linha pintada em y = 368 | Encerra a trama no fim da pilha vertical. |

As uniões são intencionais nos limites superior e inferior do quadro. A margem lateral mínima é de **8 px** no atlas. A caixa de 24 × 96 define a largura lógica da passagem. A trama pintada é mais estreita e permanece dentro dela mesmo no pico da onda.

| Quadro | Estado | Origem absoluta da célula | Caixa alfa local, fim exclusivo |
|---:|---|---:|---|
| 1 | Repouso 1 | (0, 0) | (21, 0) a (75, 384) |
| 2 | Repouso 2 | (96, 0) | (19, 0) a (74, 384) |
| 3 | Repouso 3 | (192, 0) | (20, 0) a (75, 384) |
| 4 | Repouso 4 | (288, 0) | (22, 0) a (76, 384) |
| 5 | Ondulação 1 · início | (384, 0) | (23, 0) a (77, 384) |
| 6 | Ondulação 2 · cresce | (480, 0) | (23, 0) a (84, 384) |
| 7 | Ondulação 3 · pico | (0, 384) | (23, 0) a (88, 384) |
| 8 | Ondulação 4 · recua | (96, 384) | (23, 0) a (82, 384) |
| 9 | Ondulação 5 · retorno | (192, 384) | (18, 0) a (73, 384) |
| 10 | Ondulação 6 · retorno contido | (288, 384) | (21, 0) a (73, 384) |
| 11 | Ponta superior | (384, 384) | (23, 15) a (73, 384) |
| 12 | Ponta inferior | (480, 384) | (23, 0) a (73, 369) |

Use 8 quadros/s no repouso em ciclo. A ondulação tem 6 quadros a 15 quadros/s, com duração de 0,4 s. Toque uma vez a partir da passagem e retome o repouso. As pontas são quadros fixos e aceitam todos os dez quadros centrais nas uniões. Mantenha a colisão centralizada e sincronize a fase visual entre trechos contíguos durante o Atravessar. Use recorte de regiões do atlas para manter a filtragem dentro de cada célula.

## Paleta por material

| Material ou função | Cor | Aplicação |
|---|---|---|
| Trama de fratura | `#8B5CF6` | Base violeta translúcida, conforme UM00 e UM04. |
| Plano da fita voltado para a luz | Mistura da base com `#B59BFA` | Variação fria e local da própria fibra. |
| Vazios entre as tiras | Alfa 0 | Aberturas na trama. O cenário continua visível através delas. |

## Aferição DA-02 e DA-03

| Régua | Meta | Resultado |
|---|---|---|
| R1 · Escala | Segmento de 24 × 96 px a 4×. | Células de 96 × 384 px, pivô comum e redução uniforme. |
| R3 / R9 · Contorno | Linha fria fina quando aplicada. | 0% de traço externo dedicado. A borda das fibras tem suavização. Espessura de traço inaplicável. |
| R4 · Tons | Trama translúcida de uma família. | Uma base e uma variação de valor para a face iluminada. |
| R5 · Saturação | S médio entre 0,20 e 0,55, área S > 0,80 até 10%. | 0,467–0,485 de S médio nos pixels com alfa ≥ 128, 0% acima de 0,80. |
| R6 · Cena | Y′ do fundo ≤ 0,20. Diferença ≥ 0,10 em ⅔ do contorno do personagem. | Espectro com 93,2% do perímetro no Coração e 77,9% no Jardim. Dados da trama abaixo. |
| R7 · Foco | Foco de ameaça para inimigos. | Inaplicável. Membrana de passagem especial. |
| R8 / R10 · Construção | Paleta de função e planos grandes. | Fitas violetas entrecruzadas, com quatro vãos no módulo central. Nenhum sinal de apoio ou feixe desenhado na textura. |
| R11 · Montagem | Une em ambas as orientações, sem salto na volta do ciclo. | Bordas de união iguais no atlas. Diferença máxima de 3/255 em RGBA pré-multiplicado nos quadros reduzidos separadamente. A variação da máscara no último → primeiro repouso foi 26,3%, contra 24,7%–26,0% nas transições internas. |

| Recorte da UM00 | Y′ de fundo | Pixels da trama com diferença ≥ 0,10, pior montagem |
|---|---:|---:|
| Coração de Umbra | 0,113 | 97,2% |
| Jardim de Faróis | 0,143 | 98,2% |

Y′ usa 0,2126 R′ + 0,7152 G′ + 0,0722 B′. O personagem usa máscara de perímetro com janela de 9 px. A coluna da trama compara a luma no pixel composto e no fundo na mesma posição, para alfa ≥ 70 após redução e nos 20 casos por recorte. O teste de emenda compara as linhas adjacentes de todos os pares com lados compatíveis. A rotação por 90° preserva seus valores.

## Prova de funcionamento e pendências

O teste no Godot usou a membrana vertical da Margem do Vazio. O deslocamento normal parou na camada de colisão 512. O Atravessar liberou a travessia, ativou a ondulação e reativou a máscara ao sair. A montagem horizontal de teste usou três células completas e teve sua colisão verificada por raio na camada 512. A instância vertical da fase tem 300 px e, na prova, termina com 12 px do último módulo recortados junto ao chão. As duas pontas completas constam da folha e aparecem na montagem horizontal.

A aplicação permanente do atlas e da animação nas instâncias da fase fica para a integração. A prova foi feita em cópia local do jogo.

## SHA-256

| Arquivo | SHA-256 |
|---|---|
| `UM63_cena.png` | `8e7a2854ce7b5f587f3e26f381be2892806896136963c4b10c06ea52adbcd2ad` |
| `UM63_comparacao.png` | `56705dc63aad6ac05e3a643a77f618e38aeaa9b633e239d477fcd1ac2089b4fa` |
| `UM63_membrana.png` | `2f8a8a9053400d016e08219ee2d2f501fd774247f6499784ba8de7dca57d46e8` |
