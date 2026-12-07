# CC72 — Epílogo e créditos

**Estado** · Aprovada explicitamente por João Marcelo em 07/12/2026.  
**Projeto** · Warp Fracture, cena C9 da final. Destino em `colaboracao/entregas/CC72/`, branch `dev/fase-final`.  
**Base consultada** · `dev/fase-final` em `9cf47a1`, DA-01 a DA-04, UM00, UM03, UM05, ficha oficial de Daymon, CC50, CC51 e CC60. Ordem narrativa e temporização de referência em `docs/fases/umbra_final/roteiro_fase4_e_final.md` e em `scripts/cc_final.gd`.

## Quadros e ordem no jogo

Quatro PNGs de produção em RGB opaco, 1.920 × 1.080 px, com um quadro estático por arquivo. As falas, a rolagem dos créditos e o aviso do pós-créditos entram pelo código.

| Ordem | Arquivo | Conteúdo |
|---:|---|---|
| 1 | `CC72_painel_1.png` | O Hélix em silêncio. A primeira luz natural da manhã entra por uma ruptura no teto e pousa num ponto do piso de aço. |
| 2 | `CC72_painel_2.png` | Daymon lê o terminal da IRIS, com o perfil fixando o olhar, conforme o quadro 4 da folha CC60. O símbolo abstrato indica o reinício. O ciano do Traje Âncora já voltou. |
| 3 | `CC72_creditos.png` | A Máquina desligada, deslocada à direita, com os quatro soquetes escuros. Área de baixo contraste no centro para a rolagem. |
| 4 | `CC72_painel_3.png` | Plano fechado do mesmo terminal. Bolhas nas laterais do vidro e espaço central para o aviso temporizado. O som do sinal continua a cargo do jogo. |

A numeração dos três painéis segue a ordem do pedido. Na reprodução de C9, os créditos antecedem o painel 3, conforme o roteiro. O plano da manhã e o close do vidro são enquadramentos de cena. A carcaça inferior do terminal está fora de quadro no close, com todo o vidro visível.

## Cotas e áreas de texto

Origem no canto superior esquerdo do PNG. As coordenadas são de composição, em pixels, e não alteram cotas de colisão ou instalação. A linha de apoio de Daymon vem da CC60, em (192, 472) na célula de autoria. A ampliação cênica de 1,42× nos dois eixos conserva 400 px de altura de autoria no perfil de origem. A caixa composta com alfa ≥ 128 mede aproximadamente 569 px de altura. Na prova em escala de jogo o fator é 0,2275× de autoria e a caixa mede 20 × 91 px.

| Arquivo | Pontos e regiões |
|---|---|
| Painel 1 | Abertura ≈ (1.227, 87), encontro do feixe com o piso ≈ (608, 943), linha do fundo do piso ≈ y = 917. |
| Painel 2 | Apoio de Daymon (695, 879), caixa sólida (611, 310)–(739, 879), apoio de terminal (1.252, 879), centro do vidro (1.270, 383). Área reservada à fala (134, 112)–(1.080, 253). |
| Créditos | Eixo da Máquina (1.358, 384) e apoio (1.358, 835). Soquetes em (1.166, 616), (1.550, 616), (1.058, 403) e (1.658, 403). Área da rolagem (536, 76)–(1.384, 992). |
| Painel 3 | Centro do vidro (960, 510), caixa (503, 162)–(1.418, 859). Área do aviso (713, 427)–(1.208, 580). |

No quadro de créditos, o anel usa o eixo (800, 800), a base usa (800, 580) e os quatro encaixes são os da CC51. A aplicação da escala cênica uniforme de 0,47× à textura mantém os offsets relativos da ficha UM05 e não modifica o diâmetro de cerca de 700 px da máquina no jogo. Nos planos 2 e 3, a carcaça tem o mesmo desenho. A troca de tamanho da carcaça representa o corte para o close.

## Cores e materiais

| Material ou função | Amostras de referência |
|---|---|
| Aço do Hélix | `#0A1220`, `#141B26`, `#1E2A3A`, `#3A4A5E`. Recortes em azul-cinza frio, com fraturas residuais na família `#6B2FA8`–`#B26CEB`. |
| Primeira luz da manhã | Creme quente e âmbar suave, concentrados na abertura, no feixe e no piso diretamente iluminado. |
| Daymon | Jaleco azul-cinza claro da CC60, cabelo e traje em marinho. Marca do Traje Âncora em `#39E6FF`. |
| Reinício da IRIS | Vidro `#0A1B28`, centro `#A5E6ED`, planos do sinal `#257791` e `#75CEE0`. |
| Quinto sinal | Vidro `#071A23`, reflexos das bolhas `#64ADBB` e `#A0DADB`, arco sombreado `#2D6171`. |
| Máquina desligada | Anel e quatro soquetes CC51 em aço dessaturado. Indicadores de serviço rebaixados ao tom da carcaça. Os encaixes aparecem vazios, sem emissão colorida. |

## Aferição DA-02

