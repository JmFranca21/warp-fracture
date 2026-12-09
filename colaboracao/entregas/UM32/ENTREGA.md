# UM32 — Enguia do Vazio e rasgo de parede

**Estado** · Entregue. João Marcelo aprovou explicitamente a publicação em 03/12/2026.
**Base** · `dev/fase-final` (`4c3cfd7`), UM02 aprovada, UM04 para o aviso e UM00 para os recortes de cena.

## Folhas de produção

| Arquivo | Dimensões | Célula | Grade e ordem |
|---|---:|---:|---|
| `UM32_rasgavao.png` | 7.680 × 2.304 px | 1.280 × 384 | 6 × 6. Dentro 4, aviso 4, bote 4, presa 4, recolher 4, morte 6. As duas últimas células das cinco primeiras fileiras são reservas transparentes. |
| `UM32_rasgo.png` | 1.024 × 768 px | 256 × 384 | 4 × 2. Rasgo parado 4, aviso 4. |

As folhas têm pixels RGBA, fundo transparente e orientação lateral para a direita. Os identificadores dos arquivos preservam o pedido. **Enguia do Vazio** é o nome aprovado na UM02. O corpo ao espreitar apresenta apenas o olho. Os estados dentro, presa e rasgo parado são ciclos. As demais sequências tocam uma vez.

## Cotas, pivôs e tempos

| Medida | Valor |
|---|---|
| Modelo da UM02 | Perfil com comprimento de 400 px e altura de 132 px. L/D = 1,00, A/D = 0,33. A projeção uniforme de 0,2275× dá 91 × 30 px no perfil de referência. |
| Saída do corpo | (64, 192) em todas as células. O alinhamento usa a posição na parede como origem. |
| Rasgo | Rocha de 90 × 240 px, ou 0,60 D de altura. Pivô (128, 192). Encaixe do corpo em (157, 192). A cavidade e os filetes podem ampliar a caixa de alfa. |
| Boca no bote máximo | (1.207, 192), no segundo quadro. São 1.143 px de autoria a partir da saída, ou 260,03 px de jogo. |
| Distribuição do comprimento | O perfil da ficha mede 1,0 D. O bote projeta o trecho flexível do corpo entre a parede e a cabeça. A cabeça e o rasgo mantêm sua escala. O atlas não depende de esticar o nó inteiro para alcançar a distância. |
| Aviso | 0,6 s. Sincronize as quatro células de aviso das duas folhas. |
| Bote | Duração de 0,15 s no protótipo. O quadro 2 da folha representa a mordida no alcance máximo. |
| Presa | **1,8 s**, conforme UM02, roteiro e constante `PRESA`. O pedido indica 1 s. São três toques de drenagem enquanto presa. |
| Recolhimento | 0,4 s na prévia. |
| Morte | Seis quadros em cerca de 0,5 s como referência de arte. |

Use células inteiras com filtro linear, escala (0,2275, 0,2275), `centered=false` e `AtlasTexture.filter_clip=true`. O rasgo usa `offset=(-128,-192)`. O corpo usa `offset=(-64,-192)` e recebe um deslocamento local de (+29, 0) escalado em relação ao centro da parede. Os dois nós devem acompanhar a mesma rotação para as correntes laterais. O código atual desenha o corpo e posiciona a colisão de forma contínua por `ext`. Ao ligar as folhas ao jogo, sincronize a boca visível com a posição da hitbox. A prova registra o alcance no quadro 2, enquanto o tempo e a trajetória da fase continuam com a lógica vigente.

## Quadros e âncoras medidas

Caixas locais incluem qualquer alfa e usam fim exclusivo. As posições do olho ou da boca valem para a etapa indicada.

| Estado | Quadro | Leitura | Caixa alfa | Olho ou boca |
|---|---:|---|---|---|
| Dentro do rasgo | 1 | Olho vigia | (44, 179) – (73, 205) | (58, 192) |
| Dentro do rasgo | 2 | A pupila ganha luz | (44, 178) – (73, 205) | (58, 192) |
| Dentro do rasgo | 3 | A luz recua | (44, 180) – (73, 205) | (58, 192) |
| Dentro do rasgo | 4 | Retorno do pulso | (44, 180) – (73, 204) | (58, 192) |
| Aviso | 1 | Alerta inicial | (44, 179) – (73, 205) | (58, 192) |
| Aviso | 2 | Clarão na borda | (44, 178) – (73, 205) | (58, 192) |
| Aviso | 3 | Pico vermelho | (44, 180) – (73, 205) | (58, 192) |
| Aviso | 4 | Último aviso | (44, 180) – (73, 204) | (58, 192) |
| Bote | 1 | Saída rápida | (64, 125) – (678, 220) | (649, 192) |
| Bote | 2 | Boca no alcance máximo | (64, 125) – (1236, 217) | (1207, 192) |
| Bote | 3 | Boca começa a ceder | (64, 125) – (1225, 219) | (1196, 192) |
| Bote | 4 | Passagem à pose presa | (64, 125) – (1205, 220) | (1176, 192) |
| Presa | 1 | Perfil arqueado | (64, 74) – (1229, 301) | (1198, 268) |
| Presa | 2 | Tensão do corpo | (64, 69) – (1229, 296) | (1198, 263) |
| Presa | 3 | Arco relaxa | (64, 73) – (1229, 300) | (1198, 268) |
| Presa | 4 | Retorno da tensão | (64, 74) – (1229, 305) | (1198, 273) |
| Recolher | 1 | Cabeça começa a voltar | (64, 72) – (1123, 298) | (1092, 266) |
| Recolher | 2 | O corpo encurta na projeção | (64, 125) – (774, 226) | (745, 192) |
| Recolher | 3 | Volta para a abertura | (64, 126) – (393, 225) | (364, 192) |
| Recolher | 4 | Último avanço visível | (64, 128) – (168, 224) | (156, 192) |
| Dissolução | 1 | Última pose íntegra | (64, 74) – (1229, 301) | (1198, 268) |
| Dissolução | 2 | O corpo perde as bordas | (64, 74) – (1161, 224) | — |
| Dissolução | 3 | O vulto se desfaz | (64, 85) – (1170, 224) | — |
| Dissolução | 4 | Fumaça sobe | (64, 128) – (1182, 224) | — |
| Dissolução | 5 | Restos junto ao rasgo | (64, 140) – (1192, 223) | — |
| Dissolução | 6 | Últimos fiapos | (64, 133) – (1203, 201) | — |

