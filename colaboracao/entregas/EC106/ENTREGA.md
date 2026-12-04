# EC106 — Efeitos da luta final

**Estado** · Entregue. João Marcelo avançou para a EC107, confirmando a aprovação pelo fluxo combinado em 04/12/2026.

**Base consultada** · `dev/fase-final` em `4cfb9e9`, DA-01 a DA-04, [UM03](../UM03/ENTREGA.md), [UM05](../UM05/ENTREGA.md), [EC105](../EC105/ENTREGA.md) e `docs/fases/umbra_final/roteiro_fase4_e_final.md`, seções 7.4, 8.2 e 8.3. A UM03 traz a janela elíptica de 0,8 s, o núcleo do Eco e a paleta D13. Para encaixes e leitura de cena, a base é a Câmara e o Poço cotados na UM05. O ensaio consultou os pontos de criação em `scripts/eco_final.gd` e `scripts/camara.gd`.

## Folhas, quadros e pontos de apoio

Os oito arquivos de produção são PNG RGBA. As coordenadas são locais a cada célula, com origem no canto superior esquerdo. Quadros da esquerda para a direita. `EC106_ancoras.json` registra fatores de montagem, dimensões, pivôs, tempos de prova e caixas alfa por quadro. Todas as variantes de cada efeito compartilham o mesmo pivô.

| Efeito e arquivo | Célula | Grade e dimensões da folha | Pivô | Fator uniforme no jogo |
|---|---:|---|---:|---:|
| Janela · `EC106_janela.png` | 512 × 512 | 8 × 1 · 4.096 × 512 | (256, 256) | 0,284375× |
| Reflexo · `EC106_reflexo.png` | 512 × 512 | 4 × 1 · 2.048 × 512 | (256, 256) | 0,2275× |
| Núcleo · `EC106_nucleo.png` | 512 × 512 | 6 × 1 · 3.072 × 512 | (256, 256) | 0,2275× |
| Dobra · `EC106_dobra.png` | 1.800 × 1.440 | 8 × 1 · 14.400 × 1.440 | (0, 720) | 0,5× |
| Troca · `EC106_troca.png` | 512 × 512 | 6 × 5 · 3.072 × 2.560 | (256, 256) | 0,284375× |
| Tiro · `EC106_tiro.png` | 512 × 512 | 4 × 4 · 2.048 × 2.048 | (256, 256) | 0,2275× |
| Vazio · `EC106_vazio.png` | 1.800 × 1.440 | 6 × 1 · 10.800 × 1.440 | (0, 0) | 0,5× |
| Aviso · `EC106_aviso.png` | 512 × 512 | 4 × 1 · 2.048 × 512 | (256, 256) | 0,2275× |

| Efeito | Quadros e evento |
|---|---|
| Janela | 8 × 100 ms. Os arcos giram no sentido do fechamento e contraem com centro fixo. A troca de forma ocorre ao completar a janela de 0,8 s. |
| Reflexo | 4 × 65 ms na prova. O brilho muda no rastro. A orientação do atlas é horizontal para a direita. Rodar pelo vetor nativo do projétil em torno do centro da célula. |
| Núcleo | 6 × 115 ms em ciclo. O anel segmentado pulsa ao redor do ponto exposto, com abertura central para o cristal do Eco. |
| Dobra | 8 × 100 ms na prova. As fendas surgem pela esquerda, se ramificam e recuam em luminosidade. O quinto quadro é a abertura máxima. |
| Troca | 6 × 60 ms em cada uma das 5 fileiras. Humano, Lince-Vagalume, Autômato, Yeti e Espectro. O flash concentra e se abre a partir do centro de troca. |
| Tiro | 4 × 65 ms em cada uma das 4 fileiras. Verdâmia, Ferrumgrado, Nivária e Umbra. Para os seis tiros do Ato III, a sequência é 1, 2, 3, 4, 1, 2. A direção é à direita e a rotação segue o tiro. |
| Vazio | 6 × 150 ms em ciclo. A crista oscila e o movimento vertical vem do controlador. Repetir a cada 900 px de jogo. |
| Aviso | 4 × 150 ms em ciclo. Disco escuro e borda vermelha em pulso. Centro no ponto de impacto previsto. O destroço mantém os 0,7 s de aviso do controlador. |

