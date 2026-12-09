# UM00 — Prancha de referência de Umbra

**Estado** · Aprovada por João Marcelo em 01/12/2026.
**Projeto** · Warp Fracture · Fase 4 · Arte de referência · 1º de dezembro de 2026.
**Base consultada** · `dev/fase-final`, revisão `a03a3a8`.

## Arquivos

| Arquivo | Conteúdo |
|---|---|
| `UM00_prancha_umbra.png` | Quatro cenas laterais e leitura em cinza, amostras dos materiais, quatro superfícies com apoio marcado, poeira ascendente e paletas. |
| `UM00_comparacao.png` | As quatro zonas ao lado dos mesmos recortes do Hélix e de Verdâmia. Silhueta de Daymon com 91 px de altura em cada quadro e teste em salto dentro do feixe. |

Os dois arquivos são PNG RGB de 1536 × 1024 px. As faixas coloridas de Umbra medem 716 × 171 px. A verificação de dimensões com `tools/fluxo/check_art.py` retornou `OK` nos dois arquivos.

## Escala e âncoras

Coordenadas da imagem, com origem no canto superior esquerdo e posições no formato (x, y).

| Amostra | Posição de referência |
|---|---:|
| Daymon em escala de autoria | 400 px de altura. Topo na linha y = 131 px e apoio em (937, 531). |
| Ilha de chão | (937, 531), alinhada ao apoio do Daymon. |
| Teto invertido | (1141, 264), na face inferior. |
| Ponte de Sombra sólida | (1170, 502). |
| Destroço-plataforma | (1388, 504). |

Os apoios da comparação ficam em (416, 273), (444, 458), (391, 665) e (464, 869), na ordem das zonas. O recorte de salto mantém o Daymon a 91 px, com os pés em (145, 1002).

## Paleta de produção proposta

Os valores abaixo são amostras RGB exatas para produção. As cenas e as amostras pintadas têm variações de tom e de transparência.

| Material | Amostras |
|---|---|
| Vazio e névoa | `#07060F` · `#120E24` · `#2A1B4D` |
| Rocha-vazio | `#1A1730` · `#2C2650` · `#4A3F7A` |
| Ponte de Sombra | `#1C1538` corpo · `#3B2B70` trama |
| Membrana de fratura | `#8B5CF6` em transparência |
| Luz estrangeira | `#FFE9A8` fonte e feixe · `#FFD27A` halo |
| Aço congelado do Hélix | `#3A4A5E` · `#5B6B80` · `#9FD8FF` recorte parado |
| Verdâmia à deriva | `#18353B` · `#2B565B` · `#508487` |
| Nivária à deriva | `#202B45` · `#394C67` · `#637894` |

| Função | Hex |
|---|---|
| Borda de apoio no chão e no teto | `#B98CFF` |
| Luz estrangeira que causa dano | `#FFE9A8` · `#FFD27A` |
| Sinal de perigo dos inimigos | `#E0303A` |
| Destino Umbra e suas fraturas | `#9D6BFF` |
| Marca do Traje Âncora | `#39E6FF` |
| Rachadura do Eco na luta final | `#C04BFF` |

## Evidência da DA-02 e da DA-03

**Método.** Medições nas faixas compostas, sem texto ou figura, com Y′ sRGB conforme `tools/scene_metrics.py`. As colunas por região indicam recortes da composição achatada. O recorte central vai de um terço a 84% da altura. O contraste de perímetro mede a fração válida da borda com diferença absoluta ≥ 0,10 em janelas de 9 px. O ΔY′ médio do Espectro compara a parte acima dos joelhos com o anel de 2 a 8 px ao redor. Foi usado um gabarito de 77 px a partir do desenho provisório de `scripts/um_art.gd`, na proporção de 0,85 D prevista para a UM01.

| Zona | Faixa inteira | Terço alto | Região jogável | Terço baixo | Borda de Daymon | Borda do Espectro de teste | ΔY′ médio do Espectro |
|---|---:|---:|---:|---:|---:|---:|---:|
| Margem do Vazio | 0,124 | 0,097 | 0,141 | 0,139 | 100,0% | 23,1% | +0,100 |
| Jardim de Faróis | 0,139 | 0,097 | 0,168 | 0,161 | 100,0% | 11,5% | +0,068 |
| O Instante | 0,137 | 0,117 | 0,143 | 0,164 | 100,0% | 27,9% | +0,087 |
| Coração de Umbra | 0,116 | 0,099 | 0,119 | 0,139 | 100,0% | 10,6% | +0,075 |