| Critério | Meta | Resultado |
|---|---|---|
| R1 · Escala | D = 400 px em autoria, aproximadamente 91 px no jogo. | Perfil CC60 preservado. A caixa no ensaio é 20 × 91 px. Escalas uniformes no personagem, no terminal e na Máquina. |
| R2 · Forma | Silhueta reconhecível. | Proporções e pose da CC60. As faixas de Daymon mantêm o ciano restaurado após a dissolução da EC107. |
| R3 · Contorno | Traço frio em até 50% do perímetro da figura. | 0% de contorno acrescentado na figura. O desenho mantém o traço da fonte CC60. |
| R4 · Planos | De dois a três tons por material dominante e até 12 cores efetivas por figura. | Planos grandes no aço, jaleco e traje. A contagem efetiva de cores da figura após a composição não foi certificada. |
| R5 · Saturação | Média 0,20–0,55 e até 10% da área sólida acima de 0,80. | Daymon com média HSV 0,278. Área acima de 0,80 de 1,19%, concentrada no acento do traje. |
| R6 · Fundo | Y′ médio até 0,20 na faixa de leitura. | 0,179 no piso do painel 1, 0,115 na faixa de Daymon, 0,077 no corredor dos créditos e 0,120 no campo do aviso. |
| R6 · Silhueta | Diferença absoluta de pelo menos 0,10 em dois terços do contorno. | 100% no fundo do epílogo e nos três posicionamentos do recorte de corredor da UM05, em D = 91 px. |
| R7 · Foco | Foco vermelho para inimigos em ataque. | Os quadros são narrativos, sem inimigos. A luz da manhã, o terminal e as bolhas são os pontos de leitura. |
| R8 · Paleta | Paleta da final e acentos funcionais. | Aço frio, ciano de Daymon, luz solar localizada, quatro encaixes de dobra sem emissão. |
| R9 · Espessura | Mediana ≤ 4 px, P90 ≤ 6 px no traço frio. | A espessura do traço herdado da folha CC60 não foi medida de novo. |
| R10 · Construção | Planos amplos e detalhe com função. | Direção de luz única no plano inicial, símbolo de reinício contido no vidro e bolhas restritas ao pós-créditos. |
| R11 · Montagem | Leitura com movimento de câmera, escala e enquadramento preservados. | Oito capturas em Godot e três testes de texto no visor de 1.280 × 720. Abertura, rosto, pés, anel e vidro permanecem dentro do enquadramento onde indicados. |

A luma Y′ usa os coeficientes sRGB 0,2126 / 0,7152 / 0,0722. A faixa do piso e do ator é (250, 585)–(1.680, 963), com Daymon e terminal retirados do fundo de aferição do plano 2. Créditos e aviso usam as respectivas áreas reservadas da tabela de cotas. O corredor UM05 usa o recorte (1.306, 770)–(1.493, 921) da prancha `UM05_comparacao.png`, ajustado de Y′ 0,147 para 0,164 para reproduzir a leitura mais exigente da faixa jogável da ficha. Contraste local em janelas de 15 × 15 px, com anel externo de 2 a 7 px e perímetro da máscara em alfa ≥ 0,50. Saturação medida em alfa ≥ 0,95.

## Prova de câmera

O Godot 4.7.2 renderizou as duas pontas de cada plano em uma cena de prova. O zoom abaixo é relativo ao enquadramento cheio da imagem. A versão opaca dos PNGs de produção não contém o texto mostrado nas miniaturas da prova.

| Arquivo | Centro inicial → final | Zoom inicial → final |
|---|---|---|
| Painel 1 | (960, 535) → (983, 515) | 1,04× → 1,06× |
| Painel 2 | (950, 540) → (975, 555) | 1,05× → 1,09× |
| Créditos | (965, 540) → (970, 550) | 1,04× → 1,06× |
| Painel 3 | (960, 540) → (960, 540) | 1,04× → 1,06× |

## Pendências

- Integração nos estados de C9, temporização das falas, rolagem completa e efeito sonoro do pós-créditos ficam para o código do jogo. A prova conferiu câmera e três exemplos de texto.
- A contagem efetiva de cores e a espessura do traço herdado da CC60 continuam sem aferição específica. Os quatro PNGs de produção são quadros estáticos.

## SHA-256

- `CC72_comparacao.png` · `22a208347cd21d79cfb9e7856d1313b1aecc45dac058e5ff693cab46394d9e4b`
- `CC72_creditos.png` · `5880b84acaa4a18981c3625ec803c3634565ddb54c2d321bfd8166332f778065`
- `CC72_painel_1.png` · `3b8bea0c058f911a9cd79867cd044fb31d59b6a6f0509a7bac27e2b55e0a1b17`
- `CC72_painel_2.png` · `3554ecdf41471568c8baf99ff5a8cc35d3947d0fde63699536a245dea14a6fae`
- `CC72_painel_3.png` · `c925156e66fc793f7f58b20c55214fa262738eaf97497a856822309bc1dd0077`