O anel de cópia e o flash ocupam **448 px** e **384 px** de largura máxima no atlas, medidos com alfa positivo após limpeza de vestígios. O primeiro equivale a **560 px de autoria (1,4 D)** e **127,4 px em jogo**. O segundo equivale a **480 px de autoria (1,2 D)** e **109,2 px em jogo**. A folha usa 0,8× da escala de autoria para os dois, e o fator de montagem compensa essa diferença. As demais peças locais seguem 0,2275×. A dobra cobre uma faixa de 900 × 720 px de jogo. A crista do vazio oscila em torno de y = 72 dentro da célula. Para alinhar essa referência ao `vazio_y` do controlador, desenhar a borda superior da imagem **36 px de jogo acima** dele. O encaixe tem igualdade RGBA na primeira e na última coluna após a normalização e o preenchimento escuro continua pela borda inferior da célula.

## Paleta e funções

| Função | Bases |
|---|---|
| Janela, Reflexo e brilho de núcleo | Matéria de Eco `#1E1430` e `#2E1F4A`. Magenta D13 `#C04BFF`, fratura clara `#B26CEB` e miolo `#F2E9FF`. |
| Dobra | Plano escuro da fratura `#6B2FA8`, borda `#B26CEB` e reflexo `#F2E9FF`. |
| Troca do humano | `#39E6FF` com luz fria `#E8F4FF`. |
| Troca de forma e tiro carregado | `#A6E05A` · `#F2B24C` · `#FF8FD0` · `#9D6BFF`. O tiro preserva ponto claro `#E8F4FF`. |
| Vazio | Corpo `#07060F`. Crista `#221A37` e `#372E4C`. Fragmentos `#1A1730`, `#2C2650` e recorte `#715C92`. |
| Aviso | Disco `#1E1430` e `#101923`. Borda de perigo `#E0303A` com luz pontual `#F9A0A4`. |

O magenta de Eco fica no Eco e nas suas emissões. O ciano é da troca do humano. O âmbar identifica a troca para Autômato e o tiro de Ferrumgrado segundo a ficha.

## DA-02 · meta e resultado

| Régua | Meta | Resultado |
|---|---|---|
| R1 · escala | Anel 1,4 D, flash 1,2 D e fatores uniformes. | 127,4 px e 109,2 px de jogo, usando o mesmo fator nos dois eixos. Efeitos grandes com 720 px de altura por célula e repetição de 900 px no vazio. |
| R2 · forma | Manter a leitura do personagem em jogo. | Apoios no centro do Eco, no núcleo, no centro de troca ou no alvo. A abertura do núcleo fica livre. |
| R3 · contorno | Traço frio quando houver contorno escuro. | Os sinais são faixas luminosas, sem contorno escuro dedicado. Fundo do aviso em roxo-grafite e azul frio. |
| R4 · tons | 2–3 planos por material dominante. | Fendas em sombra, faixa de energia e miolo. Vazio em três planos amplos. Misturas locais nos recortes e na transparência. |
| R5 · saturação | S médio 0,20–0,55 e área S > 0,80 em até 10% como régua de figuras. | Os tiros e o Reflexo ficam dentro da faixa média. O ciano da troca, parte dos pulsos magenta, a borda do aviso e o azul-violeta escuro do vazio excedem a média em quadros pontuais ou nos planos do efeito. O valor acima de 0,80 e o critério de alfa constam na aferição abaixo. |
| R6 · contraste | Y′ do fundo jogável ≤ 0,20. Sinais ativos legíveis na faixa crítica. | A UM05 mede Y′ 0,164 no corredor fraturado. Medição em pixels do sinal na tabela abaixo, com amostras do Godot para o vazio e a fenda em tela. |
| R7 · foco e perigo | Cor funcional com foco legível na escala de jogo. | Aviso em `#E0303A` e espelhamento em magenta D13. A regra de porcentagem da silhueta de inimigo pertence ao corpo montado. |
| R8 · paleta | Cores da ficha com funções distintas. | Magenta de D13, branco frio do Hélix, ciano humano, vermelho de perigo e quatro cores dos universos. |
| R9 · espessura | Traços escuros até a mediana e P90 da régua. | Sem contorno escuro dedicado. As faixas largas da dobra são superfícies do próprio efeito. |
| R10 · construção | Planos claros e poucas formas por efeito. | Arcos segmentados na janela, planos chapados no vazio e fendas abertas em três níveis. Partículas pontuais na troca e na crista. |
| R11 · montagem | Pivôs constantes, margens, ciclos e encaixe. | 82 quadros ativos. O anel e os efeitos locais permanecem na célula. As duas bordas laterais e a base do vazio são as emendas intencionais. |

### Aferição na escala de jogo

