# UM02 — Inimigos de Umbra

**Estado** · Ficha aprovada por João Marcelo em 01/12/2026.
**Projeto** · Warp Fracture · Umbra, fase 4 · 1º de dezembro de 2026.
**Base** · `dev/fase-final`, commit `12ac0b9`. UM00 e UM01 aprovadas.

**Nome no jogo** · Enguia do Vazio é o nome adotado na UM02 para o inimigo chamado Rasga-Vão no pedido. O rasgo continua sendo a abertura na parede. O nome pode ser aplicado ao texto de jogo e ao roteiro na integração. Os identificadores de código seguem os existentes.

## Arquivos

| Arquivo | Conteúdo |
|---|---|
| `UM02_ficha_inimigos_umbra.png` | Sombra Imitadora, Olho Farol e Enguia do Vazio com perfil à direita e vista frontal. Sombra surgindo e se desfazendo em três passos. Olho em alerta e fechado, cone dourado destacado. Enguia em quatro estados do rasgo, aviso, bote e preso. Paleta, âncoras e escala relativa ao Espectro. |
| `UM02_comparacao.png` | Linha de escala com Daymon, Espectro, Rastejador e Drone, montagem no Jardim de Faróis e checagem de leitura dos ataques. |

PNG RGB de 1536 × 1024 px com fundo `#120E24`. Os dois arquivos retornaram `OK` para as dimensões em `tools/fluxo/check_art.py`. As pranchas são referências para UM30–UM32. O cone aparece isolado na ficha para orientar a peça de efeito dessa etapa.

## Escala e âncoras

D = 400 px. Projeção para jogo 0,2275×. A = altura e L = largura da caixa com alfa ≥ 50%, sem iluminação, partículas ou rasgo. O rasgo em escala de autoria mede 90 × 240 px, ou 0,60 D de altura. A Sombra reutiliza a geometria lateral e frontal aprovada na UM01, incluindo o apoio de 8 px abaixo da barra. A faixa de autoria da comparação usa 70% para caber na prancha. A montagem inferior usa as dimensões de jogo.

| Inimigo lateral | A (px) | L (px) | A/D | L/D | L/A | S médio | Área com S > 0,80 |
|---|---:|---:|---:|---:|---:|---:|---:|
| Sombra Imitadora | 340 | 130 | 0,850 | 0,325 | 0,382 | 0,351 | 0,0% |
| Olho Farol | 244 | 304 | 0,610 | 0,760 | 1,246 | 0,320 | 0,0% |
| Enguia do Vazio | 132 | 400 | 0,330 | 1,000 | 3,030 | 0,364 | 0,0% |

| Marca | Posição na ficha (x, y) |
|---|---:|
| Sombra · apoio lateral | (139, 479) |
| Olho · centro | (669, 279) |
| Olho · pupila e origem do cone | (756, 286) |
| Enguia · boca lateral | (1445, 308) |
| Enguia · saída no bote | (1089, 770) |
| Enguia · boca no bote | (1226, 777) |
| Enguia · saída no preso | (1326, 770) |

As posições referem-se às cruzes do PNG, no tamanho exibido em cada quadro. Na sequência da Enguia, alinhar a saída do corpo à abertura direita do rasgo. O Olho usa sua pupila como origem do cone, com abertura de 50° e alcance de 300 px de jogo. O aviso vermelho do rasgo dura 0,6 s, e a Enguia fica presa por 1,8 s depois do bote.

## Paleta e régua DA-02

| Material ou função | Hex |
|---|---|
| Manto da Sombra Imitadora | `#1D1728` · `#3D2F4D` · `#8C789E` |
| Pálpebras de pedra do Olho Farol | `#4C3E60` · `#69618B` · `#9C9ABC` |
| Corpo da Enguia | `#21182E` · `#624F76` · `#8F78A1` |
| Cavidade do rosto, da pupila e da boca | `#101923` |
| Olhos, pupila e aviso do rasgo | `#E0303A` |
| Luz estrangeira | `#FFE9A8` e halo de referência `#FFD27A` |
| Rasgo inerte | Rocha-vazio da UM00 com violeta dessaturado no corte |

