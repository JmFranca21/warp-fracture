# EC100 — Eco base na luta final

**Estado** · Entregue em 03/12/2026. João Marcelo avançou para a EC101, confirmando a aprovação pelo fluxo combinado.

**Base** · `dev/fase-final` em `439c60d`. DA-01, DA-02, DA-03 e DA-04. Perfil direito e paleta D13 da [UM03](../UM03/ENTREGA.md). Câmara e corredor da [UM05](../UM05/ENTREGA.md). Escala do Daymon oficial e roteiro da fase 4, seção 7.4. A2 orienta a flutuação, A4 orienta as sete poses do Abraço e A5 fornece as silhuetas de dissolução. A reação ao dano e a abertura do grito receberam novas poses pintadas a partir da UM03.

## Folhas e ordem dos quadros

37 quadros. Uma fileira por folha, em PNG RGBA. Células de 512 × 512 px com fundo transparente. Leitura da esquerda para a direita. Perfil direito, com espelhamento no motor.

| Arquivo | Dimensões da folha | Quadros | Etapas |
|---|---:|---:|---|
| `EC100_idle.png` | 3.072 × 512 | 6 | Repetição. Respiração, manto e pulso magenta. |
| `EC100_flutuar.png` | 3.072 × 512 | 6 | Repetição. Flutua com os pés acima do apoio, manto e mechas em movimento. |
| `EC100_copiar.png` | 4.096 × 512 | 8 | 1–2 corpo perde coesão. 3–5 dissolve em facetas. 6–8 recompõe. A EC106 fornece o anel da janela. |
| `EC100_abraco.png` | 3.584 × 512 | 7 | 1–3 aviso e mão se arma. 4–7 agarrão, extensão máxima e recolhimento. |
| `EC100_dano.png` | 1.024 × 512 | 2 | Impacto claro no recuo e saída do clarão. |
| `EC100_grito.png` | 4.096 × 512 | 8 | 1–3 contrai. 4–6 ergue o rosto, abre a boca e solta os braços. 7–8 recupera a postura. |

Na prévia, o aviso do Abraço dura cerca de 0,4 s e as quatro poses do agarrão duram 0,5 s no total, de acordo com `eco_final.gd`. As oito poses do grito ocupam 1,6 s. Os dois ciclos podem ser montados a cerca de 7 quadros/s em repouso e 9 quadros/s ao flutuar. O anel da janela fica na EC106 e é separado da geometria da transição.

## Apoio e núcleo

Pivô fixo em **(256, 496)** em todas as células. Cada posição do núcleo abaixo está em pixels locais à célula. A origem é o seu canto superior esquerdo. A cruz de referência da UM03 fica em **(237, 281)** na prancha, e o apoio tem y = 545. No arquivo de produção, o primeiro repouso tem núcleo (273, 232). O eixo x do apoio foi registrado entre os pés da vista direita.

As marcas estão na prancha `EC100_quadros.png` e nos dados de `EC100_ancoras.json`. Em jogo, usar o deslocamento `núcleo − apoio`, multiplicar pelo mesmo fator da folha e espelhar x ao trocar de lado. Durante os quadros 4 e 5 de Copiar forma, a posição permanece disponível enquanto o corpo está dissolvido.

| Folha | Núcleo em ordem de leitura |
|---|---|
| `EC100_idle.png` | (273, 232) · (274, 234) · (274, 234) · (273, 232) · (272, 230) · (272, 230) |
| `EC100_flutuar.png` | (271, 213) · (270, 210) · (271, 207) · (272, 210) · (273, 213) · (272, 216) |
| `EC100_copiar.png` | (273, 232) · (275, 220) · (280, 211) · (280, 211) · (280, 211) · (272, 216) · (266, 225) · (273, 232) |
| `EC100_abraco.png` | (266, 259) · (274, 255) · (282, 250) · (279, 265) · (287, 269) · (280, 251) · (281, 267) |
| `EC100_dano.png` | (272, 239) · (273, 237) |
| `EC100_grito.png` | (274, 245) · (275, 257) · (276, 262) · (290, 233) · (296, 216) · (296, 219) · (286, 226) · (275, 230) |

No repouso, a caixa com alfa ≥ 50% do primeiro quadro tem **184 × 399 px**. A UM03 registra 189 × 399 px na pose de referência. A altura medida foi preservada e a extração da prancha opaca reduziu a largura em 5 px. A escala nominal continua 1,0 D. As variações ao flutuar ou armar o ataque vêm das poses e do deslocamento de flutuação. A mesma projeção uniforme de 0,2275× foi usada nas seis folhas. Nenhum pixel com alfa ocupa a borda de uma célula.

## Paleta

| Uso | Amostras principais |
|---|---|
| Corpo roxo-grafite | `#1E1430`, `#2E1F4A`, `#4A3270` |
| Planos de recorte frio | `#715C92` |
| Rachadura e foco do Eco | `#C04BFF` |
| Olhos e centro | `#F2E9FF`, `#FBE5FF` |
| Clarão de reação | `#E1D3F2` como cor de mistura no impacto |

A identidade segue a decisão D13 da UM03. O vermelho de aviso e o anel da janela são efeitos separados do corpo. A fissura do Eco final usa magenta. O ciano é do Traje Âncora na comparação.

## DA-02 · metas e aferição

