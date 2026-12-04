# EC101 — Eco-Lince na luta final

**Estado** · Entregue em 03/12/2026. João Marcelo avançou para a EC102, confirmando a aprovação pelo fluxo combinado.

**Base consultada** · `dev/fase-final` em `460b879`, DA-01 a DA-04, [UM03](../UM03/ENTREGA.md) prancha 2, [UM05](../UM05/ENTREGA.md), [especificações de Verdâmia](../VD_verdamia/ESPECIFICACOES.md), roteiro da fase 4 e `assets/verdamia/lince/lince_sheet.png`. O atlas ativo do Lince fixa a escala e a posição em jogo. A UM03 fixa a leitura da cópia, a cor D13 e o ponto no peito.

## Folha e sequência

`EC101_lince.png` é um PNG RGBA de **2.304 × 2.560 px**, em **6 colunas × 5 fileiras**. A célula mede **384 × 512 px**, como nas folhas D_lince de autoria. Cada fileira começa à esquerda. O perfil olha para a direita e o jogo espelha. São 22 quadros e 8 células vazias, sem fundo, sombra projetada ou marcações no PNG.

| Fileira | Estado | Quadros | Sequência e reprodução |
|---:|---|---:|---|
| 1 | Repouso | 6 | Segue o movimento de cabeça e cauda do Lince. Pulso discreto no peito. Repete. |
| 2 | Salto na parede | 4 | Três poses de contato e impulsão, seguidas da saída do salto. |
| 3 | Mergulho com quique | 4 | Prepara no ar, abre as patas para baixo, toca e rebate. O pequeno arco magenta do impacto está no quadro 3. |
| 4 | Preso nas raízes | 4 | Em postura baixa, ergue a cabeça e força o apoio enquanto as raízes seguram as patas. Repete. |
| 5 | Núcleo exposto | 4 | Abre a placa do peito com pulso branco sobre magenta. Repete. |

## Apoio, grade e cotas

O apoio da folha é **(192, 472)** em todos os quadros. A especificação de Verdâmia estabelece y = 472 na célula 384 × 512. A origem x = 192 centraliza a mesma referência lógica sob o corpo. O atlas usado no motor empacota o Lince em células de **157 × 178 px**, com apoio **(85,52, 147,18)**, calculado de `LINCE_OFFSET` em `sprite_meta_verd.gd`. A projeção do atlas em jogo é 0,5×. A projeção da folha de entrega é 0,2275×. O mesmo fator é usado nos dois eixos.

No repouso 1, a máscara da produção mede **251 × 244 px**, ou **57,1 × 55,5 px** em jogo. A prancha UM03 mede **298 × 243 px** na pose estática de design. A diferença de caixa é de 47 px de largura de autoria e 1 px de altura. A silhueta em repouso da EC101 segue o atlas animado do Daymon em jogo, com o mesmo porte e distribuição de patas, corpo e cauda. A pose da prancha fica como referência de design.

**Salto de parede.** Na conversão do atlas empacotado, as patas ficam abaixo do limite de y = 512 nas quatro poses do salto. Toda essa fileira foi deslocada 39 px para cima dentro da célula, com apoio e escala fixos. O JSON registra uma compensação visual opcional de **+39 px de autoria (+8,87 px em jogo)** para reproduzir o encaixe vertical do atlas original. A compensação move a textura junto com o núcleo e a lanterna.

| Estado | Núcleo por quadro, em pixels locais à célula |
|---|---|
| Repouso | (250, 367) · (252, 360) · (253, 340) · (251, 365) · (252, 367) · (252, 368) |
| Salto na parede | (195, 309) · (193, 309) · (191, 307) · (259, 316) |
| Mergulho com quique | (228, 386) · (226, 384) · (227, 391) · (232, 379) |
| Preso nas raízes | (242, 413) · (242, 413) · (242, 413) · (242, 412) |
| Núcleo exposto | (252, 367) · (250, 369) · (248, 367) · (250, 365) |

`EC101_ancoras.json` registra apoio, núcleo, lanterna, origem no atlas e caixas de alfa. Ao espelhar, inverter o componente x do deslocamento em relação ao apoio. As cruzes estão em `EC101_quadros.png`. A UM03 marca o núcleo de perfil em (339, 364) e exposto em (254, 893), coordenadas da prancha. A EC101 rastreia o mesmo ponto anatômico nas poses em movimento.

## Paleta

| Material | Hex |
|---|---|
| Pelo roxo-grafite | `#1E1430` · `#2E1F4A` · `#4A3270` |
| Recorte frio | `#715C92` |
| Rachadura e lanterna da cauda | `#C04BFF` |
| Olho, garras e núcleo claro | `#F2E9FF` · `#FBE5FF` |
| Cavidade do núcleo | `#253045` |
| Raízes de Verdâmia | `#18353B` · `#2B565B` · `#508487` |

O magenta identifica a cópia na cauda e no peito. As raízes usam a família de Verdâmia em três planos. O vermelho de ameaça fica reservado ao aviso do jogo, conforme a distinção da UM03.

