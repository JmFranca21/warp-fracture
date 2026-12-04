# CC54 — Corredor do Hélix fraturado

**Estado** · Entregue em 04/12/2026. João Marcelo avançou para a CC55, confirmando a aprovação pelo fluxo combinado.

**Publicação** · `colaboracao/entregas/CC54/`, na `dev/fase-final`.

**Base da prova** · `656d1ee`. DA-01 a DA-04, [ficha da Câmara UM05](../UM05/ENTREGA.md), [prancha de estilo UM05](../UM05/UM05_prancha_camara_central.png), [esquema cotado UM05](../UM05/UM05_esquema_arena.png), roteiro do final, seção 7, e `scenes/fases/camara.tscn` / `scripts/camara.gd`. Referências de peça em PT15, UM55, UM72, Laboratório e Verdâmia.

## Peças e pontos de apoio

Os nove PNGs de produção são RGBA e contêm um quadro cada. A escala é **2×**, aplicada no Godot como 0,5 nos dois eixos. Coordenadas de imagem em px, com origem no canto superior esquerdo e fim exclusivo. As linhas, os limites de encaixe e as caixas de conteúdo estão em `CC54_ancoras.json`. A visão com guia de colisão do batente acompanha as provas.

| Peça | Célula em px | Pivô em px | Apoio e encaixe |
| --- | ---: | ---: | --- |
| `CC54_parede.png` | 1.024 × 768 | (0, 0) | Módulo horizontal de 512 px de jogo. Faixa usada y = 0–760. Encaixe x = 0/1.024. |
| `CC54_teto.png` | 1.024 × 512 | (0, 64) | Eixo superior do sólido em y = 64. Intradorso em y = 184. Encaixe x = 0/1.024. |
| `CC54_fratura.png` | 512 × 512 | (256, 20) | Usar o ponto (256, 20) no encontro com a viga. Camada diante da parede, atrás do teto. |
| `CC54_piso.png` | 1.024 × 512 | (0, 24) | Apoio em y = 24. Encaixe x = 0/1.024 e passo de 512 px de jogo. |
| `CC54_ilha_p.png` | 512 × 512 | (256, 240) | Ilha pequena de 140 px de largura nominal em jogo. Pivô de oscilação. |
| `CC54_ilha_m.png` | 512 × 512 | (256, 240) | Ilha média de 176 px de largura nominal em jogo. Pivô de oscilação. |
| `CC54_ilha_g.png` | 512 × 512 | (256, 240) | Ilha grande de 212 px de largura nominal em jogo. Pivô de oscilação. |
| `CC54_receptaculo.png` | 512 × 512 | (190, 442) | Apoio em y = 442. Quatro encaixes em losango e saída do cabo a leste. |
| `CC54_porta.png` | 512 × 512 | (256, 488) | Apoio em y = 488. Abertura RGBA livre no retângulo [194, 168, 318, 488). |

Centros medidos dos quatro soquetes do Receptáculo, na ordem do jogo. Verdamia (191, 261) `#A6E05A` · Ferrumgrado (153, 293) `#F2B24C` · Nivaria (225, 290) `#FF8FD0` · Umbra (189, 324) `#9D6BFF`. A saída do cabo fica em torno de (422, 404). O corpo conserva a leitura do pedestal PT15 e mede aproximadamente 109 px de jogo, sem a extensão do cabo. Os quatro cristais usam as mesmas facetas, tinto conforme a função de cada soquete.

## Montagem e correspondência com a UM05

