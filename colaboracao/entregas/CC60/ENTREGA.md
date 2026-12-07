# CC60 — Daymon nas cenas da Câmara

**Estado** · Entregue em 07/12/2026. João Marcelo aprovou pelo fluxo combinado ao avançar para a CC70.

**Publicação** · `colaboracao/entregas/CC60/`, na `dev/fase-final`.

**Base** · `e343534`. DA-01 a DA-04, ficha oficial de Daymon Sagan, `arte_original/USADAS_NO_JOGO.md`, `PROMPT_SPRITESHEETS.md`, folhas originais em `arte_original/02_Daymon_com_bracos/`, atlas importado do Daymon, [UM05](../UM05/ENTREGA.md) e [EC107](../EC107/ENTREGA.md). Roteiro do final, cenas C7 a C9.

## Produção

Os cinco PNGs têm **1.536 × 1.024 px**, em RGBA. A grade de **4 × 2** usa células de **384 × 512 px**, preenchidas da esquerda para a direita, um quadro por célula. As células excedentes ficam vazias. O Daymon está de perfil para a direita, com design e proporções da ficha oficial. O fator de exibição é uniforme. Os movimentos são de execução única e podem sustentar a pose final até a próxima ação.

| Arquivo | Cena | Quadros | Ações | Tempo sugerido por quadro em ms |
| --- | --- | ---: | --- | --- |
| `CC60_instalar.png` | C7 | 8 | 1–2 preparação, 3–5 aproximação, 6 encaixe, 7–8 mão recua. | 100 / 85 / 85 / 85 / 85 / 145 / 85 / 120 |
| `CC60_alavanca.png` | C8 | 6 | 1–2 busca da manopla, 3 pega, 4–5 puxa, 6 sustenta. | 100 / 95 / 150 / 110 / 120 / 240 |
| `CC60_agarrado.png` | C8 | 4 | 1 surpresa, 2 reação, 3 recuo, 4 sustenta a reação. | 90 / 85 / 160 / 210 |
| `CC60_mao.png` | C8 | 6 | 1–2 levanta, 3–4 estende, 5 aproxima, 6 toca. | 100 / 100 / 100 / 100 / 115 / 170 |
| `CC60_monitor.png` | C9 | 4 | 1 atenção, 2–3 eleva o olhar, 4 fixa a leitura. | 180 / 125 / 170 / 380 |

O corpo permanece no mesmo registro. Os braços visíveis são os gestos da cena. O braço com Estabilizador continua como peça do rig e fica oculto nestas tomadas, conforme o registro dos 28 quadros. Fragmentos, soquete, alavanca, Eco e monitor aparecem separados nas provas.

## Âncoras e conversão

| Registro | Coordenadas |
| --- | --- |
| Apoio de autoria em todas as células | **(192, 472)**. Cota y = 40 px acima do fundo da célula conforme a convenção das folhas originais. |
| Pivô de ombro no atlas importado | **(83,502, 60,293)**, medido a partir do deslocamento de idle em `player.gd`. Apoio importado **(78,330, 146,500)**, conferido em `sprite_meta.gd`. |
| Pivô de ombro registrado na CC60 | **(206,368, 232,536)** em autoria. Foi aplicada a mesma transformação nos dois eixos para converter o corpo de idle de 144 px no atlas para D = 400 px. |
| C7 · quadro 6 | Contato em **(313, 200)**. O encaixe do soquete está 62 px de jogo acima do piso. Na montagem a 0,2275×, alinhar a mão a esse centro e trocar o fragmento de nó no quadro 6. |
| C8 · alavanca, quadros 3 a 6 | Mão em **(303, 140)**, **(283, 153)**, **(255, 173)** e **(231, 196)**. Ângulos da manopla **−0,50 / −0,58 / −0,69 / −0,80 rad**. |
| C8 · mão, quadro 6 | Toque em **(326, 217)**, ou **(+134, −255)** relativo aos pés. Preserva o ponto da EC107. |

O atlas que está no jogo tem células de **120 × 150 px** e usa fator de corpo 0,58, dando 83,52 px para os 144 px sólidos da pose de idle analisada. A CC60 usa a **célula de autoria** das folhas originais e a escala da ficha, **400 × 0,2275 = 91 px**, de modo que a posição relativa do ombro acompanha a escala do corpo. O `CC60_ancoras.json` registra a caixa de alfa, o retângulo fonte e as marcas de mão por quadro, além dos dois espaços de coordenadas.

Para sincronizar a tela dividida com a EC107, use o mesmo fator uniforme em Daymon e no Eco. Se o eixo do toque estiver em X, o apoio de Daymon é X − 134 × fator e o apoio do Eco espelhado é X + 114 × fator. As duas mãos têm deslocamento vertical de −255 px de autoria relativo aos pés. O perfil e os quadros da mão da EC107 foram reaproveitados com o mesmo gesto, novo pivô de célula e recorte frio ajustado.

## Paleta por material

| Material | Hex de referência e amostras usados |
| --- | --- |
| Jaleco, manga e forro | `#A9ADBF` · `#CCD0DF` · `#E1E4EE`. Três planos das mangas novas. |
| Cabelo, traje, luvas e botas | `#101923` · `#1D2A3C` · `#253045` · `#415672` · `#596F8D`. Sombra, face azul-marinho e recorte frio. As pequenas diferenças vêm da pintura e da cobertura das bordas. |
| Pele e olho | Pêssego `#DBAB97` · rosa quente das sombras da ficha · olho azul-marinho. |
| Traje Âncora | Ciano `#39E6FF` e variações locais da textura oficial. |
| Eco nas composições de prova | Roxo-grafite `#1E1430` · `#2E1F4A` · `#4A3270`, recorte `#715C92`, rachadura `#C04BFF` e luz `#F2E9FF`. |

