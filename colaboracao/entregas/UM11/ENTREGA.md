# UM11 — Espectro · Toque Drenante e Eclipse

**Estado** · Entregue. João Marcelo aprovou explicitamente a publicação em 03/12/2026.

**Base** · `dev/fase-final` em `b02e174`, DA-01 a DA-04, UM00, UM01 aprovada em 01/12/2026, UM10 e UM14 publicadas. O controlador provisório e o roteiro serviram de referência para temporização e efeitos.

## Arquivos

| Arquivo | Formato | Uso |
|---|---|---|
| `UM11_toque.png` | PNG RGBA · 4.608 × 512 | Seis células em uma linha, em ordem de leitura. |
| `UM11_eclipse.png` | PNG RGBA · 6.144 × 512 | Oito células em uma linha, em ordem de leitura. |
| `UM11_comparacao.png` | PNG RGB · 1.920 × 1.456 | Os 14 quadros no recorte crítico da UM00 e as duas poses principais em escala de autoria. |
| `UM11_cena.png` | PNG RGB · 1.920 × 1.120 | Capturas da lâmpada antes do acerto e no quadro de ativação de cada ação, na Margem do Vazio. |

## Escala e pivôs

- Células de 768 × 512, escala uniforme **0,2275×**. Daymon de 400 px equivale a 91 px em jogo. O perfil do Espectro mede cerca de 340 px. A altura sólida no Toque é 338–339 px, ou cerca de 77 px em jogo. Na abertura máxima do Eclipse a máscara tem 359 × 195 px, que corresponde à pose aprovada de 360 × 196 px com a suavização de borda.
- Pivô local **(256, 480)** ou **(256 + 768 × i, 480)** no atlas, com i iniciando em zero. Com `centered = false` a origem do recorte é (−256, −480) antes da escala. A faixa sólida do Toque termina em y = 471, com o pivô 8 px abaixo da aresta da figura. O manto aberto sobe dentro da célula, conservando a origem do nó.
- **Mão no acerto em (563, 250)**. O alcance horizontal é 307 px em autoria, **69,84 px em jogo**. A UM01 mede 69,8 px do eixo à ponta na ficha e o pedido indica aproximadamente 300 px de autoria. Vale a cota medida da UM01. O controlador arredonda para 70 px.
- Os pivôs de combate e de movimento têm funções distintas. Acione os efeitos de área do Eclipse pelo `center()` do Espectro, conforme o controlador. Use as coordenadas gráficas da mão para os fios. Espelhe pelo pivô, com o sinal correspondente à orientação e à gravidade.

## Toque Drenante

Seis quadros em **0,25 s** a 24 quadros/s. A janela abre no início do terceiro quadro, a cerca de 83,3 ms. O último quadro retrai a manga e mantém o último pulso dos fios. Uma execução por ação.

| Quadro | Ponta da mão (px) | Função | Caixa sólida, fim exclusivo |
|---:|---:|---|---|
| 1 | (353, 270) | Preparação | (185, 133) – (354, 472) |
| 2 | (463, 261) | Extensão | (179, 133) – (464, 472) |
| 3 | (563, 250) | Acerto e alcance máximo | (178, 133) – (564, 472) |
| 4 | (502, 255) | Primeiro retorno dos fios | (190, 133) – (653, 472) |
| 5 | (432, 266) | Recolhimento | (204, 134) – (531, 472) |
| 6 | (344, 286) | Último pulso junto à mão | (203, 134) – (350, 472) |

Os quadros 4–6 incorporam os fios da UM14, reduzidos e presos à mão. A integração deve usar esse retorno embutido ou usar o efeito externo com a mesma âncora, evitando a sobreposição das duas versões. A folha apresenta a ação horizontal para a direita.

## Eclipse

Oito quadros em uma execução. A 16 quadros/s, o **quadro 4** começa em 187,5 ms e a animação termina em 0,5 s. Esse ritmo é uma proposta de montagem. O efeito do jogo dura **4 s** a partir do acionamento e tem raio de **360 px**. A onda de área continua na UM14.

| Quadro | Função | Caixa sólida, fim exclusivo |
|---:|---|---|
| 1 | Preparação | (180, 133) – (324, 466) |
| 2 | Abre o manto | (154, 133) – (337, 438) |
| 3 | Arma a postura | (86, 133) – (377, 368) |
| 4 | Abertura máxima e luz apagada | (47, 133) – (406, 328) |
| 5 | Sustenta | (62, 133) – (394, 344) |
| 6 | Recolhe o manto | (104, 133) – (364, 387) |
| 7 | Assenta | (158, 133) – (335, 443) |
| 8 | Volta ao primeiro quadro de repouso da UM10 | (185, 133) – (321, 472) |

