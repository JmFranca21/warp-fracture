# CC50 — Fundo da Câmara Central

**Estado** · Aprovado por João Marcelo em 04/12/2026 ao encaminhar o pedido CC51, conforme o fluxo combinado.  
**Base** · `dev/fase-final` em `67904fc`. [UM05, ficha aprovada](../UM05/ENTREGA.md), `UM05_esquema_arena.png`, seção 7 do roteiro em `docs/fases/umbra_final/roteiro_fase4_e_final.md`, Prancha de Elementos do Laboratório Hélix e DA-01 a DA-04. A UM05 define as cotas. A montagem local usa as cenas de Laboratório e Verdâmia da mesma base.

## Arquivos

| Quadro | PNG | Dimensões | Função |
|---|---|---|---|
| 1 | `CC50_camara.png` | 3.200 × 1.800 | Fundo opaco da arena. |
| 2 | `CC50_ato_iii.png` | 3.200 × 1.800 | A mesma arquitetura escurecida na saída para o Poço. |
| Prancha | `CC50_cena.png` | 1.920 × 1.080 | Prova de cena com Laboratório e Verdâmia em redução uniforme, detalhe 1× e esquema de encaixe. |

As duas texturas são RGB e opacas. A DA-03 admite reunir funções no mesmo PNG. Aqui o salão e seus arcos fazem o plano distante, os recessos e as ilhas formam o plano intermediário, e as paredes, colunas, passarelas e cabos fecham a estrutura de fundo. São três profundidades pintadas sobre uma única textura por variação. O centro de baixa frequência visual recebe a Máquina; as fraturas secundárias aparecem também abaixo das passarelas para entrar na câmera do chão. Os painéis médios medem cerca de 1–2 D em jogo. As colunas aparecem em segmentos de 3–6 D. Os cabos e recortes pequenos têm detalhes da ordem de 0,15–0,5 D. A distância das passarelas é indicada por valor e detalhe.

## Encaixe e cotas

As duas peças usam o mesmo retângulo global `(1760, −900, 1600, 900)`, com origem no canto superior esquerdo e fator de escala **0,5 uniforme**. A projeção é `mundo = (1760, −900) + pixel × 0,5`. As coordenadas nos limites direito e inferior são bordas da textura, exclusivas para amostragem. O anel de raio funcional 320 px (carcaça com cerca de 700 px de diâmetro) continua no nó da máquina. Chão, apoios, soquetes, lâmpadas e feixes são desenhados no plano de jogo e podem ser vistos sobre a textura na prova.

| Marca comum às duas peças | Pixel no PNG | Mundo |
|---|---:|---:|
| Borda esquerda de encaixe | x = 0 | x = 1.760 |
| Borda direita de encaixe | x = 3.200 | x = 3.360 |
| Topo | y = 0 | y = −900 |
| Apoio do chão | y = 1.800 | y = 0 |
| Centro da Máquina | (1.600, 840) | (2.560, −480) |
| Plataformas, início da face superior | (460, 1.200) e (2.220, 1.200) | (1.990, −300) e (2.870, −300) |
| Poleiros, início da face superior | (0, 680) e (2.920, 680) | (1.760, −560) e (3.220, −560) |
| Vértice alto da entrada esquerda | (0, 1.480) | (1.760, −160) |
| Lâmpadas, na dobra de Umbra | (720, 960) e (2.480, 960) | (2.120, −420) e (3.000, −420) |
| Farol de teto | (1.600, 40) | (2.560, −880) |

`CC50_ancoras.json` registra as marcas das duas peças, que também usam o encaixe desenhado na prancha. A variante do Ato III cobre a Câmara. A largura do Poço cruza o topo da Câmara no intervalo x = 700 a 2.500 no PNG, equivalente a x = 2.110 a 3.010 no mundo. A base do Poço em y = −960 fica 60 px acima do topo da textura da Câmara. Mantêm-se as cotas da UM05, incluindo as plataformas de 260 × 24 e os poleiros de 140 × 20 px em jogo. A arte do percurso vertical inteiro pertence à peça própria do Poço. As duas imagens são dimensionadas para uma única sala.

## Paleta

| Material | Amostras de referência UM05 |
|---|---|
| Arcos e fundo distante | `#0A1220`, `#141B26` |
| Chapas, colunas, cabos e passarelas | `#141B26`, `#1E2A3A`, `#3A4A5E` |
| Aresta fria da estrutura | `#253045` |
| Ilhas ao fundo | `#1A1730`, `#2C2650` |
| Fraturas pontuais | `#6B2FA8`, `#B26CEB` |
| Pequenos indicadores de Hélix | `#2EC7E6` |

A tabela descreve as rampas de referência que orientam o acabamento. O pincel e o antialias geram valores intermediários. Para o Ato III a mesma pintura passa por uma gradação mais escura, com redução do recorte e dos acentos. Y′ médio dos arquivos: 0,100 na Câmara e 0,083 no Ato III, uma queda de 17,0%.

## Aferição DA-02 e DA-03

