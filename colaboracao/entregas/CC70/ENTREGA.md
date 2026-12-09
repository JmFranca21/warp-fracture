# CC70 — Quadros de história de Umbra

**Revisão** · Aprovada explicitamente por João Marcelo em 07/12/2026.  
**Destino** · `colaboracao/entregas/CC70/`, na branch `dev/fase-final`.  
**Base consultada** · `dev/fase-final` em `e343534`. DA-01 a DA-04, roteiro de Umbra e da final, fichas UM00, UM03 e UM05 e suas entregas. A UM01 e a ficha oficial de Daymon complementam a construção dos personagens. O estudo usa o Coração de Umbra da UM54, o Fragmento 4 da UM72 e poses das folhas UM13, UM11, A2 e A4.

## Painéis

Os três arquivos de produção são PNG RGB opacos de 1.920 × 1.080 px, com um quadro estático por arquivo. Os tempos são do roteiro. Diálogo, transições e movimento de câmera ficam a cargo do jogo.

| Arquivo | Cena | Tempo de tela | Ação |
|---|---|---:|---|
| `CC70_painel_1.png` | C2 · Chegada e transformação | 6 s | Daymon atravessa o vazio de Umbra entre duas ilhas. O ciano guia o olhar do rosto humano até o traje, enquanto pernas e barra já se desfazem em manto. |
| `CC70_painel_2.png` | C4 · A sombra que se solta | 5 s | O Espectro estende a mão. Uma faixa sai do seu apoio, levanta-se como Eco e termina na garra que puxa o fragmento para fora do centro da esfera. Os fios rompidos indicam o movimento. |
| `CC70_painel_3.png` | C5 · Nos vemos em casa | 4 s | A fenda corta a silhueta do Eco ferido. O rosto ainda está voltado ao rasgo e o sorriso aparece sob o olho, com resíduos de energia atrás dele. O fragmento já voltou ao jogador. |
| `CC70_comparacao.png` | Prancha de revisão | — | Três composições, redução sobre a faixa de referência da UM05 e capturas de fim de movimento em Godot. |

## Coordenadas de composição

Origem no canto superior esquerdo. Pontos de leitura e coordenadas da prova abaixo são em pixels da imagem. Cada transição usa rotação e escala uniforme. O C2 acontece no ar e o Eco paira em C4. A única linha de apoio de personagem em C4 fica em y = 837. A referência de terreno do Eco em C5 fica em y ≈ 833, interrompida pela fenda.

| Cena | Pontos de leitura | Caixas de silhueta, alfa ≥ 128, (x₁, y₁)–(x₂, y₂) |
|---|---|---|
| C2 | Rosto ≈ (806, 398), início da fita mais longa ≈ (859, 647) | Daymon (757, 340)–(970, 725) |
| C4 | Apoio do Espectro (701, 837), centro da esfera ≈ (1008, 435), fragmento (1074, 470), garra (1104, 477) | Espectro (616, 455)–(930, 828), Eco (1080, 303)–(1378, 676), fragmento (1042, 398)–(1109, 542) |
| C5 | Olho do Eco ≈ (465, 529), sorriso ≈ (471, 546), limiar na altura do braço ≈ (438, 600) | Eco (420, 437)–(682, 870), medida antes da sobreposição da fenda |

Cotas de autoria usadas no ensaio de escala. Daymon humano de referência tem 400 px. O perfil do Espectro tem 340 px (0,85 D) e o Eco base da UM03 mede 399 px. A ampliação de cena comum é 1,10×. Antes da ampliação, a folha A2 do Eco foi normalizada de 380 px de altura neutra para 400 px, e a mesma razão foi aplicada à pose da folha A4. O fragmento mantém a estatura de 138 px na folha UM72. As diferenças na altura das caixas de cena vêm da pose, da rotação e da transformação.

A prova de composição usa `Camera2D` do Godot 4.7.2, viewport de 1.280 × 720. O zoom abaixo é relativo ao enquadramento cheio, que aplica 2/3 aos dois eixos. As duas pontas de cada movimento foram capturadas, e cada recorte mantém as máscaras integralmente dentro do visor.

| Cena | Centro inicial → final | Zoom inicial → final |
|---|---|---|
| C2 | (957, 542) → (898, 566) | 1,04× → 1,09× |
| C4 | (963, 537) → (981, 549) | 1,04× → 1,08× |
| C5 | (937, 545) → (900, 557) | 1,04× → 1,09× |

## Paleta por material e função

| Material ou função | Swatches das fichas e da montagem |
|---|---|
| Vazio e névoa da UM00 | `#07060F`, `#120E24`, `#2A1B4D` |
| Rocha-vazio da UM00 | `#1A1730`, `#2C2650`, `#4A3F7A`. `#B98CFF` é a cota de referência da borda de apoio. |
| Daymon em transformação e Espectro | `#101923`, `#1C2944`, `#4C658B`, `#A8B8F0` e ciano `#39E6FF`, com planos de tecido e pele da UM13. Novo recorte intermediário de C2 com referência `#677B95`. |
| Eco na fuga | Base da UM03 em `#1E1430`, `#2E1F4A`, `#4A3270`. Recortes `#715C92` e `#8C79B5`, energia violeta fria `#ABA9EA`, olhos `#F2E9FF` e sorriso `#D3CAE9`. |
| Fratura e Fragmento 4 | Violeta `#9D6BFF` como acento. Facetas originais do PNG da UM72, com a rotação da retirada. |

