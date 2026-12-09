# UM51 — Ilhas e pedaços de outros mundos

**Estado** · Entregue. João Marcelo aprovou explicitamente a publicação em 03/12/2026.
**Base** · UM00 aprovada, UM04 para as formas dos vestígios, UM50 para o fundo distante e `dev/fase-final` (`4c3cfd7`).

## Arquivos

| Arquivo | Especificação | Função |
|---|---|---|
| `UM51_ilhas.png` | 1 quadro estático, 2.560 × 900 px, PNG RGBA. | Camada intermediária da DA-03 para Margem do Vazio e Jardim de Faróis. |
| `UM51_cena.png` | 1.920 × 1.080 px. | Prancha com montagens de Umbra, referências de Hélix e Verdâmia e ensaio com duas repetições do atlas. |

O recorte transparente acima das ilhas segue a especificação da UM51 e permite sobrepor a peça à UM50. As ilhas têm superfícies opacas e o espaço entre elas permanece transparente. O filete violeta apagado mantém a leitura de distância. A vegetação, a esteira, a torre e o corredor são decoração de fundo. O dourado na comparação pertence aos faróis do plano jogável da UM00.

## Escala, emenda e horizonte

| Medida | Atlas | Escala de jogo |
|---|---|---|
| Tamanho | 2.560 × 900 px | 1.280 × 450 px a 0,5× constante |
| Origens de repetição | (0, 0) e (2.560, 0) | Intervalo horizontal de 1.280 px |
| Horizonte local de paralaxe | y = 480 px | y = 240 px a partir do topo da camada |
| Topo da camada na amostra de 1.280 × 720 | — | y = 169, com a guia projetada em y = 409 |
| Faixa com alfa | y = 85–816 px | Faixa superior transparente |
| Emenda | Diferença RGBA máxima de 0/255 | Diferença de 0/255 após redução uniforme |

A linha do horizonte é uma referência de alinhamento. Ela aparece marcada nas margens do ensaio de repetição. O PNG de produção conserva a arte sem marcações. Uma das ilhas cruza a emenda para manter a cadência de rochas entre cópias. Para ela, use as coordenadas módulo 2.560.

A prova usa paralaxe horizontal de **0,25** para a UM51, limite inicial da faixa da DA-03 para o intermediário. A UM50 permanece com fator **0,05** e a deriva de nebulosa. O desenho provisório do intermediário usa 0,15. Os valores 0,25 e y = 169 definem a montagem de revisão e podem ser aplicados na integração para reproduzi-la.

### Localização das massas e vestígios

As caixas incluem a ilha e seu vestígio. O centro X e a borda inferior y da caixa formam a âncora de composição. As larguras projetadas variam de cerca de 108 a 234 px de jogo ou 1,2–2,6 D, com 1 D = 91 px em jogo.

| Peça | Âncora local | Caixa no atlas | Largura a 0,5× |
|---|---|---|---:|
| Rocha na junção | (26, 812) | (-159, 669) – (211, 812) | 185,0 px |
| Verdâmia · cogumelos | (342, 481) | (167, 85) – (518, 481) | 175,5 px |
| Ferrumgrado · esteira industrial | (737, 739) | (515, 409) – (960, 739) | 222,5 px |
| Rocha partida | (972, 399) | (865, 278) – (1080, 399) | 107,5 px |
| Nivária · estação abobadada | (1335, 547) | (1147, 210) – (1523, 547) | 188,0 px |
| Rocha partida | (1610, 817) | (1406, 588) – (1815, 817) | 204,5 px |
| Hélix · segmento de corredor | (2051, 637) | (1817, 269) – (2285, 637) | 234,0 px |
| Rocha | (2382, 397) | (2271, 311) – (2493, 397) | 111,0 px |

## Paleta e material

| Grupo | Hex de referência | Aplicação |
|---|---|---|
| Rocha-vazio | `#1A1730`, `#2C2650`, `#4A3F7A` (UM00) | Faces e planos de recorte amortecidos pela névoa. Filetes curtos, sem a linha de apoio jogável. |
| Verdâmia à deriva | `#18353B`, `#2B565B`, `#508487` (UM00) | Verde frio amortecido no cogumelo. |
| Ferrumgrado à deriva | `#3A4A5E` e `#5B6B80` para o aço de referência | A esteira recebe uma diferença discreta de matiz acastanhada. As peças ocupam o plano intermediário. |
| Nivária à deriva | `#202B45`, `#394C67`, `#637894` (UM00) | Azul frio na torre e no gelo. |
| Hélix congelado | `#3A4A5E`, `#5B6B80` (UM00) | Aço frio em planos, com as luzes desligadas. |
| Fios de fratura | `#9D6BFF` (UM00), temperado para `#634595` | Traços estreitos e translúcidos ligam algumas ilhas. |

