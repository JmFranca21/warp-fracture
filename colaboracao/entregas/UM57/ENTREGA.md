# UM57 — Moldura de cena de Umbra

**Estado** · Aprovada por João Marcelo em 02/12/2026.

**Referências** · DA-01 a DA-04, UM00 aprovada em 01/12/2026, roteiro da Fase 4 e montagem provisória da `dev/fase-final`. A prova usa terreno UM55, decoração UM56 e pose de espera do Espectro da UM10.

## Arquivos

| Arquivo | Formato | Conteúdo |
|---|---|---|
| `UM57_moldura.png` | 4.096 × 1.536 px · PNG RGBA | 12 peças estáticas, 6 de cima e 6 de baixo. Grade de 4 × 3 células de 1.024 × 512 px, em ordem de leitura. |
| `UM57_cena.png` | 1.920 × 1.080 px · PNG RGB | Quatro capturas de montagem no Godot, teste na faixa da UM00, comparativos do Laboratório Hélix e de Verdâmia e catálogo de pivôs. |

Cada lado tem quatro pontas de ilha e dois fios de fratura. As peças de baixo têm desenho voltado para cima. O teste usa a moldura como camada de câmera, sem colisão e sem rotação ou escala não uniforme. As formas usam planos chapados, bordas suavizadas e transparência. Os fios têm alfa e planos violetas apagados.

## Células, dimensões e borda de montagem

D = 400 px na ficha e 91 px em jogo. O maior lado da caixa sólida de cada peça determina seu tamanho em D na tabela. O fator de projeção no viewport é 0,2275, uniforme nos dois eixos. As datas e a escala da UM00 prevalecem. A ficha UM00 não cota os adereços de moldura, então os pontos abaixo foram medidos nos PNGs de produção.

As coordenadas da célula e do atlas partem do canto superior esquerdo. Em cada peça superior, a borda da tela passa pelo **y local 42**. Em cada peça inferior, passa pelo **y local 470**. Todas usam **x local 512**. Para obter a origem de desenho no viewport, subtraia o pivô multiplicado pela escala da posição de montagem. As marcas visuais da prancha indicam a borda que encosta na tela. O arquivo de produção mantém margem transparente em todas as células.

| Nº | Peça | Borda | Origem da célula | Pivô local | Caixa sólida L × A | D | Dimensão maior em jogo |
|---:|---|---|---:|---:|---:|---:|---:|
| 01 | Ponta fendida | Cima | (0, 0) | (512, 42) | 401 × 401 px | 1,002 | 91,2 px |
| 02 | Ponta oblíqua | Cima | (1024, 0) | (512, 42) | 603 × 339 px | 1,508 | 137,2 px |
| 03 | Ponta bifurcada | Cima | (2048, 0) | (512, 42) | 407 × 401 px | 1,018 | 92,6 px |
| 04 | Ponta curva | Cima | (3072, 0) | (512, 42) | 411 × 402 px | 1,028 | 93,5 px |
| 05 | Fio pendente em curva | Cima | (0, 512) | (512, 42) | 305 × 370 px | 0,925 | 84,2 px |
| 06 | Fio pendente duplo | Cima | (1024, 512) | (512, 42) | 198 × 271 px | 0,677 | 61,7 px |
| 07 | Dentes erguidos | Baixo | (2048, 512) | (512, 470) | 480 × 402 px | 1,200 | 109,2 px |
| 08 | Laje oblíqua | Baixo | (3072, 512) | (512, 470) | 514 × 402 px | 1,285 | 116,9 px |
| 09 | Crista lascada | Baixo | (0, 1024) | (512, 470) | 561 × 402 px | 1,403 | 127,6 px |
| 10 | Espigão fendido | Baixo | (1024, 1024) | (512, 470) | 470 × 401 px | 1,175 | 106,9 px |
| 11 | Fio ascendente em S | Baixo | (2048, 1024) | (512, 470) | 250 × 344 px | 0,860 | 78,3 px |
| 12 | Fio ascendente oblíquo | Baixo | (3072, 1024) | (512, 470) | 168 × 232 px | 0,580 | 52,8 px |

As 12 células têm margem transparente mínima de **39 px**. As poucas franjas de antialias que ficam atrás da linha de montagem saem pela borda do viewport no encaixe. A parte sólida que entra na tela avança no máximo cerca de 92 px. A distribuição horizontal e a intensidade da moldura na prova variam por trecho. A montagem definitiva pode usar as mesmas âncoras para respeitar a câmera e os pontos de perigo.

## Cores por material

| Grupo | Amostras | Aplicação |
|---|---|---|
| Rocha-vazio | `#1A1730`, `#2C2650`, `#4A3F7A` (UM00) | Três planos de referência. O acabamento reduz luma e saturação como camada frontal escura. |
| Fios | `#30244C`, `#44306F`, `#6D4D9F` | Derivações escuras da família `#9D6BFF` da UM00. Alfa máximo de 84%. |
| Vazio e apoios | `#07060F` / `#120E24` / `#2A1B4D` e `#B98CFF` (UM00) | O vazio vem do cenário. O violeta de apoio fica nas superfícies pousáveis do jogo. |
| Luz de risco | `#FFE9A8` e `#FFD27A` (UM00) | As cores de luz aparecem na montagem do jogo por meio de suas fontes. |

