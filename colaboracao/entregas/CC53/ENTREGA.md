# CC53 — Poço da Máquina

**Estado** · Entregue em 04/12/2026. João Marcelo avançou para a CC54, confirmando a aprovação pelo fluxo combinado.
**Publicação** · `colaboracao/entregas/CC53/`, na `dev/fase-final`.
**Base** · `656d1ee` da `dev/fase-final`. DA-01 a DA-04, [ficha UM05](../UM05/ENTREGA.md), [esquema cotado da arena e do Poço](../UM05/UM05_esquema_arena.png), roteiro do final e `scripts/camara.gd`. Referências de material e montagem do Laboratório, VD, DF205, GL00, UM00 e UM55. A Máquina de Dobra da CC51 aparece na prova do patamar.

## Peças, quadros e âncoras

Os 15 PNGs de produção estão em RGBA, em vista lateral e escala uniforme de 2×. Cada arquivo contém um quadro estático. As coordenadas da tabela estão em pixels do PNG, a partir do canto superior esquerdo. As linhas de apoio, os eixos de encaixe e os pontos dos ganchos também estão em `CC53_ancoras.json`. As guias estão separadas na pasta de provas.

| Arquivo | Dimensões em px | Pivô | Apoio ou encaixe |
| --- | ---: | ---: | --- |
| `CC53_trecho_verdamia.png` | 1.800 × 1.600 | (0, 0) | Encaixe vertical y = 0/1.600. Limites internos x = 728/1.072, separados por 344 px. |
| `CC53_trecho_ferrumgrado.png` | 1.800 × 1.600 | (0, 0) | Encaixe vertical y = 0/1.600. Estrutura atrás dos trilhos e dos beirais. |
| `CC53_trecho_nivaria.png` | 1.800 × 1.600 | (0, 0) | Encaixe vertical y = 0/1.600. Gelo dos flancos, com os ganchos em peças próprias. |
| `CC53_trecho_umbra.png` | 1.800 × 1.600 | (0, 0) | Encaixe vertical y = 0/1.600. Rochas de fundo. Os apoios estão nas duas lajes. |
| `CC53_paredes_maquina.png` | 2.040 × 1.600 | (0, 0) | Encaixe vertical y = 0/1.600. Faces internas x = 120/1.920. |
| `CC53_transicao.png` | 2.040 × 256 | (0, 128) | Eixo da junta em y = 128. Colares nas paredes e centro aberto. |
| `CC53_trilho_magnetico.png` | 512 × 512 | (256, 256) | Ponto do gancho (256, 256). Eixo da peça pintada em x = 256, com a face inferior em y = 236. |
| `CC53_beiral_ferrumgrado_180.png` | 1.024 × 192 | (512, 48) | Apoio em y = 48, x = 332–692. Largura de 180 px de jogo. |
| `CC53_beiral_ferrumgrado_270.png` | 1.024 × 192 | (512, 48) | Apoio em y = 48, x = 242–782. Largura de 270 px de jogo. |
| `CC53_beiral_nivaria_230.png` | 1.024 × 192 | (512, 48) | Apoio em y = 48, x = 282–742. Largura de 230 px de jogo. |
| `CC53_beiral_nivaria_410.png` | 1.024 × 192 | (512, 48) | Apoio em y = 48, x = 102–922. Largura de 410 px de jogo. |
| `CC53_laje_umbra_chao.png` | 1.024 × 224 | (512, 52) | Apoio superior em y = 52, x = 212–812. Apoio inferior em y = 112. |
| `CC53_laje_umbra_teto.png` | 1.024 × 224 | (512, 52) | Apoio inferior em y = 112, x = 212–812. A origem encaixa no topo do sólido em y = 52. |
| `CC53_gancho_gelo.png` | 512 × 512 | (256, 256) | Ponto do gancho (256, 256). |
| `CC53_patamar_topo.png` | 1.280 × 192 | (640, 48) | Apoio em y = 48, x = 40–1240. Largura de 600 px de jogo. |

`CC53_cena.png` (1.920 × 1.080) compara as quatro etapas, três detalhes do Poço e as referências de cena. A pasta de provas também contém as 16 vistas nativas de 1.280 × 720 e recortes com as colisões existentes.

## Montagem na Câmara Central

Repita cada trecho a cada **800 px de jogo** no eixo Y, alinhado ao limite inferior da faixa cenográfica. Recorte o excedente no limite superior. O interior começa em **x = 2.110** e termina em **x = 3.010**. A parede externa ocupa 60 px em cada lado. Monte paredes e transições a partir de **x = 2.050**. Na prova, as três juntas usam a mesma peça, centrada no eixo de contato das faixas, com uma passagem de cor de 96 px de jogo nas camadas de fundo.

