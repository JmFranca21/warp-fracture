# CC71 — Quadros de história da Inversão

**Estado** · Aprovada explicitamente por João Marcelo em 07/12/2026.  
**Projeto** · Warp Fracture, cena C8. Destino em `colaboracao/entregas/CC71/`, branch `dev/fase-final`.  
**Base consultada** · `dev/fase-final` em `335867b`, DA-01 a DA-04, roteiro `docs/fases/umbra_final/roteiro_fase4_e_final.md`, seções do final interativo e da cena C8, e o desenho provisório de `scripts/cc_final.gd`.

## Ordem de exibição

Cinco PNGs novos em RGB opaco, 1.920 × 1.080 px, um quadro estático por arquivo. As falas, a barra da cena interativa, a duração e o fechamento dos portais são do jogo.

| Ordem | Arquivo | Ação |
|---:|---|---|
| 1 | `CC71_painel_1.png` | Tela dividida na vertical. Daymon, à esquerda, está iluminado pela Máquina. A arquitetura e a pose do Eco são espelhadas na metade escura. |
| 2 | `CC71_painel_2.png` | Em um plano contínuo, Daymon e o Eco encostam as mãos. Leve recorte frio na luva e na ponta dos dedos. A fumaça e a troca de cor do Traje Âncora continuam na dissolução prevista na EC107. |
| 3 | `CC71_painel_3.png` | Verdâmia em paz. Cogumelos, água parada e pequenas luzes verdes pontuais. |
| 4 | `CC71_painel_4.png` | Ferrumgrado. A esteira cruza duas fábricas em repouso entre as dunas. As chaminés estão sem fumaça. |
| 5 | `CC71_painel_5.png` | Nivária. A aurora rosa perde força e o amanhecer aparece entre as encostas azuladas, com uma estação ao fundo. |
| 6 | `../UM54/UM54_coracao.png` | Umbra quieta. Fecho dos quatro universos se curando. A textura aprovada do ponto zero entra com recorte central por câmera. |

O pedido enumera cinco painéis e também cita Umbra como o último dos quatro mundos. A ordem acima preserva as duas indicações. O quadro final referencia a UM54 existente, com 3.200 × 1.440 px. Para a composição de prova, o recorte do arquivo é (320, 0)–(2.880, 1.440), reduzido uniformemente a 0,75× para 1.920 × 1.080. A prancha comparativa inclui esse quadro. O arquivo de Umbra continua na entrega UM54.

## Cotas de montagem

O plano dos personagens usa 1,53× uniforme sobre as células da EC107. A altura de referência é D = 400 px para Daymon e 399 px para o Eco da UM03. A pose do toque usa o sexto quadro das duas fileiras de `EC107_mao.png`, com pontos de contato locais de (518, 241) e (498, 241) antes do espelho. O plano compartilha o apoio em y = 856. O anel ao fundo é a peça CC51 com pivô de origem (800, 800), preservando as coordenadas relativas dos soquetes do esquema da UM05. A disposição dos quatro fragmentos neste enquadramento é a demonstração na ordem Verdâmia, Ferrumgrado, Nivária e Umbra. A posição no jogo depende da ordem de instalação do jogador.

Coordenadas em pixels da imagem, com origem superior esquerda. As caixas dos personagens usam alfa ≥ 128 antes da composição opaca.

| Ordem | Marcas de composição | Caixas das figuras |
|---:|---|---|
| 1 | Divisão x = 960. Apoios (661, 856) e (1.259, 856). | Daymon (569, 244)–(717, 856). Eco (1.157, 245)–(1.439, 854). |
| 2 | Toque (960, 466). Apoios (755, 856) e (1.134, 856). | Daymon (664, 244)–(964, 856). Eco (954, 244)–(1.314, 854). |
| 3 | Cogumelo dominante ≈ (323, 227), clareira ≈ (1.112, 475), água ≈ (1.017, 704). | — |
| 4 | Chaminés ≈ (441, 315) e (1.670, 353), ponto baixo da esteira ≈ (924, 642). | — |
| 5 | Abertura da manhã ≈ (706, 492), estação ≈ (1.651, 422), faixa de aurora ≈ (1.593, 157). | — |
| 6 | Centro da esfera em (1.599, 677) no PNG aprovado. Projeção aproximada em (959, 508) na prova. | — |