## DA-02 · meta e resultado

| Régua | Meta | Resultado |
|---|---|---|
| R1 · Escala | Mesma escala do Lince em jogo. | Repouso 1 A/D 0,610, L/D 0,628, L/A 1,029 na folha. Altura 55,5 px na montagem. A diferença de largura da prancha UM03 está documentada acima. |
| R2 · Forma | Daymon e Eco reconhecíveis em poses equivalentes. | A anatomia vem do atlas ativo do Lince, com a fissura de D13 e a lanterna magenta na cópia. Comparação no mesmo quadro e na mesma escala. |
| R3 · Contorno | Traço externo escuro em até 50% do perímetro. | Nenhum traço escuro externo acrescentado. As faces frias e o recorte separam a silhueta. |
| R4 · Tons | 2–3 tons por material e até 12 cores efetivas. | Três bases de pelo, um recorte frio e três bases para as raízes. 11 cores de referência no total. A arte preserva mistura nas facetas e no antialias do atlas original. |
| R5 · Saturação | Média de 0,20–0,55. Até 10% com S > 0,80. | Corpo com alfa ≥ 95%. Média por quadro de 0,446–0,467. Área acima de 0,80 de até 0,2%. |
| R6 · Contraste | Fundo jogável Y′ ≤ 0,20 e ΔY′ ≥ 0,10 em dois terços do perímetro. | Na UM05, o corredor fraturado tem Y′ jogável 0,164 e foi a faixa crítica. O corpo passou em 76,1–92,6% de seu contorno no corredor e 72,7–89,1% na Câmara. Na montagem Godot provisória de Verdâmia, o recorte sem o Eco teve Y′ médio 0,118. |
| R7 · Foco | Região de 4–10%, ΔY′ ≥ 0,20 e eixo menor ≥ 2 px. | O foco segue a decisão D13 em magenta. No núcleo exposto, a mancha ocupa 7 × 7 px de caixa e 1,9–2,1% da silhueta. O centro claro mede de 3 × 3 a 4 × 4 px. ΔY′ médio de 0,244–0,314 no estado exposto. A área fica abaixo da meta genérica para manter o núcleo compacto da UM03. |
| R8 · Paleta | Eco em grafite e magenta. | Cor de D13 no peito e na cauda. Acentos do Lince do jogador preservados no comparativo. |
| R9 · Espessura | Mediana ≤ 4 px e P90 ≤ 6 px para traço escuro. | Sem traço externo novo para medir. As faces internas pintadas vêm do atlas. |
| R10 · Construção | Posturas claras, luz fria e detalhe funcional. | Impulso separado do mergulho pela inclinação. Raízes contidas nos apoios. O branco concentra-se no núcleo exposto. |
| R11 · Montagem | Apoio estável, células sem corte, repetições sem salto. | 22 quadros conferidos e 8 vazios. Menor margem de alfa de 2 px no quique, com a arte inteira dentro da célula. Apoio e escala fixos. O motor renderizou os 22 quadros, com perfil direito e espelhado. |

R6 compara a luma sRGB do interior da máscara de alfa ≥ 50% com sua vizinhança externa, em janelas de 9 px na projeção de jogo. As porcentagens da fileira Preso nas raízes medem o contorno do corpo com as raízes compostas. R7 usa os pixels de magenta e branco perto da âncora contra a luma do peito ao redor. Nos ciclos, a diferença média RGB entre o último e o primeiro quadro, na área móvel em escala de jogo, foi 0,062 no repouso, 0,057 nas raízes e 0,073 no núcleo exposto. Os retornos foram conferidos no GIF.

## Prova em jogo e pendências

`EC101_comparacao.png` mostra o par de perfis, a escala do Daymon e a leitura nas faixas da UM05. `EC101_quadros.png` mostra as poses e âncoras. `EC101_previa.gif` usa capturas do Godot a 1.280 × 720 com a dobra provisória de Verdâmia. A cópia de prova aciona o Ato I, a entrada em Verdâmia e a exposição do núcleo. O avanço dos quadros e a seleção das raízes foram controlados pela captura. A versão atual de `eco_final.gd` ainda não tem estado próprio para ficar preso nas raízes. A conexão automática das cinco animações e dos eventos do golpe permanece para a integração.

## SHA-256

- `EC101_ancoras.json` · `36e0701fe122e1464e4fac8f1508aced6c8679aced112ef2b54ae327f41fbff7`
- `EC101_comparacao.png` · `e444296412e556c46afe3d055d8e8dbedfb7315d00ec7ec66760d1196d134501`
- `EC101_lince.png` · `02b3b59fadd05096965dd1814096fe8556010b931b17e0e0ecab509f03229bf5`
- `EC101_previa.gif` · `e336f83393fccd03d474cb64fa72cf9f647e43609e647053e12391bddeea4046`
- `EC101_quadros.png` · `aba4fd201b0803e6b8bb858c79e5aaf977acc2ee638a131422579da0892793fa`