## Paleta por material

| Material ou função | Cor-base |
|---|---|
| Forro do capuz | `#101923` |
| Sombra e volume do tecido | `#1C2944` |
| Plano médio, mangas e mãos | `#4C658B` |
| Recorte claro do tecido | `#A8B8F0` |
| Olho e costuras do Traje Âncora | `#39E6FF` |
| Retorno dos fios da UM14 | `#39E6FF` e `#A8B8F0`, com alfa próprio |

## Aferição DA-02 e DA-03

| Régua | Meta | Resultado |
|---|---|---|
| R1 · Escala | Perfil ~0,85 D e abertura máxima ~0,90 D de largura. | Toque ~0,85 D de altura e Eclipse aberto ~0,90 D de largura. Pivô comum para as duas folhas. |
| R3 e R9 · Traço | Contorno escuro parcial, com mediana ≤ 4 px e P90 ≤ 6 px quando aplicável. | Sem traço escuro dedicado. Sombra e forro são planos do tecido. Mediana e P90 inaplicáveis. |
| R4 · Tons | Dois ou três tons no material dominante e até 12 cores efetivas. | Três planos de manto e manga, um forro e um acento ciano. Cinco bases definidas. Interpolação e antialias nas transições. |
| R5 · Saturação | Média de 0,20 a 0,55 e até 10% com S > 0,80. | S médio por quadro de 0,448 a 0,465. Área com S > 0,80 de 0,0%. Alfa ≥ 128. |
| R6 · Fundo e leitura | Fundo jogável ≤ 0,20. Diferença de Y′ ≥ 0,10 em pelo menos ⅔ do contorno. | Os 14 quadros passam nos dois recortes. Resultados mínimos na tabela abaixo. |
| R7 · Foco | Vermelho de ameaça para inimigos. | Inaplicável ao personagem jogável. |
| R10 · Construção | Planos grandes, recorte frio e silhueta reconhecível. | Capuz e olho da UM10, manga alongada com três pontas na mão e três pontas no manto. Dourado da lâmpada aparece na cena. |
| R11 · Montagem | Quadros completos, conta e gatilhos coerentes. | Margens mínimas de 38 px no Toque e 39 px no Eclipse, contando alfa residual. Os dois movimentos são de execução única. O último Eclipse coincide pixel a pixel com o repouso da UM10. |

| Recorte da UM00 | Y′ nos recortes | Toque · menor contorno legível | Eclipse · menor contorno legível |
|---|---:|---:|---:|
| Coração | 0,103–0,106 | 94,0% | 86,9% |
| Jardim | 0,188–0,197 | 75,8% | 77,6% |

As medições são feitas depois da redução a 0,2275×. A amostragem compara a borda da máscara sólida com a vizinhança em janelas de 9 px. Y′ = 0,2126 R′ + 0,7152 G′ + 0,0722 B′.

## Prova em jogo e pendências

Em uma cópia local no Godot, as 14 células foram indexadas pelo pivô. A lâmpada real da Margem foi alinhada para o ensaio frontal. O teste chamou o Toque no terceiro quadro e validou 6 s de apagamento. No Eclipse, chamou a ação no quarto quadro, validou 4 s de duração, diferença de energia de 33 e a fronteira do raio em 360 px. As capturas desativam o HUD. A prévia animada reinicia só para facilitar a revisão.

O controlador na branch ainda resolve as duas ações no momento da entrada. O alinhamento do acerto com o terceiro e o quarto quadros foi demonstrado na cópia local. A integração definitiva precisa ligar esses eventos aos quadros correspondentes.

## SHA-256

| Arquivo | SHA-256 |
|---|---|
| `UM11_toque.png` | `809140821fb7ddde23ba60865c3d00b4afea5edeaa09436397431d4ad6bd9015` |
| `UM11_eclipse.png` | `394b55212b29e3814de94acc81ca83b4d5a166808adcdae8a39ffcadc3b46aa9` |
| `UM11_comparacao.png` | `fc68e682db7079ec8957f61adf1fefd91ac3cc2218b13c3405dcccb8b4e49dfb` |
| `UM11_cena.png` | `0a2ffb26a04193182d85f8aaa1d0fdfe2b1360c9cee29fe39f2ef4a4bdd214c4` |