## Paleta por material

| Material ou função | Referências dos planos e dos acentos |
|---|---|
| Aço e luz do Hélix | `#0A1220`, `#141B26`, `#1E2A3A`, `#3A4A5E`. Luz fria `#E8F4FF`, fratura `#B26CEB`. |
| Traje e jaleco de Daymon | Azul-ardósia e branco frio da ficha. EC107 usa manga em `#A9ADBF`, `#CCD0DF`, `#E1E4EE` e recorte `#596F8D`. Acento `#39E6FF`. |
| Corpo e energia do Eco | `#1E1430`, `#2E1F4A`, `#4A3270`, recorte `#715C92`, olhos `#F2E9FF`, rachadura `#C04BFF` (D13). Reflexo da ponta das mãos em lavanda fria. |
| Soquetes e cores de dobra | `#A6E05A` (Verdâmia), `#F2B24C` (Ferrumgrado), `#FF8FD0` (Nivária) e `#9D6BFF` (Umbra). |
| Verdâmia | Azul-petróleo na mata, verde-lima pontual nos cogumelos, turquesa frio no fundo. |
| Ferrumgrado | Ferro frio nas estruturas, ferrugem nas faces e areia ocre. O âmbar está na luz do céu e nas cristas. |
| Nivária | Noite `#13182C` e `#1B2943`, gelo azul e luz fria, rosa de aurora com base `#FF8FD0`. |
| Umbra | Vazio violeta da UM54, com `#07060F`, `#120E24`, `#2A1B4D` na referência. |

As cores acima vêm das referências de material. Os fundos pintados e a iluminação de cena mantêm valores intermediários em pixels.

## DA-02 e prova de composição

| Critério | Meta | Resultado |
|---|---|---|
| R1 · Escala | D = 400 px, proporções preservadas | Fator cênico comum de 1,53×. Na prova a 0,2275× da autoria, caixas renderizadas têm 90–91 px de altura. |
| R2 · Formas | Personagens reconhecíveis pela silhueta | Daymon de jaleco e traje, Eco de perfil fragmentado. Geometria derivada de EC107 e UM03. |
| R3 e R9 · Contorno | Escuro frio em até 50% do perímetro, mediana ≤ 4 px e P90 ≤ 6 px | 0% de contorno externo acrescentado na composição. Os traços herdados da EC107 não foram reclassificados. |
| R4 · Tons | 2–3 planos dominantes por material, até 12 cores efetivas por figura | Planos principais das folhas mantidos sob luz cênica. A contagem de cores efetivas nos PNGs compostos não foi certificada. |
| R5 · Saturação | HSV médio de 0,20–0,55. S > 0,80 em até 10% da área sólida | Médias por personagem entre 0,285 e 0,443. Máximo de 0,54% da área sólida acima de 0,80 no Daymon do toque. |
| R6 · Fundo | Luma da área jogável ≤ 0,20 | Faixas centrais inferiores entre 0,086 e 0,186, medidas antes de compor as figuras. Nos ambientes de montagem, a média do quadro completo pode superar 0,20 porque inclui o céu e a luz de horizonte. |
| R6 · Figura | Diferença absoluta de luma ≥ 0,10 em pelo menos ⅔ do contorno | Mínimo de 73,7% no próprio cenário e de 86,1% no recorte crítico da UM05. |
| R7 · Foco | Foco vermelho onde existe ataque | Cena sem ataque. Acento magenta do Eco e ciano do Traje Âncora. O toque é o ponto de leitura do quadro 2. |
| R8 e R10 · Construção | Cores com função, planos grandes e arestas limpas | Colorização do espelho baseada no contraste luz/sombra. Ambientes separados por profundidade e pelo material de cada mundo. |
| R11 · Montagem | Escala uniforme, sem perder áreas de ação durante a câmera | Dois enquadramentos renderizados para cada um dos seis momentos em uma cena de prova do Godot. 29 pixels de sobreposição das máscaras das luvas no contato. |