| Elemento | Coordenada de jogo | Como montar |
| --- | --- | --- |
| Corredor | x = −300 a 1.700, largura de 2.000 px de cena | A janela de cena completa usa a extensão do Godot. A descrição narrativa de cerca de 1.200 px é o percurso curto, sem as margens de chegada e entrada. |
| Parede interna | y = −380 a 0 | Repetir o módulo horizontal e usar só a faixa útil de 760 px do PNG. Recortar os módulos no limite do corredor. |
| Teto | Sólido y = −440 a −380 | Colocar o pivô superior em y = −440. A ilustração desce até o intradorso e seus cabos não criam colisão. |
| Chão | y = 0 | Alinhar a linha de apoio do módulo em y = 0, contínua até a Câmara. |
| Porta | Pivô (1.700, 0) | O vão da ficha tem **160 px de altura**. No jogo, preserva-se o passo através da abertura em x = 1.700–1.760. O batente visual é centrado na entrada, e o portão de combate fica sob o controle da cena. |
| Receptáculo | Pivô (970, 0) na proposta | A cena atual tem Estação de Recarga em (760, 0) e registro em (1.180, −20). Nem a UM05 nem a cena trazem uma cota de instalação desse pedestal no corredor. Aqui ele foi posicionado entre os dois, em apoio no chão. |
| Fraturas | Pivôs (170, −393), (725, −393) e (1.245, −393) na composição | Sobrepor à parede e compor com as rachaduras pintadas da viga de teto. Pontos de arte, sem dano de contato. |
| Ilhas | x = 300, 680, 1.060 e 1.440, y médio = −230 | Três tamanhos, com a pequena repetida. Preservar a oscilação de ±10 px de jogo do desenho original. As ilhas são cenográficas. Por isso o filete de apoio da UM55 foi reduzido para um recorte discreto de rocha. |

A montagem usa a mesma linha de apoio da ficha e do jogo. A abertura visual mais larga da moldura fica livre de soleira. O limite de 160 px foi conferido na cena e no PNG.

## Paleta por material

| Material | Amostras de referência | Uso |
| --- | --- | --- |
| Aço do Hélix | `#0A1220` · `#141B26` · `#1E2A3A` · `#3A4A5E` | Cavidade escura, dois planos de aço e aresta fria. Contornos de junção em `#101923` e `#253045`. |
| Indicadores do Hélix | `#E8F4FF` · `#2EC7E6` | Pontos de energia do pedestal e da porta. |
| Fratura | `#6B2FA8` · `#B26CEB` | Sombra violeta e núcleo de luz recortado. Variações locais de saturação e alfa nas bordas. |
| Ilhas de Umbra | `#1A1730` · `#2C2650` · `#4A3F7A` · `#715C92` | Rochas em sombra, face e contorno de recorte cenográfico. `#B98CFF` fica reservado a apoio jogável. |
| Fragmentos | `#A6E05A` · `#F2B24C` · `#FF8FD0` · `#9D6BFF` | Verdâmia, Ferrumgrado, Nivária e Umbra. O âmbar pertence ao fragmento. |

## DA-02 e DA-03

| Medida | Meta | Resultado |
| --- | --- | --- |
| R1 · escala | Cotas UM05, entrega a 2× e Daymon a ~91 px | A mesma escala 0,5× nos dois eixos para todos os PNGs de cena. Daymon a 91 px nas cinco capturas. |
| R2 · formas | Personagem legível na escala do jogo | A forma humana de Daymon serviu como referência. O lote é de cenário. |
| R3/R9 · contorno | Cores frias e linhas discretas | Junções frias em `#101923`, `#1D2A3C` e `#253045` como referência. Predominam arestas pintadas. Cobertura de contorno, mediana e P90 ficam sem aferição específica. |
| R4 · tons | Dois a três planos de valor por material dominante | Aço e rocha em planos principais com variações de borda e recorte. A contagem de cores efetivas por figura não se aplica ao terreno. |
| R5 · saturação | Média HSV 0,20–0,55 e S > 0,80 em até 10% da área sólida | S médio 0,421–0,545. Maior área sólida com S > 0,80 de 2,92%, nos pontos de energia do Receptáculo. As nove peças ficam dentro do intervalo de média. |
| R6 · luma da faixa de fundo | Y′ ≤ 0,20 | 0,106–0,124 no fundo. Com as peças montadas e Daymon oculto, 0,115–0,131. |
| R6 · contraste local | ΔY′ ≥ 0,10 em pelo menos ⅔ do contorno | 71,7–88,1% nas cinco poses. |
| R7 · inimigos | Região focal segundo a ficha | Corredor sem inimigos. |
| R8/R10 · construção | Materiais reconhecíveis e luz funcional | Placas largas, sombra azul-fria, luz pontual no batente e no pedestal. Fratura restrita às rachaduras. |
| R11/C5 · montagem | Encaixes, apoios e escala conferidos no Godot | Parede, teto e piso têm igualdade RGBA entre as colunas de encaixe. Apoios e vão conferidos na montagem com as colisões da cena. |
| C2 · valores | Luma da tela 0,08–0,18, terço alto ≤ 0,15 e ΔY′ acima do joelho ≥ 0,10 | Médias de tela 0,104–0,115. Terço alto 0,090–0,099. ΔY′ acima do joelho 0,380–0,427. |
| C3 · estrutura e detalhe | Densidade de borda 0,04–0,11 e área lisa ≤ 0,60 | Área lisa 0,382–0,469. O limite de densidade fica por cumprir nas seguintes vistas, pelos valores sem arredondamento. Antes da porta, No vão. |

