# UM55 — Terreno completo de Umbra

**Estado** · Aprovada por João Marcelo em 02/12/2026.

**Referências** · DA-01 a DA-04, UM00 aprovada em 01/12/2026, conjunto de Verdâmia em `assets/verdamia/terreno/` e geometria de Umbra na `dev/fase-final`. A prova visual usa o sprite de Espectro da UM10 a 77 px, equivalente a 0,85 × Daymon de 91 px.

## Arquivos

| Arquivo | Dimensões | Uso |
|---|---|---|
| `UM55_terreno.png` | 3.072 × 1.408 px · RGBA | Atlas com 12 peças, em três faixas. Cada peça tem uma célula de dimensões indicadas abaixo. |
| `UM55_cena.png` | 1.920 × 1.080 px · RGB | Montagem no Godot de chão e teto, ensaio de encaixe entre peças e sobreposição na faixa do Coração da UM00. |

## Grade e âncoras

A origem do atlas é o canto superior esquerdo. Os pontos e intervalos de apoio são **locais a cada célula**. A 0,5×, divida todas as coordenadas locais por dois. As peças sem apoio indicam a face de encaixe. O corpo da rocha recebe filete violeta apenas nas superfícies de pouso. No teto, o filete acompanha a face inferior.

| Peça | Origem da célula | Tamanho | Linha ou ponto local de montagem |
|---|---:|---:|---|
| Topo repetível | (0, 0) | 512 × 256 px | y = 40 nos encaixes. O perfil do meio varia entre y = 37 e 43. |
| Teto repetível | (512, 0) | 512 × 256 px | y = 215 nos encaixes. O perfil inferior varia entre y = 212 e 218. |
| Face / subsolo repetível | (1.024, 0) | 512 × 512 px | (0, 0), junção superior. Repete nos dois eixos. |
| Parede lateral | (1.536, 0) | 512 × 512 px | (113, 0) na face lateral. O lado direito é o encaixe maciço. Repete na vertical. |
| Laje caída do Hélix | (2.048, 0) | 512 × 256 px | Contato nominal de (65, 38) a (446, 38). Perfil y = 38–42. |
| Canto interno | (2.560, 0) | 512 × 384 px | Encontros (0, 76) e (511, 40). Liga dois apoios separados por 18 px de jogo. |
| Base da ilha | (0, 512) | 512 × 384 px | (0, 0) na junção com a face. O corpo afina em fragmentos na parte inferior. |
| Canto esquerdo | (512, 512) | 512 × 384 px | Encaixe de topo (511, 40). Extremidade visual desce até y ≈ 60. |
| Canto direito | (1.024, 512) | 512 × 384 px | Encaixe de topo (0, 40). Extremidade visual desce até y ≈ 60. |
| Ilha pequena P | (0, 896) | 1024 × 512 px | Contato nominal de (357, 51) a (665, 51). Perfil y = 51–56. |
| Ilha pequena M | (1.024, 896) | 1024 × 512 px | Contato nominal de (274, 51) a (751, 51). Perfil y = 51–56. |
| Ilha pequena G | (2.048, 896) | 1024 × 512 px | Contato nominal de (161, 51) a (864, 51). Perfil y = 46–56. |

O filete usa `#B98CFF`. A faixa tem largura nominal de 10 px no atlas e 5 px em jogo. A aferição de cor e alfa encontrou 9–10 px de núcleo por coluna no centro dos apoios, equivalente a 4,5–5,0 px antes da filtragem. A crosta das faixas modulares mede 40 px no atlas e 20 px em jogo. As bordas de encaixe ficam alinhadas na mesma cota. A variação na parte visível mantém o relevo. Para a montagem de colisão, os pontos são os da tabela e o perfil pintado pode ser amostrado na faixa onde o alfa se torna sólido.

### Decisões de montagem

A lista do pedido soma 11 itens ao contar os três tamanhos de ilha separadamente. Foi incluído um canto interno para completar as 12 peças pedidas. As dimensões especificadas para topo, teto, face, base, cantos e ilhas foram mantidas. A parede usa célula de 512 × 512 px e a laje usa célula de 512 × 256 px. A prancha UM00 fornece âncoras para as amostras da ficha. As âncoras desta tabela foram medidas no atlas de produção.

Topo, teto, face, parede, base e cantos encostam no limite da célula apenas nos encaixes previstos. Ilhas e laje têm margens transparentes em todas as bordas. A amostra de laje é aço largado no Instante. Seu filete violeta marca a área pousável. O azul gelo usado em outras peças de Umbra pertence aos recortes de aço e Destroços, como mostrado na UM00.

## Paleta de produção

