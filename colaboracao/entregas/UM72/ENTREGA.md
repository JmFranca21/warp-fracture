# UM72 — Fragmento 4 e esfera de silêncio

**Estado** · Entregue. João Marcelo aprovou explicitamente a publicação em 03/12/2026.

**Base** · DA-01, DA-02, DA-03 e DA-04, UM04 aprovada, faixas e paleta da UM00, fundo da UM54 e roteiro da cena C4 na `dev/fase-final`. A direção do cristal vem das vistas de frente, três quartos e perfil na UM04. A ficha cota **0,35 D** e **300 px de jogo** para a esfera. Os 270 px na comparação da UM04 são a redução usada naquela prancha. Na UM72 vale a cota de 300 px. O centro de colocação segue a UM54.

## Arquivos e sequência

Coordenadas em pixels com a origem no alto à esquerda. A numeração começa em 1. Ler as fileiras da esquerda para a direita.

| Arquivo | Grade e dimensões | Estados | Pivô local |
|---|---|---|---|
| `UM72_fragmento.png` | 4 × 2 de 384 × 384, total 1.536 × 768, RGBA | 1–8 Giro em torno do eixo vertical · repete. 1 Frente, 2 Três quartos, 3 Perfil, 4 Três quartos pelo avesso, 5 Verso, 6 Três quartos pelo verso, 7 Perfil oposto, 8 Três quartos de retorno. | (192, 192) |
| `UM72_esfera.png` | 6 × 2 de 640 × 640, total 3.840 × 1.280, RGBA | 1–6 Repouso · repete. 7 Abertura dos primeiros filetes, 8 Propagação, 9 Ruptura do aro, 10 Arcos afastam-se, 11 Dissolução, 12 Vestígios. A ruptura toca uma vez e ao fim a camada some. | (320, 320) |
| `UM72_comparacao.png` | 1.920 × 1.080, RGB | Daymon a 400 px e referência UM04. Teste em Coração e Jardim na escala de jogo. | — |
| `UM72_cena.png` | 1.920 × 1.080, RGB | Capturas do ponto zero, ruptura, HUD e quarto encaixe do Receptáculo. | — |

Os centros na referência são (100, 924), (255, 924) e (411, 924) para as vistas do Fragmento 4 e (566, 924) para a esfera. Na UM54, o centro marcado é (1.599, 677) no PNG e (14.760, −165) no mundo da fase. O cristal e a esfera compartilham esse centro até a tomada pelo Eco. O HUD e o encaixe usam o quadro frontal do mesmo fragmento. Para a reprodução, 8 quadros/s no giro, 6 quadros/s em repouso da esfera e 10 quadros/s na ruptura são as velocidades da prova.

## Medidas do PNG

| Quadro | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| Fragmento · largura com alfa > 0 | 63 | 51 | 22 | 49 | 62 | 50 | 22 | 49 |
| Fragmento · altura com alfa > 0 | 138 | 138 | 139 | 139 | 138 | 138 | 139 | 139 |

A cota nominal do cristal é 140 px. Os limites rasterizados preservam o centro, com até 1 px de variação vertical entre os quadros. A largura muda com o ângulo. A 0,2275×, a altura de referência é obtida com o mesmo fator nos dois eixos. Na captura, o corpo visível mede 27–31 px de altura conforme o ângulo e o limiar de identificação da cor.

| Estado da esfera | Limites do alfa por célula | Margem mínima na célula |
|---|---|---:|
| Repouso 1–6 | x [20, 620), y [20, 620), 600 × 600 px a 2× | 20 px |
| Ruptura 7–12 | União das caixas x [6, 632), y [11, 634) | 6 px |

A expansão da ruptura é movimento dos arcos em torno do mesmo pivô. Nenhuma célula encosta nas bordas do atlas. A linha do aro é parte do efeito atmosférico. O achatamento da cor na esfera deixa o cristal como foco.

## Cores por material

| Material | Hex | Função |
|---|---|---|
| Cristal | `#4A3F7A`, `#695186`, `#9D6BFF` | Três planos. O violeta de Umbra é o plano iluminado. |
| Aresta do cristal | `#C2B0EF` | Pequeno acento frio. |
| Esfera | `#17171D`, `#5B5769` | Véu quase neutro e aro de baixa intensidade, na família fria da referência. |
| Filetes da ruptura | `#8C809F` | Fraturas breves e translúcidas dentro do limiar. |

## DA-02 · meta e resultado