A paleta aprovada é a base das misturas de profundidade. As transições de antialias e o alfa dos fios geram cores intermediárias.

## Aferição DA-02 e DA-03

| Régua | Meta | Resultado |
|---|---|---|
| R1 / C4 · Escala | 0,5–2 D e projeção uniforme. | 0,580–1,508 D. Espectro de 77 px nas capturas. |
| R2 · Forma | Figura legível sobre a cena. | A moldura atua nas bordas e a vista central segue disponível. |
| R3 / R9 · Contorno | Contorno frio fino quando aplicado. | Traço escuro dedicado em 0% da silhueta. Os planos pintados definem o contorno. |
| R4 · Tons | Dois ou três planos dominantes por material. | Três planos nas pontas e nos fios. A suavização nas bordas preserva a continuidade da silhueta. |
| R5 · Saturação | S médio 0,20–0,55. Até 10% com S > 0,80. | S médio 0,467–0,481 por célula. Área com S > 0,80 de 0,0%. |
| R6 / C2 · Valores | Y′ jogável ≤ 0,20. Diferença ≥ 0,10 em ⅔ do contorno do avatar. | Y′ jogável 0,091–0,115. Contorno no Godot 76,0%–99,4%. |
| R7 · Foco | Sinal de ataque. | Inaplicável à moldura. |
| R8 / C7 · Cor | Manter família escura e cores funcionais distintas. | Rocha fria e violeta desaturado. O filete de apoio e o dourado de risco preservam seus papéis. |
| R10 · Construção | Planos grandes e arestas limpas. | Pontas maciças e quatro fios. Os fios foram reduzidos em alfa. |
| R11 / C1 · Montagem | Âncora definida e nenhum recorte acidental. | Doze peças com folga verificada. A prova coloca todas as formas em pelo menos um dos quatro recortes de Umbra. |
| C3 · Estrutura | Densidade de bordas 0,04–0,11 e área lisa até 60%. | Os quatro recortes passam com a moldura. A tabela inclui a composição sem primeiro plano. |

### Montagem no Godot

Godot 4.7.2, janela de 1.280 × 720 px, zoom 1,1 e HUD oculto. O Espectro usa a máscara isolada a 77 px. Y′ segue sRGB (0,2126 R′ + 0,7152 G′ + 0,0722 B′). A luma jogável usa as linhas 130–689 sem o avatar. A separação do contorno segue `tools/scene_metrics.py`.

| Captura | Y′ tela | Y′ terço alto | Y′ jogável | Contorno legível | ΔY′ médio | Bordas | Bordas sem moldura | Área lisa |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| Margem do Vazio | 0,107 | 0,091 | 0,104 | 99,4% | 0,345 | 0,0472 | 0,0471 | 44,5% |
| Jardim de Faróis | 0,090 | 0,070 | 0,091 | 91,1% | 0,312 | 0,0404 | 0,0394 | 45,9% |
| O Instante | 0,113 | 0,105 | 0,115 | 76,0% | 0,263 | 0,0477 | 0,0474 | 32,9% |
| Coração de Umbra | 0,095 | 0,128 | 0,096 | 95,0% | 0,287 | 0,0419 | 0,0408 | 56,9% |

A comparação do quadro sem o avatar com e sem moldura, no mesmo instante, encontrou diferença de luma ≥ 0,012 em 1,1%–1,3% da tela. A diferença ficou nos 105 px superiores ou inferiores, fora da máscara do avatar e dos pixels de apoio violeta e fontes douradas detectados nas quatro vistas. Esse teste mede as posições da prancha e não cobre todas as trajetórias da câmera.

Sobre a faixa de menor contraste da UM00, cada peça foi verificada individualmente na escala de jogo. A diferença média de luma na área coberta por cada peça ficou entre 0,046–0,067. O Espectro manteve **98,9%** do contorno legível na composição com moldura.

## Aprovação e pendências

Aprovação explícita de João Marcelo recebida em 02/12/2026. As peças são estáticas. Não há ciclo de animação. A distribuição final ao longo do movimento da câmera ainda depende da integração. A prova cobre as quatro configurações mostradas na prancha.

Entrega registrada em `colaboracao/STATUS.md`.

## SHA-256

| Arquivo | SHA-256 |
|---|---|
| `UM57_moldura.png` | `dd6eca4bfa60c5b0940e19faa7e2d568d6d7915473fa7108802f3585ca72b6ba` |
| `UM57_cena.png` | `ea067dd96d6e9bfb72296272d76004350bd59ef2efff6cd6cff5412a8f867ef5` |