| Zona | S médio da faixa | Área com S > 0,80 | Densidade de bordas | Área lisa |
|---|---:|---:|---:|---:|
| Margem do Vazio | 0,635 | 0,2% | 0,086 | 20,6% |
| Jardim de Faróis | 0,595 | 0,0% | 0,069 | 7,4% |
| O Instante | 0,611 | 0,2% | 0,134 | 1,5% |
| Coração de Umbra | 0,633 | 0,0% | 0,063 | 10,3% |

| Critério | Meta | Resultado |
|---|---|---|
| DA-02 R4 · Tons por material | 2–3 no material sólido dominante | 3 cores de rocha e aço, 2 de tecido e luz. A membrana usa 1 cor-base com transparência. As amostras pintadas têm variação adicional nas facetas. |
| DA-02 R5 · Saturação | S médio de sólidos entre 0,20 e 0,55. Até 10% com S > 0,80 | S médio aproximado dos pixels opacos de rocha 0,544–0,551, ponte sólida 0,595, aço 0,443, fonte 0,494 e vestígio 0,501. Nenhuma dessas amostras opacas excedeu S > 0,80. A ponte sólida passa do teto de S médio. Ponte iluminada e membrana foram excluídas da amostra opaca por serem translúcidas. |
| DA-02 R6 · Luma | Fundo jogável ≤ 0,20 | As quatro faixas estão entre 0,116 e 0,139. Os recortes do Hélix e de Verdâmia medem 0,132 e 0,188. O recorte fechado dentro do feixe do Jardim mede 0,219. |
| DA-02 R6 · Contraste de perímetro | Diferença de ≥ 0,10 em pelo menos ⅔ da borda | Daymon atingiu 100% nas quatro faixas e no recorte do feixe. O gabarito do Espectro atingiu 10,6–27,9% nas quatro faixas e 35,6% dentro do feixe. |
| DA-02 R3 e R9 · Contorno | Traço frio, quando aplicado | As amostras de cenário separam as faces por valor. Hex de contorno externo não se aplica. A linha violeta é a sinalização de apoio. |
| DA-03 C2 · Valores | Luma 0,08–0,18 por tela e até 0,15 no terço alto | As quatro faixas compostas atingem as faixas-alvo. |
| DA-03 C3 · Estrutura | Densidade 0,04–0,11 e área lisa ≤ 0,60 | As medições nas faixas ficaram dentro da referência, exceto a densidade de 0,134 em O Instante. Os destroços e seus rastros concentram as bordas. |

A linha de apoio aparece na comparação em escala de jogo, incluindo o teto. O dourado fica concentrado nas lentes e nos feixes. Há pequenos filetes azulados em duas torres do estudo. Na paleta funcional de produção, o ciano do Traje Âncora permanece reservado para Daymon e Espectro.

As pranchas são composições achatadas. A luma independente por camada, a repetição do teste de estrutura sem primeiro plano e a leitura em movimento dependem da montagem no jogo. O manto provisório pede recorte mais claro nas sombras e uma nova medição por fundo na UM01. Os hex da paleta servem como referência para essa revisão.

## Referências do projeto

- `docs/fases/umbra_final/esboco_umbra.png` e roteiro da fase 4.
- DA-01, DA-02, DA-03 e DA-04 em `colaboracao/entregas/00_padrao_visual/`.
- Ficha oficial do Daymon, Prancha de Elementos e Folha de Inimigos de Hélix em `arte_original/00_Referencias_oficiais/`.
- Em Verdâmia, `E1_pedra_musgo.png`, `E1_cogumelo_gigante.png`, `E1_arco_templo.png` e `E1_tronco_plataforma.png`.
- `GL00_prancha_nivaria.png` e a comparação da GL00.
- Capturas do Hélix e de Verdâmia de `docs/auditoria_cena/comparacao_cenas.png` e perfil de espera do sprite em `assets/personagens/daymon/daymon_sheet.png`.

## SHA-256

- `UM00_prancha_umbra.png` · `4250bb94efaf6907f5340a6d188e17a11310dccc9015e094b373ffbc24a04273`
- `UM00_comparacao.png` · `8cb341a8208df146835ad9cfc2e6a577cb52893dc7791b35b7c30a201fb0429c`
