# UM50 — Fundo distante de Umbra

**Estado** · Entregue. João Marcelo aprovou explicitamente a publicação em 03/12/2026.
**Base** · UM00 aprovada, DA-01 a DA-04 e `dev/fase-final` (`4c3cfd7`).

## Arquivos e cotas

| Arquivo | Conteúdo | Entrada no jogo |
|---|---|---|
| `UM50_vazio.png` | Um quadro estático, 2.560 × 1.440 px, RGB opaco. Nebulosa violeta, ilhas remotas, um cogumelo e uma pequena torre de Nivária. | Camada 1 da DA-03 na Margem do Vazio e no Jardim de Faróis. |
| `UM50_cena.png` | Prancha de 1.920 × 1.080 px com as duas montagens de Umbra, as referências de Hélix e Verdâmia e o teste de emenda. | Comparação para revisão. |

Em uma tela de 1.280 × 720, use escala uniforme 0,5×. A origem da peça é (0, 0). As bordas em x = 0 e x = 2.559 correspondem linha a linha. Coloque a cópia seguinte em x = 2.560 na escala do PNG, ou a 1.280 px da anterior no jogo. A altura é a mesma nas duas bordas. A primeira e a última colunas têm diferença RGB máxima de 0/255, tanto no PNG final quanto na projeção de teste a 1.280 × 720.

As ilhas e os dois vestígios são decorativos e pertencem ao plano distante. O cogumelo está próximo de x = 830, y = 655 e a torre de Nivária, de x = 1.925, y = 855 no PNG. As ilhas cobrem aproximadamente 44–63 px de largura na escala de jogo, equivalentes a 0,48–0,69 D. O efeito de profundidade vem de contraste e detalhe baixos. A borda jogável em lilás e os feixes dourados aparecem na montagem de referência.

## Paleta

| Uso | Referência aprovada | Aplicação |
|---|---|---|
| Vazio | `#07060F`, `#120E24` | Base escura e transição de valor de cima para baixo. |
| Nebulosa | `#2A1B4D` | Mistura violeta de baixa frequência, com emenda horizontal suavizada. |
| Ilhas distantes | `#1A1730`, `#2C2650` | Tons apagados pela distância. |
| Vestígios | Família fria de Verdâmia e de Nivária da UM00 | Silhuetas pequenas com as cores absorvidas pela névoa violeta. |

Os hex são referências de construção. O PNG contém a nebulosa e as ilhas já compostas, com valores interpolados. O movimento lento é do código. Na prova, a camada inteira se desloca horizontalmente com paralaxe 0,05 e deriva de 3 px/s, seguindo o movimento provisório de `UmFundo`. Esta entrega tem uma textura. A deriva independente da nebulosa em relação às ilhas exigiria separá-las em camadas.

## DA-02 e DA-03

| Verificação | Meta | Resultado |
|---|---|---|
| R1 / C4 · Escala | Câmera 1.280 × 720, textura 2×. | Prova a 0,5×. Espectro em repouso com cerca de 77 px, equivalente à escala de Daymon a 91 px. |
| R3/R9 · Contorno | Traço frio nas peças em que se aplica. | Ilhas construídas por planos de sombra, sem traço escuro dedicado. As espessuras de contorno de personagem não se aplicam. |
| R4 / C1 · Hierarquia | Planos simples no fundo mais distante. | Duas famílias visuais nas ilhas, uma de sombra e outra de recorte, com nebulosa suave. |
| R5 · Saturação | Até 10% dos pixels acima de S = 0,80. | Na camada opaca inteira, S médio 0,647 e área acima de 0,80 de 0,0%. O violeta atmosférico excede a faixa de S médio usada para figuras sólidas. |
| R6 / C2 · Luma da camada | Y′ médio ≤ 0,12. | **0,063**. Terços superior, médio e inferior em 0,053 / 0,071 / 0,064. |
| R6 / C2 · Cena composta | Y′ médio de tela 0,08–0,18, terço superior ≤ 0,15, fundo jogável ≤ 0,20 e perímetro legível de pelo menos ⅔. | As duas composições passam nessas quatro medidas. |
| C3 · Estrutura de cena | Bordas entre 0,04 e 0,11, área lisa ≤ 0,60. | O fundo distante isolado tem bordas de 0,001 e área lisa de 97,2%. A composição de prova da Margem mede 0,029 e 65,9%. A do Jardim mede 0,023 e 62,9%. A montagem ainda depende da camada intermediária e dos demais planos de produção para a conferência de C3 no jogo. |
| R7 · Foco | Sinal de ataque para inimigos. | A camada distante é cenário. |
| R10/R11 · Montagem | Repetição horizontal e escala uniforme. | 0/255 na junção e repetição conferida em x de câmera 820 e 3.500 na fase carregada em cópia local do Godot. |

A luma Y′ usa os pesos sRGB 0,2126 / 0,7152 / 0,0722. A região jogável da prova fica entre y = 390 e y = 709. O contraste local usa uma vizinhança de 9 px na borda da silhueta, e o ΔY′ médio mede a parte superior do Espectro em relação ao entorno. A triagem de bordas e área lisa usa os limiares de `tools/scene_metrics.py`.

| Montagem | Luma da tela | Terço superior | Área jogável | Borda legível | ΔY′ médio do Espectro |
|---|---:|---:|---:|---:|---:|
| Margem do Vazio | 0,084 | 0,053 | 0,117 | 95,5% | 0,349 |
| Jardim de Faróis | 0,085 | 0,053 | 0,118 | 75,3% | 0,198 |

O Jardim de Faróis foi o recorte de teste mais claro e o de menor contraste do Espectro nesta prova. A comparação usa os planos cenográficos da UM00 sobre a nova camada e imagens do Laboratório Hélix e de Verdâmia retiradas de `docs/auditoria_cena/comparacao_cenas.png`. As montagens foram preparadas a 1.280 × 720 antes de enquadrar a prancha. A prova da emenda mostra duas cópias lado a lado.

A fase de Umbra carregou a UM50 como textura da classe `UmFundo` em uma cópia de teste do projeto, com Godot 4.7.2 sem janela. A prancha registra composições de revisão. A captura da fase renderizada com as demais camadas de produção ainda está pendente. O teste isolado usou repetição de 1.280 px e escala uniforme na resolução-alvo.

## Referências

- `colaboracao/entregas/UM00/ENTREGA.md` e prancha UM00 aprovada, DA-01, DA-02, DA-03 e DA-04.
- `scripts/um_fundo.gd`, roteiro de Umbra e pedido UM50.
- `docs/auditoria_cena/comparacao_cenas.png` para Hélix e Verdâmia, com a pose do Espectro da UM10 no ensaio.

## SHA-256

- `UM50_vazio.png` · `f0c120936ac93263f24147eaf3963e94c31706966492996509283ccd6f3ff123`
- `UM50_cena.png` · `6854dc9c014692db3fec8711a9862d7c1026e9a5b58e8ad498a39aabe05190c3`