| Critério | Meta | Resultado |
|---|---|---|
| R1 · Escala | Sombra 0,85 D. Olho L ≥ 0,70 D. Enguia L ≈ 1,0 D. | 0,85 D de altura da Sombra, 0,76 D de largura do Olho e 1,00 D de comprimento da Enguia. No jogo, a Sombra mede 77 px de altura e o Olho e a Enguia medem 69 e 91 px de largura, respectivamente. |
| R3 e R9 · Contorno externo | Traço frio até 50% do perímetro, mediana ≤ 4 px e P90 ≤ 6 px quando houver traço | 0% do perímetro com traço escuro aplicado nas três figuras. Espessuras não se aplicam. As cavidades usam `#101923`. As faces de sombra atingem parte da borda como preenchimento. |
| R4 · Tons e cores efetivas | 2–3 tons por material dominante, até 12 cores por figura | Três tons por corpo, uma cavidade e uma cor de foco por inimigo. Cinco cores no perfil, excluindo antialias. |
| R5 · Saturação | S médio 0,20–0,55 e até 10% da área com S > 0,80 | Todos os corpos dentro da faixa. Vermelho de perigo S = 0,786 e dourado do cone S = 0,341. Cone, halo e aviso de parede são efeitos. |
| R6 · Cena | Luma do fundo ≤ 0,20. Diferença absoluta de luma ≥ 0,10 em pelo menos ⅔ do contorno. | As 12 montagens atingiram a meta nos recortes selecionados. Mínimos de 76,9% para a Sombra, 92,7% para o Olho e 72,0% para a Enguia. |
| R7 · Foco | Área de 4–10% ou exceção com leitura a ~90 px, ΔY′ ≥ 0,20 e eixo menor ≥ 2 px na escala de jogo | Os três perfis atingiram contraste e tamanho mínimos. Os olhos da Sombra ocupam menos de 4% e preservam o recorte oval da forma copiada. A leitura dos olhos vermelhos foi conferida na comparação estática. |
| R11 · Leitura no jogo | Escala uniforme, correspondência de pivô e leitura do ataque | Montagens estáticas mostram o ciano do Espectro e o vermelho da Sombra à mesma escala. O aviso do rasgo antecede o bote. O cone aponta a partir da pupila. Os tempos de aviso e as colisões ainda dependem da integração no Godot. |

### Contraste dos focos

Área relativa à máscara sólida. A diferença de luma compara o núcleo vermelho com seu entorno no corpo, sem contar halo. A caixa em escala de jogo mede o núcleo vermelho após redução uniforme.

| Inimigo | Área do foco | Luma do núcleo | Luma do entorno | ΔY′ | Caixa a 0,2275× (px) |
|---|---:|---:|---:|---:|---:|
| Sombra Imitadora | 1,4% | 0,329 | 0,106 | +0,223 | 3 × 7 |
| Olho Farol | 4,4% | 0,336 | 0,107 | +0,229 | 9 × 19 |
| Enguia do Vazio | 4,0% | 0,334 | 0,113 | +0,222 | 8 × 8 |
| Sombra Imitadora, frontal | 2,5% | 0,330 | 0,103 | +0,228 | 10 × 7 (par) |

### Contraste contra os fundos aprovados

Valores por figura em **fração da borda com |ΔY′| ≥ 0,10 / ΔY′ médio**. As medições usam Y′ sRGB, janelas de 9 px no perímetro e anel externo de 2 a 8 px, conforme `tools/scene_metrics.py`.

| Fundo | Luma média | Sombra Imitadora | Olho Farol | Enguia do Vazio |
|---|---:|---:|---:|---:|
| Margem do Vazio | 0,124 | 87,9% / +0,183 | 100,0% / +0,323 | 81,2% / +0,312 |
| Jardim de Faróis | 0,139 | 76,9% / +0,158 | 97,8% / +0,332 | 72,0% / +0,250 |
| O Instante | 0,137 | 81,5% / +0,171 | 92,7% / +0,311 | 81,2% / +0,294 |
| Coração de Umbra | 0,116 | 89,0% / +0,184 | 100,0% / +0,361 | 80,1% / +0,297 |

O Jardim de Faróis foi o recorte de pior leitura para Sombra e Enguia. O Instante foi o pior para o Olho. As posições foram fixadas na montagem para medir a leitura nos trechos de referência. A Sombra e o Espectro compartilham deliberadamente a silhueta pela mecânica de imitação. O corpo frio da Sombra fica sem costuras e com foco vermelho. No perfil só fica exposto o olho do lado voltado à câmera.

## Referências

- `Folha de Inimigos do Laboratório Hélix.png` e `Ficha de Personagem Daymon Sagan.png` em `arte_original/00_Referencias_oficiais/`. A primeira forneceu os recortes de Rastejador e Drone.
- `colaboracao/entregas/VD_verdamia/E0_inimigos.png`, `E1_pedra_musgo.png` e a paleta da UM00.
- Ficha do Espectro em `colaboracao/entregas/UM01/`. A Sombra adapta as máscaras de corpo lateral e frontal da UM01.
- Pedido UM02 e roteiro `docs/fases/umbra_final/roteiro_fase4_e_final.md`, seções 4, 6 e 8.2.

## SHA-256

- `UM02_comparacao.png` · `7085715cdebffd643ad1c4c0ff3ceed59857c73284cf3b54e71450c06913cb6e`
- `UM02_ficha_inimigos_umbra.png` · `d66288615dfeb863eeeb98516549ec8a79f78a5199c168f26ce04823eaf1779e`