As cores são referências dos planos e dos acentos. Fundos pintados, redução, transparências e luz sobre as figuras produzem cores intermediárias. C4 e C5 ocorrem antes da luta na Câmara. `scripts/um_eco_fuga.gd` usa as folhas A1–A5 nesse trecho e situa a rachadura magenta `#C04BFF` da UM03 na luta final. A iluminação do Eco nesses quadros usa lavanda fria e preserva o ciano como acento do Daymon e do Espectro.

## Régua DA-02

| Régua | Meta | Resultado |
|---|---|---|
| R1 · Escala | D = 400 px de autoria, D = 91 px no ensaio, proporções uniformes | 80 px para a pose inclinada de C2, 76 px para o Espectro, 77 e 90 px para as poses do Eco e 28 px no eixo vertical do fragmento inclinado, após a redução de prova. |
| R2 · Formas | Distinguir Daymon, Espectro e Eco pela silhueta e ação | Rosto humano e manto em formação em C2, perfil sem pernas com capuz e braço estendido em C4, Eco com pernas, cabelo e recorte próprio nas duas cenas. |
| R3 · Contorno | Traço escuro frio em até 50% do perímetro | 0% de traço escuro acrescentado na montagem. As bordas são planos e recortes herdados das folhas. |
| R4 · Tons | 2–3 planos dominantes e até 12 cores efetivas por figura | Planos principais mantidos. A contagem de cores efetivas ficou sem certificação devido à gradação e à composição pintada dos recortes. |
| R5 · Saturação | Média HSV de 0,20–0,55. S > 0,80 em até 10% da área sólida | S média de 0,365–0,490. Pico de área acima de 0,80 igual a 0,21%, no acento de C2. |
| R6 · Luma do fundo | Y′ médio ≤ 0,20 | C2 0,104, C4 0,071 e C5 0,086 na faixa central (320, 360)–(1.600, 840), antes das figuras. Ensaio separado em recorte UM05 com Y′ médio 0,147. |
| R6 · Contraste local | abs(ΔY′) ≥ 0,10 em pelo menos ⅔ do perímetro | Mínimo de **96,1%** nas montagens de cena. Mínimo de **95,7%** sobre o recorte da UM05. |
| R7 · Foco do inimigo | Em combate, foco de ameaça e dimensão legível | São quadros narrativos e a ameaça do jogo não é disparada pela imagem. O olho branco, a garra e o fragmento conduzem C4. A expressão e a fenda conduzem C5. |
| R8 · Paleta | Preservar a função dos acentos | Ciano do traje, lavanda fria para o Eco da fuga e violeta para Umbra. |
| R9 · Espessura | Mediana ≤ 4 px e P90 ≤ 6 px quando há traço escuro | Traço escuro adicional ausente. Espessura e cobertura do traço eventualmente herdado das folhas não foram reclassificadas. |
| R10 · Construção | Planos amplos, recorte frio e detalhe funcional | Construção da pose preservada, com luz localizada no tecido e poucos fios e resíduos junto à ação. |
| R11 · Montagem | Enquadramento sem recortar figuras, leitura em tamanho de jogo | Seis capturas no visor do Godot, com zoom uniforme e bordas preenchidas. Os três PNGs são estáticos. |

O teste compara a luma Y′ sRGB absoluta, com coeficientes 0,2126 / 0,7152 / 0,0722. Perímetro da máscara com alfa ≥ 0,50, vizinhança de 15 × 15 px e anel de fundo entre 2 e 7 px. Os valores em tamanho de jogo removem o fator cênico comum 1,10× antes de aplicar 91/400. Por figura, a prancha mostra o menor contraste entre três amostras do recorte de corredor da UM05 (1.306, 770)–(1.493, 921). Saturação medida nos recortes reduzidos de alfa ≥ 0,95.

## Pendências e divergências

- A Camera2D foi verificada em cena de prova. Inserção nos gatilhos C2, C4 e C5 do jogo completo depende da integração após aprovação.
- A geometria da UM05 continua sendo referência de escala e contraste. As cenas ocorrem em Umbra e têm coordenadas próprias de composição.
- A ilustração final é pintada com acabamento tonal. A verificação da quantidade efetiva de cores e a medição dos traços herdados das folhas permanecem abertas.

## SHA-256

- `CC70_comparacao.png` · `8eaa0e228394eecbdb26d57043cadb10bf967dc94a6a9ee0f97f8a9b857536b2`
- `CC70_painel_1.png` · `3056bc4056ee2cad7a0d68770af41c5d2a09401d2c582f1c547719437a419850`
- `CC70_painel_2.png` · `2d4ad744185c2e6d27957b7d8dcfc1d4a359be1fc637d0e2718f31f06375f37a`
- `CC70_painel_3.png` · `1da2cecebb1ac8c58c665f5ac67bd954b369c68e6a75e5288deaa6454bedca73`