| Grupo | Hex de referência | Aplicação |
|---|---|---|
| Rocha-vazio | `#1A1730`, `#2C2650`, `#4A3F7A` | Casca e planos da rocha, com sombra profunda nas bases. O ponto comum de emenda é `#1F1B39` após arredondamento RGB. |
| Apoio | `#B98CFF` | Faixa de pouso no chão, no teto e na laje. |
| Aço do Hélix | `#3A4A5E`, `#5B6B80`, sombra `#212938` | Faces da laje caída e suas quebras. |

A pintura usa os hex aprovados como bases. A mistura de faces e o antialias produzem transições no PNG.

## Aferição DA-02 e DA-03

| Régua | Meta | Resultado |
|---|---|---|

| R1 / C4 · Escala | Ativos a 2×. Apoio de 4–6 px, crosta de 16–24 px em jogo. | 0,5× na prova. Apoio nominal de 5 px e crosta de 20 px. |
| R2 · Forma | Personagem legível no contexto da fase. | Espectro de 77 px nas quatro capturas do Godot, com poses no chão e no teto. |
| R3 / R9 · Contorno | Contorno estrutural fino e frio quando aplicado. | O terreno usa faces pintadas. Traço escuro externo dedicado em 0%. O filete é sinalização de apoio. |
| R4 · Tons | Dois ou três planos de material dominante. | Rocha e aço em três planos dominantes. Limite de cores de figura inaplicável ao cenário. |
| R5 · Saturação | S médio 0,20–0,55 e até 10% de S > 0,80. | S médio entre 0,337 e 0,523 nas 12 células, medido em alfa ≥ 96%. Área acima de 0,80 de 0,0%. |
| R6 / C2 · Valores | Luma jogável ≤ 0,20. Diferença de luma ≥ 0,10 em ⅔ da borda. | Todas as capturas passam. Contorno nas provas do Godot entre 80,4% e 100,0%. Faixa da UM00 entre 96,6% e 100,0%. |
| R7 · Foco | Sinal de ataque de inimigo. | Inaplicável ao terreno. |
| R8 / C7 · Paleta | Uma família dominante e cores de função distintas. | Apoio violeta. Rocha e aço frios. |
| R10 / C5 · Construção | Crosta e subsolo distintos. Cantos e emendas conferidos. | Crosta com filete contínuo e corpo em aço ou rocha. A base afina em fragmentos. |
| R11 · Montagem | Arte conferida em escala e no contexto do jogo. | 12 interfaces com diferença máxima de 0/255 em RGBA no atlas e a 0,5×. Topo, teto e face montados no Godot. |
| C3 · Estrutura | Densidade 0,04–0,11 e área lisa até 60% no conjunto da cena. | A vista invertida da Margem e a do Coração ficaram abaixo da densidade. O Coração também passou do limite de área lisa. |

### Capturas no jogo e prova UM00

Godot 4.7.2, janela de 1.280 × 720 px, câmera com zoom 1,1. A luma jogável foi medida no recorte y = 130–689 sem personagem. A máscara de personagem isolada tem 77 px de altura. As métricas seguem `tools/scene_metrics.py`. Topo e teto usaram os retângulos jogáveis existentes na prova. O encaixe de cantos, parede, subsolo e base foi aferido no atlas e na prancha. As linhas pequenas da prancha assinalam junções.

| Área | Y′ tela | Y′ faixa jogável | Contorno legível | ΔY′ médio | Densidade de bordas | Densidade sem primeiro plano | Área lisa |
|---|---:|---:|---:|---:|---:|---:|---:|
| Margem no piso | 0,106 | 0,102 | 99,4% | 0,345 | 0,0434 | 0,0434 | 46,3% |
| Margem invertida | 0,082 | 0,082 | 100,0% | 0,341 | 0,0293 | 0,0293 | 53,2% |
| O Instante | 0,112 | 0,114 | 80,4% | 0,311 | 0,0451 | 0,0451 | 34,6% |
| Coração invertido | 0,093 | 0,094 | 99,4% | 0,319 | 0,0350 | 0,0350 | 63,1% |

A faixa do Coração da UM00 era a de menor contraste para o Espectro no estudo aprovado. Nela, a prova adicional mede **96,6% no chão e 100,0% no teto**.

## Aprovação e pendências

Aprovação explícita de João Marcelo recebida em 02/12/2026. A prova no Godot usa a geometria retangular existente e os módulos repetíveis montados em uma cópia local. Colisões com perfil individual das três ilhas, laje e cantos, além da montagem final da fase com todas as decorações, ficam para a integração. As variantes com e sem primeiro plano têm a mesma densidade nas quatro capturas porque o protótipo ainda não tem uma camada frontal independente nesses trechos.

Entrega registrada em `colaboracao/STATUS.md`.

## SHA-256

| Arquivo | SHA-256 |
|---|---|
| `UM55_terreno.png` | `0d61183416c26e852557f454cb4e91db6b8153545de16499af3fc543405e3d54` |
| `UM55_cena.png` | `a55c92a340a3e3b7413d3eeac30490844a22059b0d81b703fcc860814aa13ba2` |