A família de cada mundo aparece como nuance nos materiais compostos. Os hex da UM00 são as referências cromáticas e as misturas RGBA da peça mantêm os vestígios atrás do plano jogável. Duas a três facetas dominam a rocha. As transições junto à névoa e nos fios são feitas por alfa.

## Aferição DA-02 / DA-03

| Régua | Meta | Resultado |
|---|---|---|
| R1 / C4 · Escala | Escala uniforme e massa referente a um plano intermediário. | 0,5× na textura e 0,2275× no Espectro de referência. |
| R3/R9 · Contorno | Traço frio quando aplicado. | As ilhas se separam por planos de valor, sem traço escuro dedicado. |
| R4 · Tons | Dois ou três planos dominantes no material. | Rocha com faces dominantes de sombra, meio e recorte. Os vestígios retêm as facetas da referência. |
| R5 · Saturação | S médio de 0,20–0,55 e até 10% acima de 0,80 na região sólida. | S médio 0,404 e área acima de 0,80 de 0,0%. Medida em alfa ≥ 95%. |
| R6 / C2 · Luma | Área jogável ≤ 0,20. Tela 0,08–0,18, topo ≤ 0,15. | As montagens ficaram dentro das metas. Os pixels sólidos da camada isolada medem Y′ médio de 0,138. |
| R6 · Contraste | Diferença ≥ 0,10 em pelo menos ⅔ da borda e ΔY′ médio ≥ 0,10. | As duas montagens passaram com o Espectro da UM10 a cerca de 77 px. |
| R7 · Foco | Sinal de ataque para inimigos. | A peça é cenário intermediário. |
| R10/R11 · Montagem | Encaixe na horizontal e separação em relação ao primeiro plano. | As colunas extremas coincidem em RGBA na escala de autoria e a 0,5×. Verificada a repetição da UM51 atrás do terreno em uma cópia da fase no Godot **sem janela**. |

A luma Y′ usa os pesos sRGB 0,2126 / 0,7152 / 0,0722. O recorte jogável da prova é y = 390–709. A borda usa diferença de luma local em janelas de 9 px. O ΔY′ médio se refere à porção superior do personagem em relação ao entorno.

| Ensaio | Y′ da tela | Y′ do terço alto | Y′ jogável | Perímetro legível | ΔY′ do Espectro |
|---|---:|---:|---:|---:|---:|
| Margem do Vazio | 0,091 | 0,053 | 0,122 | 95,5% | 0,349 |
| Jardim de Faróis | 0,091 | 0,053 | 0,124 | 75,3% | 0,198 |


A estrutura de cena usa os limiares de Sobel e de área lisa de `tools/scene_metrics.py`. A composição da prancha reaproveita os planos jogáveis da UM00. Para mostrar a contribuição das camadas distantes, a coluna de duas camadas mantém somente UM50 e UM51.

| Ensaio | Bordas da composição | Área lisa | Bordas, duas camadas de fundo | Área lisa, duas camadas de fundo |
|---|---:|---:|---:|---:|
| Margem do Vazio | 0,036 | 47,2% | 0,007 | 71,2% |
| Jardim de Faróis | 0,030 | 46,3% | 0,007 | 73,7% |

A composição do Jardim fica abaixo de 0,04 de densidade de bordas, e a Margem fica em 0,036. A camada preenche a área intermediária sem introduzir apoios falsos. O fechamento da régua C3 depende da captura das áreas com os demais planos de produção no jogo.

## Validação e aprovação

O Godot 4.7.2 carregou as duas texturas na camada `UmFundo` da fase Umbra em uma cópia local. A prova passou nas câmeras x = 820 e x = 3.500 e na volta ao início do período em x = 5.120. A comparação visual usa composições da UM00, com recortes do Laboratório Hélix e de Verdâmia retirados de `docs/auditoria_cena/comparacao_cenas.png`. A captura gráfica da fase completa permanece pendente.

## Referências

- DA-01 a DA-04, fichas UM00 e UM04, UM50 e pose do Espectro da UM10.
- `scripts/um_fundo.gd`, `tools/scene_metrics.py`, roteiro de Umbra e pedido UM51.
- Capturas comparativas em `docs/auditoria_cena/comparacao_cenas.png`.

## SHA-256

- `UM51_ilhas.png` · `58ac3ab8ec462e609b0f367fb7ad1d7183402133737b16878e8de65296696e2f`
- `UM51_cena.png` · `40d6b71bf44ccaa2007f601e111f6f445ad299018a97988a06dffce12930e4d9`
