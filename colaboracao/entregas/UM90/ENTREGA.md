# UM90 — Glifo de Umbra no Arco e ícone de Exposição

**Estado** · Entregue. João Marcelo aprovou a publicação em 03/12/2026.

**Base consultada** · DA-01 a DA-04, UM00 aprovada em 01/12/2026, glifos da PT13, floco de Nivária já usado no Arco, sprite oficial do Daymon, UM10 e roteiro de Umbra. Prova baseada na `dev/fase-final` em `9807614`.

## Arquivos e quadros

| Arquivo | Grade | Tamanho final | Pivô local | Quadros da esquerda para a direita |
|---|---|---|---|---|
| `UM90_glifo.png` | 2 × 1 de 192 × 256 px | 384 × 256 px · RGBA | (96, 128) | 1 Apagado · 2 Aceso |
| `UM90_exposicao.png` | 5 × 1 de 64 × 64 px | 320 × 64 px · RGBA | (32, 32) | 1 Vazio · 2 Superior branca · 3 Superior e direita brancas · 4 Três brancas · 5 Pulso das três pétalas |
| `UM90_comparacao.png` | Prancha | 1.920 × 1.080 px · RGB | — | Daymon a 400 px e a 91 px, glifos de referência e testes na UM00 |
| `UM90_cena.png` | Prancha | 1.920 × 1.080 px · RGB | — | Arco, seletor, calibração e HUD na montagem de prova |

O glifo usa a orientação da terceira onda da calibração. O vale central é a parte mais baixa e as saliências laterais dão leitura de onda. O sinal repete o símbolo de Umbra em ambas as posições do Arco, no painel físico e no seletor.

O primeiro preenchimento começa no topo e segue em sentido horário. O quinto quadro mantém as três pétalas cheias e reduz a luma delas. A prova alterna os quadros 4 e 5 a 2 Hz enquanto a Exposição está em 90% ou mais. Os níveis de ensaio foram 0%, 24%, 56%, 82% e 97%. O pulso reutiliza o quadro cheio, com a mesma máscara em todos os estados.

## Escala e âncoras medidas

Coordenadas com origem no alto à esquerda e limite final exclusivo.

| Peça | Limites locais com alfa > 0 em cada quadro | Margem mínima | Projeção na prova |
|---|---|---|---|
| Glifo | x [56, 136), y [97, 163) · 80 × 66 px | 56 px | Célula 105 × 140 px no seletor, a 0,546875× uniforme. A onda ocupa aproximadamente 47 × 39 px com antialias. |
| Exposição | x [6, 58), y [7, 54) · 52 × 47 px | 6 px | Célula 34 × 34 px no HUD, a 0,53125× uniforme. A figura ocupa aproximadamente 30 × 27 px com antialias. |

**PT13.** O `ENTREGA.md` da PT13 mede a folha-fonte em células de 384 × 512 px, com centro em (192, 256). A textura `assets/portais/PT13.webp` já reduz essas células a 192 × 256 px. A UM90 segue a grade de jogo e seu centro em (96, 128). No painel físico do Arco, a montagem mantém o fator do nó existente. Os 140 px referem-se à altura da célula no seletor.

**UM00.** A ficha determina D = 400 px e a cor de destino `#9D6BFF`. Os centros dos dois ícones vêm do pedido UM90. As âncoras anotadas na UM00 são da prancha de cenário. Os estados de cada novo ícone conservam exatamente a mesma máscara alfa.

## Cores por material e estado

| Uso | Hex |
|---|---|
| Glifo apagado · aço | `#52637D` face, `#3A4A5E` baixo-relevo, `#72829A` luz de recorte |
| Glifo aceso · energia de destino | `#9D6BFF` face, `#644A9D` baixo-relevo, `#C2B0EF` luz de recorte |
| Olho · armação, branco frio e pupila | `#8290AA`, `#D1D7E8`, `#202B45` |
| Pétala vazia · aro, interior e face inferior | `#8998B0`, `#394C67`, `#303E56` |
| Pétala cheia · aro, branco frio e face inferior | `#7588AB`, `#F3F2FF`, `#98A9CD` |
| Pulso cheio · aro, interior e face inferior | `#7F8CAC`, `#BEC4DB`, `#8F9CB9` |