| Rasgo | Quadros | Caixa alfa por quadro |
|---|---|---|
| Parado | 1 | (83, 72) – (214, 312) |
| Parado | 2 | (83, 72) – (214, 312) |
| Parado | 3 | (83, 72) – (214, 312) |
| Parado | 4 | (83, 72) – (214, 312) |
| Aviso | 1 | (83, 72) – (214, 312) |
| Aviso | 2 | (83, 72) – (214, 312) |
| Aviso | 3 | (83, 72) – (214, 312) |
| Aviso | 4 | (83, 72) – (214, 312) |

## Paleta e aferição DA-02 / DA-03

| Função | Hex |
|---|---|
| Enguia / fumaça | `#21182E`, `#624F76`, `#8F78A1` |
| Cavidade da boca e do olho | `#101923` |
| Rocha-vazio e cavidade do rasgo | `#1A1730`, `#2C2650`, `#4A3F7A` e `#07060F` |
| Abertura em repouso | `#9D6BFF` em transparência |
| Olho e aviso de bote | `#E0303A` |

| Régua | Meta | Resultado |
|---|---|---|
| R1 · Escala | Modelo com 1,0 D de comprimento. | Modelo de 400 × 132 px. A projeção do corpo alcança a boca a 260 px de jogo no bote completo. |
| R3/R9 · Contorno | Traço máximo de 50% e espessura de referência quando aplicado. | Sem traço escuro externo dedicado. As faces de sombra usam os planos aprovados e a cavidade usa `#101923`. |
| R4 · Tons | 2–3 planos no material dominante, até 12 cores efetivas. | Três planos em cada material, com cavidades, olho e cores funcionais na fenda. Antialias nas junções. |
| R5 · Saturação | S médio 0,20–0,55. Até 10% da área sólida acima de 0,80. | S médio 0,326–0,355 nos estados com corpo exposto em alfa ≥ 95%. Área acima de 0,80 de 0,0%. |
| R6 · Cena | Y′ ≤ 0,20 e pelo menos ⅔ do contorno com diferença ≥ 0,10. | Contraste em escala de jogo nos quatro recortes abaixo. O olho isolado ao espreitar não tem perímetro de corpo suficiente para o teste. |
| R7 · Foco | Área 4–10%, ΔY′ ≥ 0,20 e eixo menor ≥ 2 px. | No bote e na pose presa a pupila mede 4 px no menor eixo, com ΔY′ 0,235–0,238. A área cai para 0,9%–1,5% durante a extensão contra 4,0% no perfil da UM02. O aumento de área do corpo explica a diferença. |
| R11 · Montagem | Sem cortes. Saída e parede alinhadas. | 34 regiões carregadas em projeto isolado no Godot 4.7.2. O encaixe e a cota da boca foram conferidos em quatro orientações. Folga mínima da Enguia de 44 px. |

O teste usa Y′ sRGB e vizinhança de 9 px. A luma é medida no recorte com a parede, antes de compor a Enguia. Cada coluna mostra o menor percentual de contorno entre os quadros mensuráveis naquele estado.

| Cena | Luma | Bote | Presa | Recolher | Dissolução |
|---|---:|---:|---:|---:|---:|
| Margem do Vazio | 0,111 | 90,2% | 70,1% | 72,8% | 67,4% |
| Jardim de Faróis | 0,148 | 86,6% | 65,0% | 55,7% | 61,9% |
| O Instante | 0,135 | 88,4% | 66,8% | 70,5% | 69,2% |
| Coração de Umbra | 0,111 | 88,1% | 71,6% | 71,9% | 67,4% |

O Jardim de Faróis foi a pior amostra da Enguia na UM02. O Coração, que teve menor leitura no gabarito inicial da UM00, também entrou no ensaio. A tabela inclui os estados transitórios abaixo da meta. Estes ensaios e a prévia verificam a arte e a precisão geométrica. A reprodução dos estados e a colisão em partida ficam para a integração.

| Loop | Diferença de alfa último → primeiro | Maior diferença interna |
|---|---:|---:|
| Dentro | 16,7% | 22,5% |
| Preso | 12,9% | 14,8% |
| Rasgo parado | 0,0% | 0,0% |

## Referências

- DA-01 a DA-04, UM00, UM02, UM04 e ficha oficial do Daymon.
- `scripts/um_rasga.gd`, roteiro de Umbra e pedido UM32 em `colaboracao/pedidos/UM_lote2_producao.md`.

## SHA-256

- `UM32_rasgavao.png` · `582e9c8cc808e12077db0c1ef21e4cc0a9ea206b31b23126ff958a4643a586da`
- `UM32_rasgo.png` · `f084ea83d6b7c1afaccc776a21f4df3488a06c527ef0471c405382f6246402f8`
- `UM32_comparacao.png` · `5f547bb14a02e1679b00616f18c708c1018d156adc0ebbbef0b36ef5b2455df5`