| Trecho | Faixa cenográfica em y | Início funcional em y | Geometria de apoio |
| --- | ---: | ---: | --- |
| Verdâmia | −1.760 a −960 | −960 | Paredes de cogumelo paralelas. Chaminé de 172 px entre x = 2.474 e x = 2.646. |
| Ferrumgrado | −2.560 a −1.760 | −1.760 | Beirais de 180, 180, 180 e 270 px. Trilhos no eixo dos quatro pontos magnéticos, 90 px acima de cada beiral. |
| Nivária | −3.280 a −2.560 | −2.480 | Beirais de 230, 230, 230 e 410 px. Ganchos de gelo a 90 px acima dos beirais. |
| Umbra | −4.540 a −3.280 | −3.200 | Lajes de 300 × 30 px com topos em y = −3.490 e −3.780. A face inferior da segunda recebe o filete de apoio. |
| Patamar do topo | y = −4.070 | y = −4.070 | Apoio de 600 px. Eixo da Máquina em x = 2.400 e alavanca em x = 2.170. |

Os 800 px são o módulo gráfico. As durações das faixas seguem a UM05 e a cena. O esquema indica um desnível nominal de 3.600 px, com topo em y = −4.560. Na cena, o teto interno deixa 3.580 px visíveis até y = −4.540. O JSON registra os dois limites e as coordenadas de todos os apoios e ganchos. As peças funcionais usam a geometria original e coexistem com a faixa cenográfica da dobra vizinha nas duas passagens indicadas na UM05.

## Paleta de materiais

| Material | Amostras de referência | Função |
| --- | --- | --- |
| Aço do Hélix | `#0A1220` · `#141B26` · `#1E2A3A` · `#3A4A5E` · `#253045` | Cavidade, face, junta e recorte frio. |
| Hélix energizado | `#E8F4FF` · `#2EC7E6` | Luz fria do Hélix. O ciano de interação aparece nos marcadores do jogo. |
| Verdâmia | `#172D35` · `#1F4043` · `#375C58` · `#70936F` · `#A6E05A` | Raiz e musgo verde-azulados, com verde mais claro nas arestas dos cogumelos. |
| Ferrumgrado | `#2B2126` · `#48302E` · `#754339` · `#AD7050` · `#F2B24C` | Cavidades de metal frio, chapas oxidadas e âmbar de referência da dobra. |
| Nivária | `#202A40` · `#2D4965` · `#42668A` · `#81A8C6` · `#D8EBFF` | Gelo azul em planos, quina clara e ganchos. |
| Umbra | `#1A1730` · `#2C2650` · `#4A3F7A` · `#B98CFF` | Rocha-vazio e filete de apoio violeta. Filete de até 8 px no PNG, 4 px no jogo. |

## Régua DA-02 e receita DA-03

| Medida | Meta | Resultado |
| --- | --- | --- |
| R1 · escala | UM05, arte a 2× e escala uniforme | Aplicação a 0,5× nos dois eixos. Daymon medido com 91 px nas 16 vistas. Geometria do Poço conferida no Godot. |
| R2 · distinção das formas | Formas reconhecíveis na escala de jogo | Fora do escopo de terreno. A referência de escala foi o Daymon, inclusive invertido na prova de Umbra. |
| R3/R9 · contorno | Azul frio, borda fina em estrutura | Referências `#101923`, `#1D2A3C` e `#253045`. As bordas das estruturas são pintadas como arestas e planos. Perímetro traçado, mediana e P90 da espessura ficam sem medição. |
| R4 · tons e cores efetivas | Dois a três planos dominantes por material | Planos principais de sombra, face e recorte, com variações locais de pintura. As peças de cenário têm mais de um material. A contagem das cores efetivas por figura fica fora do escopo. |
| R5 · saturação | S médio 0,20–0,55 e até 10% da área sólida com S > 0,80 | S médio 0,232–0,519. Maior área sólida com S > 0,80 de 0,002%. Amostra com alfa ≥ 95%. |
| R6 · luma da faixa de fundo | Y′ ≤ 0,20 | 0,058–0,126 para o fundo na faixa jogável. Com terreno e apoios, o pico é de 0,196. |
| R6 · contraste do personagem | ΔY′ ≥ 0,10 em pelo menos ⅔ do contorno | 71,2–100,0% do contorno nas 16 vistas, incluindo a pose invertida em Umbra. |
| R7 · foco de inimigo | Fora do escopo de terreno | Peças de apoio e cenário. |
| R8/R10 · função e construção | Material legível e luz coerente | Arestas frias no Hélix, volume orgânico em Verdâmia, chapas oxidadas em Ferrumgrado, planos de gelo em Nivária e filete violeta nas faces de apoio de Umbra. |
| R11/C5 · montagem | Colisões e apoios casados, encaixe vertical | As cinco peças repetíveis têm diferença máxima de 0 em RGBA entre suas linhas de encaixe. Colisões, patamar, chaminé e oito pontos de gancho conferidos na cena. |
| C2 · valores | Luma de tela 0,08–0,18, terço de cima ≤ 0,15 e corpo acima do joelho com ΔY′ ≥ 0,10 | Diferença acima do joelho 0,345–0,460. Terço superior acima de 0,15 em recortes de Ferrumgrado e Nivária. |
| C3 · estrutura | Densidade de borda 0,04–0,11 e área lisa ≤ 0,60 | Densidade abaixo de 0,04 em recortes de Umbra. Área lisa acima de 0,60 em recortes de Umbra. |