## DA-02 · meta e resultado

| Régua | Meta | Resultado |
|---|---|---|
| R1 · escala | Célula de glifo de 192 × 256 px, desenhada com 140 px de altura no seletor. HUD com célula de 64 × 64 px e redução uniforme. | Grade e projeções conferidas. A/D e L/D do desenho da onda no arquivo são 0,165 e 0,200. L/A 1,21. O ícone de HUD foi aferido em pixels de interface. |
| R2 · forma | Silhueta própria e legível no conjunto. | A onda separa-se do hexágono, cogumelo, engrenagem e floco. No HUD, o olho e as três pétalas continuam identificáveis em cinza. |
| R3 · contorno | Contorno frio e contido quando aplicado. | 0% de traço externo escuro dedicado. As bordas são as próprias faces das formas. |
| R4 · tons | 2–3 planos por material, até 12 cores efetivas por figura. | Três cores de arte em cada glifo e até nove por quadro do HUD, excluída a suavização das arestas. |
| R5 · saturação | HSV médio 0,20–0,55. Até 10% da área sólida com S > 0,80. | Glifo de 0,337 a 0,547. HUD de 0,200 a 0,300. Nenhuma área sólida com S > 0,80. Medição em pixels com alfa ≥ 95%. |
| R6 · cena | Y′ jogável ≤ 0,20. Diferença de luma ≥ 0,10 em pelo menos ⅔ do contorno. | Nas quatro faixas UM00, Y′ de 0,116 a 0,141. A onda passou em 85,4–100% e o olho em 90,5–100% do contorno. Ambos atingiram 100% no Coração. Recorte jogável do Godot em Umbra com luma 0,088. |
| R7 · foco | Cor de alerta dos inimigos. | Inaplicável a dois símbolos de interface. |
| R8 · paleta | Violeta de Umbra no Arco e branco como nível da Exposição. | Face acesa em `#9D6BFF`. Preenchimentos das pétalas conservam os estados em cinza. |
| R9 · espessura | Mediana ≤ 4 px e P90 ≤ 6 px para traço escuro. | Inaplicável. O recorte claro e o baixo-relevo são planos locais. |
| R10 · construção | Poucos planos, com realce direcionado. | Onda única com dois recortes superiores. Olho e pétalas mantêm áreas chapadas e quatro espaços de leitura. |
| R11 · montagem | Mesma escala e pivô, nenhum corte, mudança de estado sem salto de posição. | Comparado com PT13 e Nivária no seletor, e fotografado no painel físico. Cinco estados capturados no HUD. Máscaras alfa idênticas dentro de cada folha. |

Para a R6, amostragem Y′ sRGB ao longo da borda interna de alfa ≥ 50% nas peças já projetadas, com comparação ao fundo sem a peça. Na matriz do HUD em cinza, a luma no interior das três pétalas subiu de 0,29–0,34 no vazio para 0,77–0,94 no cheio. No pulso, ficou entre 0,67 e 0,76. A leitura foi conferida no Coração da UM00, que registra o pior contraste do Espectro provisório, e também no feixe do Jardim.

## Montagem e pendências

Capturas em Godot 4.7.2 a 1.280 × 720 px. A calibração registra a terceira onda invertida do projeto. O glifo e o HUD usam os atlas em uma cópia de prova. A integração definitiva no jogo está pendente.

## SHA-256

- `UM90_cena.png` · `5ee79f3db2095799fa8c6bf38744b802c72b68b32f971e1670079de650f3e824`
- `UM90_comparacao.png` · `19878607f229d1101a9a2f5ad6b36fe5169d915cfc23a08beb240c18f08e82be`
- `UM90_exposicao.png` · `215beb463e0c2d73099068e3dde1b87e6e53608568a03ac8fa05333500020c2c`
- `UM90_glifo.png` · `aef4db8fada1f1794e4e186ffad5a625612c1e4bbe6c98cb0615621c49e95520`
