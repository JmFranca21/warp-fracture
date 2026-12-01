# UM53 — Fundo do Instante

**Estado** · Aprovada por João Marcelo em 01/12/2026.

**Base** · DA-01 a DA-04, UM00 aprovada em 01/12/2026 e desenho da Câmara Central na UM05. Prova em cópia local de `dev/fase-final` (`4c3cfd7`).

## Arquivos

| Arquivo | Quadros | Especificação | Uso |
|---|---:|---|---|
| `UM53_instante.png` | 1 | 3.200 × 1.440 px, PNG RGB opaco | Fundo lateral. Paredes e lajes suspensas, lascas de aço que evocam as faíscas congeladas e monitor de IRIS rachado. |
| `UM53_anel.png` | 4 | 3.200 × 3.200 px, PNG RGBA. Duas fileiras de duas células de 1.600 × 1.600 px. | Carcaça rompida e pulso frio na borda interna. Fundo e miolo transparentes. |
| `UM53_cena.png` | 1 | 1.920 × 1.080 px, PNG RGB | Sala do Relógio montada no Godot, capturas comparativas de Hélix e Verdâmia, câmara inteira, pivô e quatro estados do anel. |

A assinatura da UM05 aparece na porta lateral, nas colunas chanfradas, nos dois suportes inclinados e nos quatro encaixes cardinais da Máquina de Dobra. A explosão separa as partes da parede ao redor do eixo. O fundo é estático e os brilhos de produção ficam no atlas do anel. A fumaça e os fragmentos que se movem com o tempo são tratados pelo jogo.

## Escala, âncoras e ordem de leitura

As coordenadas são `(x, y)` e usam origem no canto superior esquerdo.

| Item | Posição no arquivo | Posição local após projeção uniforme a 0,5× |
|---|---:|---:|
| Ponto zero do fundo | (1.600, 706) | (800, 353) |
| Pivô em cada célula do anel | (800, 800) | (400, 400) |
| Fundo inteiro | 3.200 × 1.440 px | 1.600 × 720 px |
| Célula do anel | 1.600 × 1.600 px | 800 × 800 px |
| Corpo do anel, alfa > 16, incluindo soquetes | 1.369 × 1.376 px | cerca de 685 × 688 px |

A cruz do ponto zero aparece na prancha. Para o fundo, some o deslocamento local à origem do PNG projetado. Para o anel, use a mesma posição do ponto zero e subtraia (400, 400) para obter o canto superior esquerdo da célula projetada. Na Sala do Relógio, o ponto zero do jogo está em (9.560, 40). As origens de montagem são (8.760, −313) para o fundo e (9.160, −360) para o anel.

| Quadro | Estado | Canto da célula no atlas | Pivô absoluto no atlas |
|---:|---|---:|---:|
| 1 | Pulso contido | (0, 0) | (800, 800) |
| 2 | Intensidade sobe | (1.600, 0) | (2.400, 800) |
| 3 | Pico | (0, 1.600) | (800, 2.400) |
| 4 | Intensidade recua | (1.600, 1.600) | (2.400, 2.400) |

A prova avança 5 quadros/s enquanto o tempo muda, retém o quadro durante a pausa e inverte a ordem durante o retrocesso. A duração é um parâmetro de montagem. Os quatro quadros têm a mesma caixa de corpo e a mesma direção de luz. O halo fica a pelo menos 96 px das bordas da célula.

### Cotas de referência e divergências

A UM00 não fixa uma coordenada de ponto zero no arquivo de produção. O pivô (1.600, 706) é medido na UM53. A UM05 dá raio nominal de 320 px e diâmetro de cerca de 700 px com carcaça. O corpo projeta cerca de 688 px no maior eixo, incluindo os soquetes. As cotas da luta final e a geometria de Umbra pertencem a seus próprios layouts.

O pedido cita a zona de 2.800 px do roteiro. A prévia em `dev/fase-final` demarca O Instante de x = 8.900 a x = 14.300, total de 5.400 px. O pano de 3.200 px a 2× cobre 1.600 px de jogo. A prova ancora esse pano na Sala do Relógio e preserva a escala. A distribuição da arte nas outras salas precisa ser definida na integração.

## Paleta por material

| Material | Bases da referência | Aplicação |
|---|---|---|
| Vazio e névoa | `#07060F`, `#120E24`, `#2A1B4D` (UM00) | Vazio do centro e sombra fria ampla. Borda do fundo fechada em `#0A0B15` para casar com o preenchimento local da prova. |
| Aço do Hélix | `#3A4A5E`, `#5B6B80` (UM00) | Faces largas de parede, lajes, moldura de IRIS e carcaça da Máquina de Dobra. |
| Sombras estruturais | `#101923`, `#1D2A3C`, `#253045` (DA-01/02) | Sombra fria dos painéis e do vidro quebrado. A DA-04 orienta separar as formas sem traço externo adicional. |
| Recorte parado | `#9FD8FF` (UM00) | Base da luz nas rupturas e do halo estreito. Varia apenas intensidade no pulso. |
| Borda de apoio | `#B98CFF` (UM00) | Aparece no terreno da prova. O fundo usa planos de aço dessaturado. |