O recorte frio foi reforçado no cabelo e no traje para a faixa crítica. O ciano continua preso às faixas do Daymon. Os tons do Eco permanecem nas peças separadas.

## DA-02 · meta e resultado

| Medida | Meta | Resultado |
| --- | --- | --- |
| R1 · escala | D = 400 px e fator uniforme 0,2275 | A pose de referência mede 400 px. As inclinações dão 396–401 px de altura em autoria e 90–91 px a 1× no jogo. |
| R2 · identidade | Daymon da ficha oficial, reconhecível a 91 px | Perfil, franja, olho, gola e corte do jaleco preservados. |
| R3/R9 · contorno | Azul frio, até 50% da borda, mediana ≤ 4 px e P90 ≤ 6 px | Os novos braços usam bordas de material suaves e recorte frio. A borda escura da pintura original não foi reclassificada. Cobertura e espessura total ficam sem aferição. |
| R4 · planos | Dois a três tons por material dominante, até 12 cores efetivas | Três planos nas mangas novas. Sombras da pintura oficial e suavização nas transições preservadas. Limite de 12 cores efetivas sem aferição. |
| R5 · saturação | Média HSV 0,20–0,55 e área com S > 0,80 de até 10% | Médias 0,268–0,290. Pico de 1,45% com S > 0,80 nos acentos de energia. |
| R6 · cena | Y′ médio ≤ 0,20 e contraste local ΔY′ ≥ 0,10 em ⅔ do contorno | A faixa de corredor da UM05 tem Y′ = 0,164 na ficha. O recorte de teste mede 0,147. Cobertura mínima de **93,2%** nos 28 quadros a 0,2275×. |
| R7 · foco de ameaça | Aplicável a inimigos em combate | Daymon em ações de cena. O Eco mantém a identidade aprovada na D13 na composição de prova. |
| R8/R10 · cor e construção | Uso funcional dos acentos e planos grandes | Ciano do Traje Âncora, luz fria e planos de manga. Roxos do Eco separados na composição. |
| R11 · montagem | Apoio, gesto, encaixe e leitura | 28 quadros e três verificações adicionais de soquete renderizados no Godot 4.7.2. Planta da Câmara e do Poço mantida. Menor margem de alfa por célula de 38 px. |

| Folha | Altura de autoria | Altura no jogo | Contorno legível mínimo | Maior diferença entre dois quadros adjacentes |
| --- | ---: | ---: | ---: | ---: |
| Instalar | 400–401 | 90–91 | 94,3% | 0,124 |
| Alavanca | 400–401 | 90–91 | 93,2% | 0,131 |
| Agarrado | 396–400 | 90–91 | 93,8% | 0,210 |
| Mao | 400 | 90–91 | 93,9% | 0,079 |
| Monitor | 400–401 | 90–91 | 94,2% | 0,032 |

O contraste foi calculado sobre cinco posições por quadro, em luma sRGB e janela local de 9 × 9 px na redução de jogo, com máscara alfa ≥ 128. A saturação usa alfa ≥ 242. A diferença adjacente usa RGB pré-multiplicado, de 0 a 1, dentro da máscara da dupla de quadros. O maior salto intencional é o recuo do agarrão. Nenhuma das cinco folhas precisa emendar fim com início.

## Provas e limites

`CC60_cena.png` tem 1.920 × 1.120 px. Ela mostra o Daymon oficial, as poses lado a lado em autoria, a faixa crítica da UM05 na escala de jogo e recortes em cena. A prévia GIF usa as capturas da montagem. O ensaio conferiu o encaixe nos quatro soquetes, mão a menos de 0,8 px da manopla nos quatro quadros de contato e toque com a outra metade da EC107. C8 e C9 usam enquadramento de cena de 0,55× nas tomadas fechadas, com a aferição a 0,2275× feita à parte.

A montagem é local. Ainda falta ligar as novas folhas aos gatilhos, ao tempo de interação e às transições definitivas em C7–C9. O monitor existente do Hélix foi usado para dar direção ao olhar no ensaio da C9. O Godot emitiu avisos de descarte de recursos ao encerrar, após salvar as capturas.

## SHA-256

| Arquivo | SHA-256 |
| --- | --- |
| `CC60_agarrado.png` | `ea4075d94e62d7e4ea922f3d9f6aa0293c15efa2ab32c5934497b5feb4ac2323` |
| `CC60_alavanca.png` | `349b3dc766ae93661908108f10c01d4bc0e3c7b798ab719a635adec33c53d3d7` |
| `CC60_ancoras.json` | `8d0c48d95577d01250e04ee7e3ccc9659085457bcd392c323a2a6434db5e3bfe` |
| `CC60_cena.png` | `ef9cab2919dd0e107b8f34617ccf9bf5ff9647180baef7118c3cdcba2b66d50a` |
| `CC60_instalar.png` | `cffbcc55f5d1e301e25bd1647fccf5d4c03e71c58fd4f775b2e4bdf30b800f07` |
| `CC60_mao.png` | `40b3fbcda72a8174d0416411e33a039f71eb91973e67e7d90cf7367c1e95bb78` |
| `CC60_monitor.png` | `005e96686a29624d0fccb48a750d372444cc9816c754e2f09ab20d898505c7f6` |