| Critério | Meta | Resultado |
|---|---|---|
| R1 · Escala | D = 400 px, Daymon a ~91 px; fundo em 2× | 3.200 × 1.800 em 1.600 × 900 no mundo. A silhueta de controle mede 91 px nas capturas da Câmara. |
| R3/R9 · Contorno | Borda fria e discreta | Bevel e sombra azul-aço da paleta. O percentual e a espessura de traço de personagem não se aplicam à textura de ambiente. |
| R4 · Planos | Dois ou três tons por material dominante | Dois no fundo distante e três na rampa de aço. O acabamento pintado acrescenta intermediários. Limite de cores efetivas por figura não se aplica ao fundo. |
| R5 · Saturação | S médio 0,20–0,55; até 10% com S > 0,80 | S 0,527 e 0,559; área com S > 0,80 de 0,0% e 0,0%. |
| R6/C2 · Valores | Fundo jogável ≤ 0,20; cena média 0,08–0,18; ΔY′ ≥ 0,10 em ⅔ do contorno | Terço inferior da cena jogável até 0,089. Todos os oito pontos da Câmara passaram na separação de contorno. Luma do terço inferior das texturas puras: 0,087 e 0,076. |
| R7 · Foco inimigo | Vermelho nos focos de ataque | Fora do escopo de uma textura de arquitetura. Fraturas ambientais em violeta. |
| R8/R10 · Assinatura | Azul-aço do Hélix, sombras frias e planos grandes | Colunas e chapas em azul-aço, ilhas e fraturas localizadas. Os acentos do anel e do Eco ficam no plano de jogo. |
| C3 · Estrutura | Bordas de 0,04 a 0,11; área lisa ≤ 0,60 | Bordas 0,032–0,043; área lisa 48,2%–59,9%. A área lisa passou em todos os pontos após o acréscimo dos relevos nas chapas. A densidade ficou abaixo de 0,04 nos pontos marcados pela tabela. |
| R11/C5 · Montagem | Julgar a camada em cena e conferir encaixes | O fundo está no retângulo `ARENA`, em 0,5×, em uma cópia de teste do Godot. Apoios da cena e eixo do anel no mesmo lugar nas duas variantes. As duas bordas laterais foram capturadas. |

As medições usam `tools/scene_metrics.py`, em capturas pareadas do Godot, 1.280 × 720 e zoom 1× para aferir Daymon a 91 px. A mesma silhueta da ficha foi colocada como controle sem iluminação dinâmica própria. “Jogável” é o terço inferior no quadro sem a figura. “Tela / topo” exclui os primeiros 130 px conforme o protocolo. A separação considera ΔY′ absoluto ≥0,10 em janelas de 9 px. “Contraste” é a diferença média acima do joelho; “Bordas” e “Área lisa” seguem Sobel e os blocos do protocolo. Não há camada de primeiro plano adicional na prova da Câmara.

| Ponto | Altura (px) | Jogável Y′ | Tela / topo Y′ | Contorno | Contraste médio | Bordas | Área lisa |
|---|---:|---:|---:|---:|---:|---:|---:|
| Ato I · entrada | 91 | 0,082 | 0,093 / 0,095 | 85,3% | 0,392 | 0,041 | 49,3% |
| Ato I · soquete esquerdo | 91 | 0,081 | 0,093 / 0,095 | 72,1% | 0,391 | 0,042 | 56,0% |
| Ato I · plataforma esquerda | 91 | 0,089 | 0,096 / 0,101 | 71,8% | 0,307 | 0,043 | 48,2% |
| Ato I · lado direito | 91 | 0,081 | 0,093 / 0,095 | 90,9% | 0,425 | 0,041 | 55,5% |
| Ato III · entrada | 91 | 0,076 | 0,084 / 0,082 | 91,7% | 0,401 | 0,037 | 53,0% |
| Ato III · soquete esquerdo | 91 | 0,075 | 0,084 / 0,082 | 74,9% | 0,400 | 0,039 | 59,2% |
| Ato III · plataforma esquerda | 91 | 0,080 | 0,084 / 0,082 | 71,8% | 0,307 | 0,032 | 57,8% |
| Ato III · lado direito | 91 | 0,075 | 0,084 / 0,082 | 94,1% | 0,436 | 0,037 | 59,9% |
| Laboratório · referência | 91 | 0,087 | 0,085 / 0,077 | 89,0% | 0,415 | 0,043 | 52,1% |
| Verdâmia · referência | 91 | 0,169 | 0,161 / 0,120 | 77,2% | 0,372 | 0,082 | 19,1% |

## Limites da validação

A substituição do fundo foi testada em uma cópia do jogo, com os shaders e objetos da fase na montagem. A integração permanente da textura no jogo segue pendente. A prova mede a Câmara no início e no estado escurecido; a travessia completa do Poço, a reformulação do corredor e as quatro dobras do Ato II estão em outras peças. O Godot registrou recursos pendentes ao fechar o teste, após salvar as capturas.  

## SHA-256

- `CC50_ancoras.json` · `8df419d2b501580118e41a61906b26c57985ed17961e5b61bfc05dfcfdb6a568`
- `CC50_ato_iii.png` · `b49a86f44245ce0de1b973f605365932fc6d4fe0f473f3219bdb3e34b9ad04b7`
- `CC50_camara.png` · `ff055850b2bffbbb6056360066007bbdbd3f5fba3ed3a45a92daad901b89769b`
- `CC50_cena.png` · `23ea6a8e248633405d8f98e25af274bab917424c0bb48c9a9881915bfdae5a60`