| Personagem | Contorno com ΔY′ ≥ 0,10 no plano | Mínimo na UM05 |
|---|---:|---:|
| Daymon no espelho | 82,3% | 92,5% |
| Eco no espelho | 98,6% | 100,0% |
| Daymon no toque | 73,7% | 86,1% |
| Eco no toque | 88,2% | 96,2% |

Usou-se Y′ sRGB com pesos 0,2126 / 0,7152 / 0,0722. Fundo medido na faixa (240, 510)–(1.680, 920). Y′ por plano, na ordem, igual a 0,121, 0,136, 0,176, 0,186, 0,176 e 0,086. A faixa de referência é o recorte (1.306, 770)–(1.493, 921) de `UM05_comparacao.png`, com Y′ médio de 0,147 no ensaio, em três posições. Comparação local em janelas de 15 × 15 px com anel de fundo de 2 a 7 px, alfa ≥ 0,50 no perímetro e alfa ≥ 0,95 para saturação.

A projeção de prova usa `Camera2D`, Godot 4.7.2, viewport de 1.280 × 720. As doze capturas tiveram cobertura completa da tela, com os focos e caixas acima dentro das extremidades do movimento. O zoom é relativo ao enquadramento cheio da imagem.

| Ordem | Centro inicial → final (px) | Zoom |
|---:|---|---|
| 1 | (960, 540) → (960, 540) | 1,04× → 1,10× |
| 2 | (960, 540) → (960, 519) | 1,04× → 1,10× |
| 3 | (945, 540) → (1.000, 538) | 1,04× → 1,07× |
| 4 | (930, 540) → (997, 548) | 1,04× → 1,06× |
| 5 | (965, 543) → (986, 515) | 1,04× → 1,08× |
| 6 | (960, 540) → (960, 540) | 1,03× → 1,05× |

## Referências e pendências

- UM00, UM03, UM05, UM54, EC107, CC50, CC51 e a ficha oficial de Daymon. Ambiente de Verdâmia em `VD_verdamia/`. Ferrumgrado em DF200 e DF201. Nivária em GL00.
- A contagem efetiva de cores e a espessura do traço herdado não foram medidas. As novas imagens são estáticas. A verificação no Godot cobriu câmera e enquadramento em cena de prova. Os gatilhos, os diálogos e as transições de C8 no jogo completo ficam para a integração.
- A `CC71_comparacao.png` é a prancha de revisão, com 1.920 × 1.430 px.

## SHA-256

- `CC71_comparacao.png` · `21fd2b89019fde41eeea52c357b09e312b109d1314f507fc2eda39c0649b6901`
- `CC71_painel_1.png` · `c38501c75578990a516f900467f51b6ac0b4cd1f7cc15fe659550b0a450c5f2f`
- `CC71_painel_2.png` · `8b0b7b947de74a491f7c2787c11be140cf4a123a42da99ecf378d81f787f7fcf`
- `CC71_painel_3.png` · `f26107829af9e39510e85f130149b8d1208e0a5b6b8f48a81a031a516ec9de6c`
- `CC71_painel_4.png` · `86f36be23ecb491906efe62d7eb82eb0be83d9d63b8afb804e5486a9adf0dbc6`
- `CC71_painel_5.png` · `5dd60818c5fd6022235ccfb63dfa86e00f64830236f3c6bd1e4e536741391270`
- `../UM54/UM54_coracao.png` (referência existente) · `88ad8c099c668a4319d81d63ec6c27c4d9f70301fbb8cb87ee34f59309d1b0b1`