| Trecho (4 posições) | Fundo jogável Y′ | Contorno com ΔY′ ≥ 0,10 | Tela Y′ | Terço superior Y′ | Bordas com peças / só fundo | Área lisa |
| --- | ---: | ---: | ---: | ---: | ---: | ---: |
| Verdâmia | 0,096–0,126 | 88,6–100,0% | 0,114–0,156 | 0,075–0,149 | 0,073–0,101 / 0,018–0,032 | 0,283–0,371 |
| Ferrumgrado | 0,059–0,069 | 79,5–98,2% | 0,082–0,118 | 0,082–0,165 | 0,055–0,065 / 0,004–0,005 | 0,431–0,440 |
| Nivária | 0,072–0,095 | 82,2–90,0% | 0,114–0,152 | 0,074–0,205 | 0,048–0,070 / 0,004–0,006 | 0,366–0,459 |
| Umbra | 0,058–0,099 | 71,2–100,0% | 0,087–0,097 | 0,071–0,097 | 0,021–0,029 / 0,000–0,001 | 0,502–0,611 |

As medições usam capturas do Godot sem HUD, a máscara isolada de Daymon e o contraste local em vizinhança de 9 × 9 px. O fundo jogável é a faixa de 900 px de largura no terço inferior. A densidade de bordas usa o gradiente de Sobel e a área lisa usa blocos de 40 × 40 px. A segunda medida de bordas isola o fundo. A prova não usa uma camada independente de primeiro plano que possa ser ocultada separadamente.

A montagem foi renderizada numa cópia local do jogo com as colisões originais e poses fixas. A prova valida alinhamento, emendas e leitura nas posições registradas. Jogar a subida completa com perseguição, gatilhos e efeitos fica pendente para a integração. A arte, a prancha de aprovação e o JSON compõem a entrega publicada.

## SHA-256

| Arquivo | SHA-256 |
| --- | --- |
| `CC53_ancoras.json` | `6eaf9ba1581f5c6cefca6bfb808ef172eb1482ce13aba8b4d9b61060f1d5724f` |
| `CC53_beiral_ferrumgrado_180.png` | `a752e1528eb6fdde6b584cf71c751e20d1df82dcbb19223a7c064cce5b6c9a64` |
| `CC53_beiral_ferrumgrado_270.png` | `1e9b84dd25df204ee09d88105089139edf46edcabdefda6c9c27fe43e982f0fc` |
| `CC53_beiral_nivaria_230.png` | `ede6675537bc3171d44fb1aaa4a342509bb90b73912418ae40f27a572ec5ba09` |
| `CC53_beiral_nivaria_410.png` | `c864f5eb94fe3b7d7eda4cbf7c3684a88d450731f9dbd07324fa470e6358682a` |
| `CC53_cena.png` | `c2494bfd0245889638c57c425667d7357fa345fcc0bc918c48c2cf89937659c6` |
| `CC53_gancho_gelo.png` | `9e3113900263ea1ffe3a5d94a96df45244cce3316c849e06502b068f589d3362` |
| `CC53_laje_umbra_chao.png` | `5f9856d2223f3f598a373c85bb2fc0ae0b65773154d2f3f0129107be51de1c29` |
| `CC53_laje_umbra_teto.png` | `3d80b84b520bee9ffcae1035f5db4478e758f24052a258b4345f5dc70e53b4ca` |
| `CC53_paredes_maquina.png` | `e9339c9bc8c1cf27f92754a8b106a49bd47c6a53440a1873f1ff9acd5b15f28e` |
| `CC53_patamar_topo.png` | `28ae7b2a9581c01d7e9bc150dc4be1a9015e2c49d3ff58dffa7c4ecc6e42c79a` |
| `CC53_transicao.png` | `b5134dd535ace9a7b2fcc19a663ea79a14b7d596f1da8896a530c8e1cde9c483` |
| `CC53_trecho_ferrumgrado.png` | `c882984f3f990cdd352a75db70ad05273e94286289545b69e70725b79116edfb` |
| `CC53_trecho_nivaria.png` | `aa55c4d2d95823259eb13ca8b1935b4b0e957d119e25e662aed3c2f99acd7799` |
| `CC53_trecho_umbra.png` | `fa323544a54e6f39caed00bee92148166a4c67bf044499ffb57abe40405d1e50` |
| `CC53_trecho_verdamia.png` | `c2b839d98bc7dd35879cb8418dc8e4f473c4fe1c6f00159ce1c917e6696c4b7e` |
| `CC53_trilho_magnetico.png` | `a7e1529fa00f8ed1075751328444a82cd3b70290fff9690c505c3ede8922b294` |