| Régua | Meta | Resultado |
|---|---|---|
| R1 · A/D, L/D, L/A | Cristal ~0,35 D. Esfera Ø 300 px em jogo. Escalas uniformes. | Cristal A/D 0,345–0,348, L/D 0,055–0,158 e L/A 0,158–0,457. Disco em repouso 600 × 600 px na textura, Ø 300 px a 0,5× em tela. |
| R2 · Forma e função | Personagem e elementos de interação separados no jogo. | Espectro a 77 px nas provas. O cristal se lê como objeto de interação no centro, e a esfera lê-se como efeito ambiental de baixa intensidade. |
| R3 · Contorno | Traço fino em amostras frias quando aplicado. | Cobertura 0% de traço externo dedicado no cristal. Os próprios planos compõem a silhueta. Aro da esfera é efeito translúcido. |
| R4 · Tons | 2–3 planos no corpo, até 12 cores efetivas da figura. | Cristal com três planos e um acento. Suavização localizada nas arestas. Esfera translúcida fora da conta de cores sólidas. |
| R5 · Saturação | HSV médio 0,20–0,55, até 10% da área sólida acima de 0,80. | Cristal S médio 0,467 e 0,00% acima de 0,80, com alfa ≥ 95%. Acentos de cristal S 0,580 no violeta e 0,264 na aresta. R5 sem amostra sólida na esfera. |
| R6 · Valores | Y′ jogável ≤ 0,20 e ΔY′ ≥ 0,10 em pelo menos ⅔ do contorno da figura. | Nas faixas da UM00, Y′ 0,116–0,141 e contraste nos oito quadros do cristal de 89,5–100%. No Coração, 93,0–100%. No Godot, Y′ jogável 0,087 e 86,4–94,4% de contraste do cristal. |
| R7 · Foco de inimigo | Foco e vermelho de perigo em inimigos. | Inaplicável. Cristal interativo e efeito atmosférico. |
| R8 · Paleta | Violeta para Umbra. Dourado reservado a fontes e feixes de dano. | Violeta `#9D6BFF` no cristal. Esfera fria de baixo croma e com alfa. |
| R9 · Espessura | Mediana ≤ 4 px e P90 ≤ 6 px para traço escuro. | Sem traço escuro dedicado nas duas peças. |
| R10 · Construção | Planos grandes e luz de recorte coerente. | Facetas com planos amplos e acento na face exposta. A esfera ganha filetes apenas com a ruptura. |
| R11 · Montagem | Encaixes, pivôs, escala e leitura no estado real. | Prova no Godot 4.7.2, janela de 1.280 × 720, com a tomada C4, o quarto slot do HUD e o quarto encaixe do Receptáculo PT15. |

A prova R6 usa Y′ sRGB e o contorno interno da máscara com alfa ≥ 50% no sprite já reduzido. Comparou-se sua luma ao fundo no mesmo pixel nas faixas de referência e ao entorno imediato na captura de jogo. O Coração é a faixa de menor leitura do gabarito do Espectro na UM00. No teste desta peça, o Jardim foi a faixa mais exigente para o cristal. O Espectro da comparação obteve 90,4–95,4% com ΔY′ ≥ 0,10. Daymon foi incluído como medida de escala.

No giro, a diferença média entre quadros adjacentes (RGB normalizado, sobre a área variável, já em escala de jogo) ficou entre 0,098 e 0,200, incluindo o retorno 8→1 de 0,186. No repouso da esfera, a variação foi de 0,00022–0,00024, com retorno 6→1 de 0,00023. A ruptura mantém o pivô e dissolve os arcos para o fim da animação.

## Montagem e pendências

- A integração foi testada numa cópia. Na prova da C4, o fragmento permaneceu no centro até a tomada e passou à mão do Eco quando a ruptura começou. No Receptáculo, a montagem usou o quarto encaixe do PT15 em `receptacle.gd`.
- A UM54 aprovada já traz uma esfera pintada no fundo. A captura usou uma cópia local da UM54 com o disco neutralizado em volta da âncora oficial. Na integração definitiva, retirar visualmente esse disco quando o sprite estiver ativo e suprimir a poeira no interior durante o repouso. A UM54 aprovada continua no repositório como base.
- As pranchas mostram a montagem. A integração em código fica pendente.

## SHA-256

- `UM72_cena.png` · `3fc586737bb059e36a1797838aaca684a856f1ab0dd69e9cc6eaf20b6d0ff754`
- `UM72_comparacao.png` · `4fc72c61d9ca9849432d42c7245e08a83d9111dbabffb7341dc0f8bb517ee1bb`
- `UM72_esfera.png` · `fde29440ef5c3a2d123fc68e3b82e61a193cc4a86ee8355501261744e5e2c51a`
- `UM72_fragmento.png` · `4e330c39915b1d99163b88985b65109b434a513e3c4be9a6f5e6b893ef0e5264`