| Régua | Meta | Resultado |
|---|---|---|
| R1 · Escala | UM03 com 399 px de máscara em repouso e D = 400 px. | Primeiro repouso A/D 0,998, L/D 0,460 e L/A 0,461. Arte no tamanho de aproximadamente 91 px em jogo, com proporções uniformes. |
| R2 · Forma | Leitura de cópia humanoide sombria do Daymon. | Perfil direito, olho pálido, pernas visíveis e cauda do manto atrás. Espelhado na montagem da Câmara. |
| R3 · Contorno | Traço escuro frio em até 50% do perímetro quando aplicado. | 0% de traço externo escuro aplicado. O relevo vem das faces do corpo e do recorte frio. |
| R4 · Tons | 2–3 tons por material e até 12 cores efetivas. | Três bases no corpo, recorte frio e acentos da UM03. Mantidos tons intermediários do acabamento pintado de A0 e dos recortes A2–A5. A contagem estrita de cores efetivas fica pendente nesses trechos. |
| R5 · Saturação | S média 0,20–0,55 e até 10% acima de 0,80. | Pixels com alfa ≥ 95%. Médias por quadro sólido de 0,343 a 0,461. Área acima de 0,80 de 0 a 0,5%. Quadros de transição sem amostra sólida foram excluídos. |
| R6 · Contraste | Fundo jogável Y′ ≤ 0,20. ΔY′ ≥ 0,10 em pelo menos dois terços do perímetro. | A faixa de pior contraste entre as cenas novas da UM05 é o corredor fraturado, Y′ jogável 0,164. O Eco atingiu 85,0–100% do perímetro medido no corredor e 81,1–97,3% na Câmara. Os dois quadros dissolvidos foram excluídos da aferição de corpo. |
| R7 · Foco | Área focal de 4–10%, ΔY′ ≥ 0,20 e eixo menor ≥ 2 px, seguindo a cor aprovada da peça. | A exceção D13 determina magenta no núcleo. O miolo claro do primeiro repouso ocupa 4 × 9 px na projeção de jogo. Numa janela de 15 px ao redor do núcleo, as amostras de magenta e branco ocuparam 1,2–2,1% da silhueta nas poses de controle e ficaram em média 0,107–0,205 acima do roxo do entorno. Os picos ficaram 0,359–0,532 acima. A área e parte dos ΔY′ médios ficam abaixo da meta genérica. A UM03 mantém o núcleo fechado e estreito. A janela da EC106 e as poses de núcleo exposto precisam de aferição montadas. |
| R8 · Paleta funcional | Magenta de D13 para o Eco. Ciano do Daymon reservado ao traje. | As seis folhas usam o roxo-grafite aprovado, com magenta no peito e olhos frios. |
| R9 · Espessura | Mediana ≤ 4 px, P90 ≤ 6 px para traço escuro. | Sem traço escuro novo para medir. Fissura é sinal de energia. |
| R10 · Construção | Planos legíveis, recorte único e ações distinguíveis. | O aviso reúne a mão antes da extensão. O recuo, a abertura do grito e o repouso usam gestos distintos do torso. |
| R11 · Montagem | Apoio comum, núcleo rastreável, ciclos contínuos e células sem corte. | As seis folhas foram importadas e cada um dos 37 quadros foi capturado no Godot. Apoio verificado e núcleo registrado no JSON. |

Y′ sRGB medido nas faixas de referência. O método usa a diferença entre o interior da máscara com alfa ≥ 50% e uma coroa externa do fundo, em janelas de 9 px da borda. A montagem de prova em Godot tem janela de 1.280 × 720 px. A luma média no recorte jogável sem o Eco ficou em torno de 0,067 no cenário provisório da prova. Ao fechar os ciclos, a diferença RGB média na região da figura em escala de jogo foi de cerca de 0,045 no repouso e 0,128 na flutuação. Os saltos de pose restantes da flutuação são visíveis principalmente na cauda do manto.

## Revisão e integração

A prova renderiza as folhas no nó do Eco na Câmara, com seleção manual de quadros. A troca automática de estados, a ativação da invulnerabilidade e a sincronia com hitboxes e efeitos ficam para a integração definitiva. A DA-02 foi aferida sobre a Câmara e o corredor da UM05. O fundo da captura no motor é o provisório do jogo.

`EC100_comparacao.png` é a prancha de escala e contraste. `EC100_quadros.png` enumera as poses e suas âncoras. `EC100_previa.gif` apresenta o ritmo das seis animações.

## SHA-256

- `EC100_abraco.png` · `8d6117fffecbf891535397f1d041bc54a883955147f8d3a94f6c4b0d1bcb4094`
- `EC100_ancoras.json` · `0103885a29f3992a19bded445fbdd5f39faef7374db37a732da7616a775b0c05`
- `EC100_comparacao.png` · `f1e6bef6691fa3005c6f1e5290d77cdb1c9d74f393c7361bcc7ee5fa79c96d18`
- `EC100_copiar.png` · `29c5ed1184affd48672c0ed10188a8cb7ff28c5ac28966da1b2dfce5a9de1c4c`
- `EC100_dano.png` · `401c46973aca2b478bd665e4aaa86c756e7ae5627e74e5eca21bf0b5b25d656d`
- `EC100_flutuar.png` · `30c9c60ac6f9493524cc3e5466588e2c2f6246aad63e0d6cfcdf3348a5bee1e8`
- `EC100_grito.png` · `e18964624b1da8e6cc6b4dd1f1662e0f0acdf2db62e51e58aff3b49ae60650aa`
- `EC100_idle.png` · `eb2f710af4eea9abc31322323bdfed3eb086f541713d6d5db82566c1c2b1101d`
- `EC100_previa.gif` · `81adcf93689fee72190891268aae8e45579316594d6308939c4017693c497956`
- `EC100_quadros.png` · `0ace0858264f79f3b3e5a823022f10e9828637b6a07fdf3b1352d6a4a623d069`
