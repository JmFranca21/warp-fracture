# UM01 — Espectro

**Estado** · Ficha aprovada por João Marcelo em 01/12/2026.
**Projeto** · Warp Fracture · Umbra, fase 4 · 1º de dezembro de 2026.
**Base do pedido** · `dev/fase-final`, revisão `d68298c`. UM00 aprovada em 01/12/2026.

## Arquivos

| Arquivo | Conteúdo |
|---|---|
| `UM01_ficha_espectro.png` | Frontal, lateral direita e três quartos. Planando, invertido, Atravessar, Toque Drenante e Eclipse. Três estágios de Exposição, transformação em cinco passos, detalhes de construção e paleta. |
| `UM01_comparacao.png` | Daymon, Espectro e Eco A0 em proporção de autoria e em silhueta. Matriz de contraste para três poses nos quatro recortes da UM00 e dentro do feixe. |

Ambos são PNG RGB de 1536 × 1024 px com fundo `#120E24`. O `check_art.py` do repositório retornou `OK` para as dimensões dos dois arquivos. As folhas UM10–UM14 usam esta ficha como referência após aprovação.

## Escala e âncoras

D = 400 px. A = altura da caixa da figura e L = largura, sem rastros ou efeitos. As reduções preservam a proporção.

| Pose | A (px) | L (px) | A/D | L/D | L/A |
|---|---:|---:|---:|---:|---:|
| Frontal | 340 | 156 | 0,850 | 0,390 | 0,459 |
| Lateral direita | 340 | 130 | 0,850 | 0,325 | 0,382 |
| Três quartos | 340 | 164 | 0,850 | 0,410 | 0,482 |
| Planando em escala de autoria | 196 | 360 | 0,490 | 0,900 | 1,837 |

A largura frontal fica em 0,39 D e atinge 0,41 D em três quartos. O perfil é mais estreito, com uma manga e uma mão à frente da outra. O pedido indicava aproximadamente 0,45 D em repouso. A largura do manto aberto chega a 0,90 D.

| Cruz | Posição na ficha em (x, y) | Uso |
|---|---:|---|
| Apoio da vista lateral | (385, 482) | 8 px abaixo da ponta mais baixa do manto. As três vistas têm a mesma linha de apoio. |
| Centro do capuz | (392, 185) | Referência para rotação, olhos e alinhamento do capuz. |
| Apoio invertido | (1332, 182) | Referência de teto na ficha, marcada sobre a borda de colisão. |
| Ponta da mão | (1347, 362) | Do eixo em (1254, 362) à ponta, 69,8 px projetados em escala de jogo. |

## DA-02 e DA-03

| Critério | Meta | Resultado |
|---|---|---|
| R1 · Altura e largura | ~0,85 D de altura, ~0,45 D de largura parado e até ~0,90 D aberto | 0,85 D de altura nas três vistas. 0,39–0,41 D de frente e em três quartos. 0,90 D planando. |
| R3 e R9 · Contorno escuro | Até 50% do perímetro externo, mediana ≤ 4 px e P90 ≤ 6 px quando houver traço escuro | 0% de contorno escuro aplicado como traço. As áreas escuras que chegam até a borda fazem parte dos planos de sombra. Espessuras de contorno escuro não se aplicam. O forro usa `#101923`. |
| R4 · Tons e cores | 2–3 tons no material dominante, até 12 cores efetivas | Três planos no tecido do manto e das mangas, um tom-base para o forro e um para olhos e costuras. Cinco cores efetivas, excluídos antialias e FX. |
| R5 · Saturação | S médio 0,20–0,55, área S > 0,80 até 10% | S médio aproximado de 0,457–0,468 nas vistas e no planar. Área S > 0,80 de 0%. A saturação HSV do ciano `#39E6FF` é 0,776. |
| R6 · Contraste | Diferença absoluta ≥ 0,10 em ⅔ do contorno. ΔY′ médio ≥ +0,10. | As 15 montagens a 77 px atingiram as duas metas. Mínimos de 78,9% e ΔY′ +0,189. |
| R10 · Construção | Leitura em planos e recorte frio | O recorte `#A8B8F0` cobre pelo menos ⅔ do perímetro nas poses medidas. O miolo em azul-noite e o forro dão profundidade dentro do feixe. |
| R11 · Montagem | Leitura em contexto e na escala de jogo | A montagem a 77 px distingue capuz, costuras e barra. O Eco A0 se distingue pelas pernas, cabelo e paleta roxa. O claro azul do Espectro se separa da borda violeta de apoio. A checagem é estática. |

