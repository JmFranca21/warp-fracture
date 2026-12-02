# UM58 — Primeiro plano de Umbra

**Estado** · Aprovada por João Marcelo em 02/12/2026.

**Referências** · UM00 aprovada em 01/12/2026, DA-01 a DA-04, roteiro da Fase 4 e arquivos de cenário da `dev/fase-final`. A prova usa o Espectro da UM10 e o terreno UM55 em uma cópia do Godot.

## Arquivos e quadros

| Arquivo | Formato | Conteúdo |
|---|---|---|
| `UM58_primeiro_plano.png` | 3.072 × 2.048 px · RGBA | Seis silhuetas estáticas em grade de 3 colunas × 2 linhas. Cada célula mede 1.024 × 1.024 px. |
| `UM58_cena.png` | 1.920 × 1.080 px · RGB | Prova nas quatro zonas de Umbra, comparação no Godot com Laboratório Hélix e Verdâmia, deslocamento de câmera, catálogo e conferência da faixa crítica da UM00. |

Quatro formas de rocha enquadram Umbra. O farol entra como carcaça quebrada e sem lente, e o destroço do Hélix é uma viga com cabos rompidos. As áreas externas das células são transparentes. As peças são decorativas, sem colisão, sombra projetada ou sinal de apoio.

## Escala e âncoras

D = 400 px no desenho. A projeção uniforme de 0,2275 converte D em 91 px, com o Espectro a 77 px na prova. O maior lado da caixa com alfa ≥ 128 determina o tamanho em D. Todas as peças pousam na mesma base local **(512, 918)**, com o último pixel sólido em y = 917. A origem da célula é o canto superior esquerdo no atlas. Para montar, subtraia o pivô multiplicado por 0,2275 da posição de base no viewport.

| Nº | Silhueta | Origem no atlas | Caixa sólida local L × A | Dimensão em D | Dimensão maior em jogo |
|---:|---|---:|---:|---:|---:|
| 01 | Ponta de ilha em gancho | (0, 0) | 743 × 461 px | 1,857 | 169,0 px |
| 02 | Ponta de ilha bifurcada | (1024, 0) | 806 × 467 px | 2,015 | 183,4 px |
| 03 | Ombro de ilha lascado | (2048, 0) | 883 × 397 px | 2,208 | 200,9 px |
| 04 | Ponta de ilha arqueada | (0, 1024) | 649 × 390 px | 1,623 | 147,6 px |
| 05 | Carcaça de um farol | (1024, 1024) | 451 × 573 px | 1,433 | 130,4 px |
| 06 | Viga rompida do Hélix | (2048, 1024) | 629 × 342 px | 1,573 | 143,1 px |

A margem transparente mínima é de **57 px**. A UM00 fornece o referencial de D e as amostras cromáticas. Ela não cota bases específicas para as seis silhuetas. A grade 3 × 2 e o pivô comum foram definidos para a UM58. A faixa efetivamente produzida é de 1,433–2,208 D, dentro da faixa de 1–3 D do pedido. Peças grandes podem aparecer parcialmente pela borda inferior conforme o enquadramento. O corte da câmera acontece na montagem, enquanto a arte fica inteira dentro das células.

A montagem de teste usa fator de paralaxe horizontal **1,2**. Com zoom 1,1, deslocar a câmera 48 px no mundo desloca o primeiro plano **63,36 px** no viewport, em sentido oposto. As seis peças são estáticas. O movimento vem da câmera e não há quadros em loop.

## Paleta por material

| Material | Hex | Aplicação |
|---|---|---|
| Rocha-vazio e farol | `#07060F`, `#121121`, `#231E39` | Corpo quase preto, plano frio e plano de recorte. Os valores intermediários são atenuações da família de rocha-vazio da UM00 para o primeiro plano. |
| Viga de aço do Hélix | `#07060F`, `#111020`, `#201D34` | Corpo e chanfros sob sombra frontal. A UM00 dá `#3A4A5E` e `#5B6B80` como bases do aço legível em planos mais recuados. |
| Recorte de borda | `#2A1B4D` | Acento fino e direcional sobre as facetas, com suavização. |
| Cores de função | `#B98CFF`, `#FFE9A8`, `#FFD27A` | Reservadas aos apoios e às fontes de luz no jogo. |

## Aferição DA-02 e DA-03