A tabela usa `|ΔY′| ≥ 0,10` em pixels de emissão ou aviso com alfa superior a 36% depois da redução uniforme. Considera a cor composta sobre dois recortes da UM05. As porcentagens são do sinal, e não do perímetro de uma figura. As peças em tela inteira foram inspecionadas no Godot.

| Efeito localizado | Câmara | Corredor crítico | Menor mediana de ΔY′ no corredor |
|---|---:|---:|---:|
| Janela | 80,2–89,2% | 68,9–74,6% | 0,137 |
| Reflexo | 98,5–100% | 99,2–100% | 0,469 |
| Núcleo | 91,1–97,3% | 97,9–100% | 0,210 |
| Troca | 65,7–100% | 66,8–99,8% | 0,227 |
| Tiro | 71,6–99,0% | 84,6–100% | 0,293 |
| Aviso | 95,1–96,8% | 81,1–86,0% | 0,177 |

A menor margem fora do vazio é 18 px no atlas da dobra. O salto RGB médio do último ao primeiro quadro é de 0,340 no núcleo, 0,0037 no vazio e 0,0195 no aviso, em comparação com máximos de 0,365, 0,0040 e 0,0180 entre quadros internos. O fechamento do aviso tem diferença de 0,0015 acima do maior passo interno. O vídeo foi conferido com o pulso em escala de jogo. A contagem de saturação em pixels do efeito com alfa ≥ 60% atingiu 10,64% de área com S > 0,80 no maior quadro da família de flashes. A amostra de 65,7% da troca na Câmara fica abaixo de dois terços e a medida no corredor crítico passa em 66,8%.

## Prova em jogo e pendências

A prova usa Godot 4.7.2 com viewport 1.280 × 720. Carregou as oito folhas e exibiu as 82 células nos três atos. Conferiu a janela pelo histórico de troca do Eco, o projétil refletido pela direção nativa, a entrada em núcleo exposto, o início da dobra, as cinco trocas, a sequência cromática do tiro final, o avanço do vazio com duas células vizinhas e o centro do marcador no alvo previsto pelo destroço.

A seleção de células, o caminho visual dos quadros do tiro e a colocação dos efeitos foram conduzidos no ensaio. A ligação automática das folhas aos eventos, a sincronização da arte de Tiro com o projétil e o ajuste de importação para outros renderizadores ficam para a integração. O jogo na branch conserva os efeitos vigentes até essa etapa.

- `EC106_comparacao.png` · 1.920 × 1.430 px. Capturas dos três atos, ensaio no corredor da UM05 e paletas de troca e tiro.
- `EC106_quadros.png` · 1.920 × 2.263 px. Sequência completa das células.
- `EC106_previa.gif` · 900 × 486 px, 102 quadros, incluindo repetição de ciclos para inspeção.

## SHA-256

- `EC106_ancoras.json` · `3854184fe3cbf849f57ab51a94576edbe50d8da9f11c8db632e3d7320cf3356b`
- `EC106_aviso.png` · `2ac6be6ea23677007529db3004b270c12e8ecb460d1fb980a47441f262d8d305`
- `EC106_comparacao.png` · `1bc89c9455ff73ea57f421a65859bbe4ea89b7400edcd7340230c137b7479460`
- `EC106_dobra.png` · `1767cef1b9ea408dec7829dad402cbd3181fd58dda7a3984f9c4c0526621a255`
- `EC106_janela.png` · `97d058e224559ccfd786a643539ba31c8cc32c94937fa3d1a1f098fee7e347b6`
- `EC106_nucleo.png` · `f0c7e47f701d3d057e925be8b08419cbaddabe425e0e3522d162defc49e60749`
- `EC106_previa.gif` · `10b49351aeb81728341251a910c537aaa2915a8454d04768fc19cfb3365ac3ec`
- `EC106_quadros.png` · `702e04dd2a43c1fd67583951e1b676bbf074d0d2a45add080e06273c3420a225`
- `EC106_reflexo.png` · `eae33c5d79a25032bd246c981b044e6bf308b3d05c68c2c68490a615c41eb539`
- `EC106_tiro.png` · `e659481285815226938b75841a490e4d3a90df8048ee43f5e00ec580f5aca858`
- `EC106_troca.png` · `8d61bf8a75b98e5cf79b9052e20ea4327959c36b329634229bea0b293915204a`
- `EC106_vazio.png` · `bf4cbb3644c86d889073870bf9e1538bb9be109bc175e95b943d973832b2cf1a`