| Vista a 1.280 × 720 | Fundo jogável Y′ | Com peças Y′ | Contorno com ΔY′ ≥ 0,10 | Y′ tela | Y′ terço alto | Bordas montado / só fundo | Área lisa |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| Chegada | 0,124 | 0,125 | 78,1% | 0,114 | 0,098 | 0,041 / 0,027 | 0,441 |
| Travessia | 0,122 | 0,131 | 77,6% | 0,115 | 0,099 | 0,046 / 0,027 | 0,382 |
| Receptáculo | 0,121 | 0,131 | 74,4% | 0,115 | 0,098 | 0,045 / 0,027 | 0,403 |
| Antes da porta | 0,108 | 0,119 | 71,7% | 0,106 | 0,091 | 0,039 / 0,024 | 0,446 |
| No vão | 0,106 | 0,115 | 88,1% | 0,104 | 0,090 | 0,039 / 0,024 | 0,469 |

Y′ segue os pesos DA-02 para sRGB. A faixa de fundo medida cobre os 130 px imediatamente acima do chão. A análise de contraste compara a silhueta isolada com as capturas sem Daymon, numa vizinhança de 9 × 9 px. O cálculo de saturação usa pixels com alfa ≥ 95%. As bordas foram medidas com gradiente de Sobel e a área lisa em blocos de 40 × 40 px. A indicação só fundo retira os adereços e a porta, mantendo a infraestrutura do corredor.

`CC54_cena.png` tem 1.920 × 1.080 px com as capturas da chegada, do Receptáculo e da porta, lado a lado com o Laboratório e Verdâmia. A prova foi montada numa cópia do Godot 4.7.2 com a planta real e poses paradas. O Receptáculo do corredor é uma peça visual com os fragmentos encaixados. A interação, a transferência dos fragmentos e o fechamento do portão durante o combate ainda precisam ser conferidos na integração jogável.

## SHA-256

| Arquivo | SHA-256 |
| --- | --- |
| `CC54_cena.png` | `520227c3ad43121432cb5648446a8b5f25436adae512098b70128345e28bb3bb` |
| `CC54_fratura.png` | `8e1cc2c81bd1c2f20b438d2c0937602d5e9cb148415209f9a8da48c0afe804e2` |
| `CC54_ilha_g.png` | `642f43de8f8088924d5575f1fac9bf71c2eddc2f29e3e6b40271c95044f8282d` |
| `CC54_ilha_m.png` | `a1b573f166aab0af70d0593da1a0760aa6536e9a501c2f5e9ba2940b0eec3549` |
| `CC54_ilha_p.png` | `71ef5652bdbb004795d067d3f213a1066ddeb0a554dfda2caef7f04523ccaf42` |
| `CC54_parede.png` | `2785302a75fef6d4a131cd7e0d31e1d68e51f1b9e1f1c8ac208a963e6d42b9d5` |
| `CC54_piso.png` | `e89189bb8b0603c15a746b096a5a25a1a4f9f3c9a645495931774618a4eab505` |
| `CC54_porta.png` | `adfe1510ca44af7d2acf092538d29b9bd637c4748a1ec1bfc105159b7b4334ba` |
| `CC54_receptaculo.png` | `8ce1954f15da17ab77d5bf1ecccefbbb79d3695a3025e4f48924bc527953789a` |
| `CC54_teto.png` | `83d7b99a53fd348c6dd3d4f66c5ce2b6aa8f35fbd99e1a5465039703d22183ff` |
| `CC54_ancoras.json` | `ba584a29a0d5830077240c81394642ad8f91f5aa96ee9c569127063eea762fda` |