Os hex são as bases de montagem. Pixels intermediários resultam da pintura, da atenuação em profundidade, da transparência e da suavização de bordas. O ouro no Relógio da cena pertence ao objeto desenhado pelo jogo. Ele não faz parte das texturas da UM53.

## Aferição DA-02 e DA-03

| Régua | Meta | Resultado |
|---|---|---|
| R1 / C4 · Escala | Projeção uniforme. Usar o anel da UM05 e a escala D do jogo. | Ambos projetados a 0,5×. A carcaça mede 7,56 D no maior eixo e o Espectro da prova mede 77 px, equivalente a Daymon a 91 px. |
| R2 · Formas | Personagem separado do cenário na escala de jogo. | Silhueta legível nos quatro recortes da Sala do Relógio. |
| R3 / R9 · Contorno | Traço frio e fino quando aplicado. | Cenário e anel se separam pelos planos de material. Cobertura de traço externo dedicado de 0%, espessura inaplicável. |
| R4 · Tons | Dois ou três planos dominantes por material. | Aço separado em sombra, meio-tom e bisel. Miolo da ruptura e halo confinados ao anel. Limite de 12 cores corporais aplica-se a figuras. |
| R5 · Saturação | S médio entre 0,20 e 0,55. Área com S > 0,80 até 10%. | S médio 0,488 no fundo e 0,404–0,405 no corpo do anel com alfa ≥ 95%. Área acima de 0,80 de 0,0% em ambos. |
| R6 / C2 · Valores | Y′ jogável ≤ 0,20, separação de pelo menos ⅔ do perímetro e contraste médio ≥ 0,10. Luma da cena 0,08–0,18, topo ≤ 0,15. | Y′ do fundo isolado 0,104. Quatro pontos da Sala do Relógio passam. O pior contorno mede 71,9% no pulso de pico. |
| R7 · Foco | Sinal de ataque nos inimigos. | Inaplicável. O anel é estrutura de cena. |
| R8 / C7 · Paleta | Família fria da UM00, com cores de função separadas. | Aço e vazio frios. O recorte luminoso pertence ao anel. |
| R10 · Construção | Planos amplos e luz de recorte consistente. | Estrutura, faces chanfradas e destroços suspensos. A luz fixa acompanha as zonas rompidas da carcaça. |
| R11 / C1 · Montagem | Escala, encaixe, pivô fixo e leitura em contexto. | Godot confirmou posição, quatro recortes do atlas, parada do pulso e ordem inversa. Capturas na Sala do Relógio. |
| C3 · Estrutura | Bordas 0,04–0,11 e área lisa ≤ 60%. Conferir também sem primeiro plano. | Os quatro pontos medidos passam. O primeiro plano definitivo fica para a montagem da fase. |
| C6 · Luz | Um a três focos dominantes e preservação da silhueta. | O anel é o foco de luz da arte entregue. O terreno e os objetos mantêm sua sinalização na captura. |

### Capturas da Sala do Relógio no Godot

Cópia local em Godot 4.7.2, janela de 1.280 × 720 px, zoom 1,1, HUD oculto e Espectro da UM10 a 77 px. Cálculos de `tools/scene_metrics.py`. A faixa jogável mede y = 355–679 na captura sem o personagem. A medição de borda usa janelas de 9 px e máscara do personagem isolado.

| Posição do Espectro | Y′ tela | Y′ topo | Y′ jogável | Contorno legível | ΔY′ médio | Bordas | Bordas sem primeiro plano | Área lisa |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| (9.090, 299) | 0,100 | 0,097 | 0,106 | 93,3% | 0,292 | 0,0443 | 0,0443 | 41,5% |
| (9.500, 299) | 0,108 | 0,105 | 0,117 | 84,3% | 0,302 | 0,0491 | 0,0491 | 34,1% |
| (9.725, 299) | 0,104 | 0,102 | 0,112 | 71,9% | 0,149 | 0,0413 | 0,0413 | 35,7% |
| (9.370, 220) | 0,116 | 0,113 | 0,120 | 75,8% | 0,179 | 0,0566 | 0,0566 | 32,7% |

No ponto de menor separação, (9.725, 299), a captura adicional no quadro 1 mediu **73,0%** de contorno legível e ΔY′ médio de **0,158**. As referências de Hélix e Verdâmia aparecem ao lado da captura do jogo na mesma escala na primeira linha da prancha.

## Validação e publicação

A montagem visual está validada na Sala do Relógio. A arte das salas vizinhas, o ajuste fino na transição e a integração na branch oficial ficam pendentes. A prova gráfica usou o terreno provisório da fase. Houve avisos de limpeza de recursos no encerramento do Godot, após a gravação das capturas.

Aprovação explícita de João Marcelo recebida em 01/12/2026 para o fundo, o anel e a prancha. Entrega registrada em `colaboracao/STATUS.md`.

## SHA-256

| Arquivo | SHA-256 |
|---|---|
| `UM53_instante.png` | `ef9c939a1da571c5815d037cdd7daa1180cb5ef19716458e9346bea299e6308f` |
| `UM53_anel.png` | `3b2611516948656cdeb5d00923a8e66217d3b515e28536543269df14bd7ec681` |
| `UM53_cena.png` | `92f891c0e08abe1e285ea3fc2299b204cbdcd85c2b76b8a22875a707f04ecad1` |