| Pose | S médio | Área S > 0,80 | Borda coberta pelo recorte claro | Cores efetivas |
|---|---:|---:|---:|---:|
| Frontal | 0,464 | 0,0% | 95,9% | 5 |
| Lateral direita | 0,457 | 0,0% | 84,3% | 5 |
| Três quartos | 0,468 | 0,0% | 93,8% | 5 |
| Planando | 0,468 | 0,0% | 69,8% | 5 |

Saturação medida em pixels com alfa ≥ 95%. Cobertura do recorte estimada no perímetro de alfa > 50%, com tolerância de 2 px no recorte de origem e classificação pela cor de produção mais próxima.

### Contraste nos fundos da UM00

Cada célula de pose registra **perímetro com |ΔY′| ≥ 0,10 / ΔY′ médio**. A média de luma do fundo é a do recorte antes de inserir o personagem. A coluna invertida inclui o teto extraído da UM00. A pose planando foi medida a 77 px de altura para a matriz pedida e repetida a **82 × 45 px**, projeção aproximada de 360 × 196 px em escala de jogo. No quinto cenário, 100% da máscara das três poses de 77 px ficou dentro da projeção do feixe.

| Fundo | Luma · lateral e planar | Luma · invertido | Lateral · 77 px | Planando · 77 px | Invertido · 77 px | Planando · 82 px de largura |
|---|---:|---:|---:|---:|---:|---:|
| Margem do Vazio | 0,106 | 0,110 | 100,0% / +0,334 | 81,9% / +0,330 | 100,0% / +0,301 | 84,5% / +0,328 |
| Jardim de Faróis | 0,159 | 0,163 | 95,3% / +0,314 | 79,6% / +0,253 | 84,8% / +0,247 | 71,2% / +0,261 |
| O Instante | 0,145 | 0,149 | 98,2% / +0,324 | 82,7% / +0,310 | 98,2% / +0,262 | 83,1% / +0,310 |
| Coração de Umbra | 0,123 | 0,127 | 94,2% / +0,331 | 81,5% / +0,314 | 89,5% / +0,277 | 81,3% / +0,300 |
| Dentro do feixe | 0,211 | 0,208 | 78,9% / +0,189 | 79,6% / +0,203 | 80,1% / +0,221 | 68,5% / +0,201 |

As medições usam Y′ sRGB, com janelas de 9 px em volta do perímetro para a diferença local e anel externo de 2–8 px para o contraste médio, como em `tools/scene_metrics.py`. A média dá prioridade à porção da figura que contém o capuz, tanto de pé como invertida. O feixe tem luma local acima de 0,20 no recorte, como na UM00. Nenhum teste depende de trocar o ciano do Traje Âncora ou alterar a exposição do fundo. O Godot ainda usa o desenho provisório até a produção das folhas de animação.

## Paleta

| Material ou função | Hex |
|---|---|
| Forro do capuz | `#101923` |
| Sombra e miolo do manto | `#1C2944` |
| Plano médio, mangas e leitura das mãos | `#4C658B` |
| Recorte frio | `#A8B8F0` |
| Traje Âncora e olhos ovais | `#39E6FF` |

Os três estágios de Exposição usam FX de fumaça fria, borda branca e clarão. O ciano já existe no Eco A0 reproduzido na comparação. O Eco final usa magenta na rachadura conforme D13.

## Referências

- `Ficha de Personagem Daymon Sagan.png` e `Prancha de Elementos do Laboratório Hélix.png` em `arte_original/00_Referencias_oficiais/`.
- `D0_lince.png` e `E1_pedra_musgo.png` em `colaboracao/entregas/VD_verdamia/`.
- `A0_ficha_eco.png` e folhas A1–A5 em `colaboracao/entregas/`. A comparação usa as vistas laterais das fichas oficiais de Daymon e Eco A0.
- `UM00_prancha_umbra.png`, `UM00_comparacao.png` e medições em `colaboracao/entregas/UM00/`. A matriz usa recortes das quatro faixas da prancha e o atlas de origem para o interior do feixe.

## SHA-256

- `UM01_comparacao.png` · `06bee068cd3f1ad7340dda82ce13820e690a3b2d995b8211481645d5f63914c7`
- `UM01_ficha_espectro.png` · `a9d68b4f182bd325f469760c2608d9b6de22d0da4b9e2b57ad7e0fc507356578`