| Régua | Meta | Resultado |
|---|---|---|
| R1 / C4 · Escala | 1–3 D no primeiro plano e projeção uniforme. | Seis peças dentro da faixa. Pivô de base comum. Espectro de 77 px no Godot. |
| R2 · Forma | Leitura do avatar na escala de jogo. | Contorno legível nos quatro recortes de Umbra. |
| R3 / R9 · Contorno | Contorno frio fino quando aplicado. | A silhueta vem da máscara pintada. O recorte direcional violeta acompanha a forma, sem traço externo escuro dedicado. |
| R4 · Tons | Dois ou três planos sólidos por material. | Três planos de sombra e recorte direcional nas bordas. |
| R5 · Saturação | S médio 0,20–0,55. Área com S > 0,80 até 10%. | S médio 0,527–0,543 e área acima de 0,80 de 0,0% por peça. Medição em alfa ≥ 220. |
| R6 / C2 · Valores | Fundo jogável ≤ 0,20 de Y′. Diferença ≥ 0,10 em ⅔ do contorno do avatar. | Y′ jogável 0,088–0,115. Contorno do Espectro entre 80,4%–99,4%. |
| R7 · Foco | Sinal de ataque dos inimigos. | Inaplicável ao cenário. |
| R8 / C7 · Cor | Cores funcionais distintas dos demais planos. | A camada usa azuis e violetas escuros e deixa livres os sinais de apoio e as luzes da cena. |
| R10 · Construção | Planos largos e acabamento de acordo com a DA-04. | Massas compactas. A carcaça do farol e os cabos da viga identificam os dois objetos. |
| R11 / C1 · Montagem | Registro de base, paralaxe e faixa jogável desobstruída. | Seis bases conferidas. Deslocamento de 1,2× verificado no Godot. |
| C3 · Estrutura | Densidade de bordas 0,04–0,11 e área lisa até 60%. | A comparação com e sem primeiro plano está abaixo. A densidade do Jardim e do Coração segue abaixo da meta nas vistas testadas. |

### Montagem no Godot

Godot 4.7.2, 1.280 × 720 px, zoom 1,1, HUD oculto. Y′ usa os pesos 0,2126 / 0,7152 / 0,0722. Na faixa jogável, o recorte y = 130–689 foi medido com a camada visível e o Espectro oculto. O contorno foi aferido com o sprite isolado em janelas de 9 px. A estrutura de cena segue `tools/scene_metrics.py`. Hélix e Verdâmia aparecem à mesma escala visual que Umbra na primeira linha da prancha.

| Zona | Y′ tela | Y′ alto | Y′ jogável | Contorno legível | ΔY′ médio | Bordas com UM58 | Bordas sem UM58 | Área lisa |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| Margem do Vazio | 0,106 | 0,090 | 0,103 | 99,4% | 0,345 | 0,0433 | 0,0435 | 45,4% |
| Jardim de Faróis | 0,088 | 0,070 | 0,088 | 99,4% | 0,350 | 0,0322 | 0,0319 | 50,0% |
| O Instante | 0,113 | 0,105 | 0,115 | 80,4% | 0,311 | 0,0467 | 0,0462 | 34,3% |
| Coração de Umbra | 0,094 | 0,127 | 0,094 | 88,8% | 0,225 | 0,0341 | 0,0334 | 61,8% |

Nas quatro posições iniciais e nas quatro posições após pan de 48 px, a diferença com e sem a UM58 atingiu 0,3%–0,6% da tela, a partir de y = 625. Nessas oito composições, a diferença ficou fora da máscara do Espectro e dos pixels de apoio e fontes douradas identificados por cor. O ensaio cobre o deslocamento testado. A cobertura durante o percurso completo fica para a integração.

Sobre a faixa do Coração da UM00, as seis peças foram conferidas individualmente a 0,2275×. A diferença média de Y′ dentro da área coberta ficou em 0,046–0,118. A viga tem o menor contraste do grupo. A montagem com a camada inferior manteve **98,9%** do contorno legível do Espectro.

## Aprovação e pendências

Aprovação explícita de João Marcelo recebida em 02/12/2026. A montagem nas quatro zonas é uma prova local. A distribuição por trecho e o tratamento da camada nos saltos críticos ficam para a integração. A DA-03 C3 ainda pede mais estrutura nas vistas testadas do Jardim e do Coração. As medidas de leitura e luma jogável acima passaram nas quatro zonas.

Entrega registrada em `colaboracao/STATUS.md`.

## SHA-256

| Arquivo | SHA-256 |
|---|---|
| `UM58_primeiro_plano.png` | `2a8f742db384ca8fd80b0a3fece9dde1519a8c2f109817fef0e58f674adfe22c` |
| `UM58_cena.png` | `28c79121bbfc410ec033af3068535bc94467e9c29ba4ddaa2dd2975d8c74a20b` |
