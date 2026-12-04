# CC55 — HUD da Câmara Central

**Estado** · Entregue em 04/12/2026. João Marcelo avançou para a CC60, confirmando a aprovação pelo fluxo combinado.

**Publicação** · `colaboracao/entregas/CC55/`, na `dev/fase-final`.

**Base** · Prova em `7dd4f6b` no Godot. DA-01 a DA-04, [ficha UM05](../UM05/ENTREGA.md), [esquema cotado](../UM05/UM05_esquema_arena.png) e [comparação oficial](../UM05/UM05_comparacao.png). Retratos baseados na Ficha de Daymon, VD D0, DF02 v2, Yeti de Nivária e UM01. HUD, recarga e vida consultados em `scripts/hud.gd`, `scripts/main.gd` e `scripts/eco_final.gd`. A mudança `d254945` foi conferida. Ela não altera o HUD, a ordem do ciclo nem a vida por ato.

## Peças e estados

Vinte PNGs de produção em RGBA, um quadro por arquivo, sem texto. Arte a 2×, com o mesmo fator 0,5 nos dois eixos no HUD. As coordenadas abaixo estão em px dos PNGs, com origem no canto superior esquerdo. As caixas alfa, as janelas e os pivôs estão em `CC55_ancoras.json`.

| Forma | Apagado | Disponível | Selecionado |
| --- | --- | --- | --- |
| Humano | `CC55_humano_apagado.png` | `CC55_humano_disponivel.png` | `CC55_humano_selecionado.png` |
| Lince-Vagalume | `CC55_lince_apagado.png` | `CC55_lince_disponivel.png` | `CC55_lince_selecionado.png` |
| Autômato | `CC55_automato_apagado.png` | `CC55_automato_disponivel.png` | `CC55_automato_selecionado.png` |
| Yeti | `CC55_yeti_apagado.png` | `CC55_yeti_disponivel.png` | `CC55_yeti_selecionado.png` |
| Espectro | `CC55_espectro_apagado.png` | `CC55_espectro_disponivel.png` | `CC55_espectro_selecionado.png` |

Os **15 ícones** usam células de **96 × 96**, pivô **(48, 48)** e tamanho de exibição **48 × 48**. Cada retrato preserva apoio e escala em todos os estados. Apagado tem friso interrompido, disponível tem friso completo e selecionado tem um contorno contínuo de cor mais quatro marcas claras. A forma escolhida permanece selecionada quando a roda entra em recarga ou fica travada.

| Arquivo | Célula | Pivô | Encaixe e montagem |
| --- | ---: | ---: | --- |
| `CC55_roda.png` | 384 × 384 | (192, 192) | Ícones sobre raio de 88 px, em posições de 72° a partir do topo. Recarga no aro central de raio 28 px. |
| `CC55_ciclo.png` | 384 × 384 | (192, 192) | Ícones sobre raio de 80 px nos quatro pontos cardeais, com setas em sentido horário. |
| `CC55_eco_alvo.png` | 96 × 96 | (48, 48) | Marca sobreposta ao ícone da forma copiada. Os quatro cantos magenta identificam o Eco. |
| `CC55_barra_eco_base.png` | 1.200 × 64 | (600, 32) | Moldura. Janelas I (24, 24)–(397, 42), II (414, 24)–(786, 42), III (803, 24)–(1.176, 42). |
| `CC55_barra_eco_carga.png` | 1.200 × 64 | (600, 32) | Mesma origem e mesmas janelas da moldura. Recortar o segmento ativo da esquerda para a direita. |

A UM05 cota a cena e dá Daymon a ~91 px para a leitura. Ela não fixa dimensões de HUD. O pedido determina o tamanho das células. O centro e o espaçamento dos ícones vieram do HUD existente.

## Montagem no jogo

- **Roda.** Centro em (largura − 96, altura − 112) da janela em px de jogo. A ordem das teclas é 1 Humano, 2 Lince-Vagalume, 3 Autômato, 4 Yeti e 5 Espectro. O código mantém o texto, a tecla e o progresso da recarga de 0,8 s.
- **Ciclo.** Centro em (largura − 96, altura − 300). Ordem no sentido horário a partir do topo: Lince → Espectro → Autômato → Yeti → Lince. A forma vencedora usa o estado selecionado. A forma copiada recebe o marcador magenta.
- **Vida.** Centro em (largura/2, altura − 35). As três janelas correspondem aos três atos. A vida recomeça com 8, 12 e 6 pontos, respectivamente, e ocupa o segmento ativo por `hp / max_hp`. Atos concluídos ficam vazios e atos futuros têm preenchimento discreto. O nome vem de `boss_name`, centralizado acima da barra, com a linha de base 5 px de jogo acima do topo da célula. O jogo conserva a barra atual de outros chefes.

A reformulação de 04/12 mudou o Ato I para **Reflexo**, jogado só em forma humana. O Seletor abre no Ato II. O anel do ciclo atende ao pedido e foi testado separadamente, com as quatro relações do roteiro original. A prova da luta atual não habilita o ciclo.

## Paleta e função

| Material ou sinal | Cores de referência | Uso |
| --- | --- | --- |
| Placas e berço | `#0A1220` · `#101923` · `#141B26` · `#253045` · `#3A4A5E` | Sombra, face e chanfro do aço do Hélix. |
| Luz fria | `#E8F4FF` | Marcas de seleção, setas do ciclo e texto renderizado pelo jogo. |
| Seletor | `#39E6FF` · `#A6E05A` · `#F2B24C` · `#FF8FD0` · `#9D6BFF` | Humano, Lince, Autômato, Yeti e Espectro, nessa ordem. |
| Eco | `#1E1430` · `#2E1F4A` · `#4A3270` · `#715C92` · `#C04BFF` | Canal da barra, energia do Eco e marca da forma copiada. |

## DA-02 · verificação

| Medida | Meta | Resultado |
| --- | --- | --- |
| R1 · escala | Aplicação uniforme a 2× e escala de cena UM05 | Células exibidas a 0,5×. Ícones a 48 px, roda e ciclo a 192 px, barra a 600 × 32 px. Daymon medido com 90 px no recorte da UM05. |
| R2 · leitura | Silhuetas distintas na resolução real do jogo | Franja e gola do Daymon, orelhas do Lince, visor do Autômato, juba do Yeti e capuz do Espectro distinguem as cinco formas. Estado indicado por forma e valor do friso, além da cor. |
| R3/R9 · contorno | Traços frios e suaves | Bordas azul-marinho em `#101923` e `#253045`. Molduras de 1 a 4 px nos PNGs, conforme função. Percentual de perímetro e P90 de traço dos retratos ficam sem aferição específica. |
| R4 · tons | Planos predominantes, detalhes econômicos | Dois a três planos por placa. Nos retratos, pele ou pelagem, tecido, equipamento e energia têm valores próprios. A contagem de cores efetivas foi deixada sem aferição. |
| R5 · saturação | Média HSV 0,20–0,55. Área com S > 0,80 até 10% | Média 0,342–0,535. Máximo de 2,3% da área sólida acima de 0,80 em um arquivo, nos acentos. Alfa de amostra ≥ 95%. |
| R6 · teste de cena | Fundo jogável Y′ ≤ 0,20 e ΔY′ ≥ 0,10 em pelo menos ⅔ do contorno | A faixa crítica aprovada da UM05 registra Y′ = 0,164 e contraste de silhueta de 90,6%. Sobre ela, os 15 retratos atingiram 78,3% a 100,0% de contorno com ΔY′ ≥ 0,10 a 48 px. |
| R7 · foco de inimigos | Reservar cor de ameaça conforme a ficha | A CC55 é interface. Magenta identifica o Eco em seu canal próprio. |
| R8/R10 · cor e construção | Cor estável por função, planos principais limpos | Cinco acentos do Seletor e roxo do Eco. Três janelas com quinas chanfradas. Acentos e selos locais. |
| R11 · montagem | Apoios constantes e leitura em funcionamento | 20 PNGs aferidos, sem toque de alfa nas bordas das células. Cinco trocas pelo controlador, recarga de 0,8 s, teste separado das quatro relações do ciclo e nove capturas de preenchimento. |

| Retrato a 48 px | Contorno apagado | Contorno disponível | Contorno selecionado |
| --- | ---: | ---: | ---: |
| Humano | 100,0% | 100,0% | 100,0% |
| Lince-Vagalume | 100,0% | 79,3% | 78,3% |
| Autômato | 100,0% | 100,0% | 100,0% |
| Yeti | 100,0% | 100,0% | 100,0% |
| Espectro | 96,3% | 100,0% | 98,8% |

A métrica dos retratos usa a máscara do busto e uma vizinhança de 5 × 5 px renderizada a 48 px. O fundo é o recorte Corredor fraturado da comparação oficial da UM05, cuja faixa jogável tem o maior Y′ entre os recortes novos. A composição do HUD na Câmara foi capturada a 1.280 × 720. Os PNGs do HUD são estáticos. O movimento da recarga, a seleção e a barra foram dirigidos pelos valores do jogo no ensaio.

| Segmento ativo | HP zero | HP pela metade | HP cheio |
| --- | ---: | ---: | ---: |
| Ato 1 | 0,0% | 50,0% | 100,0% |
| Ato 2 | 0,0% | 50,0% | 100,0% |
| Ato 3 | 0,0% | 50,3% | 100,0% |

O ensaio foi executado numa cópia do jogo. Incluiu os cinco estados de seleção, a alternância de recarga, as quatro relações do ciclo e os três atos. A integração definitiva e um teste completo de combate ficam pendentes. A execução terminou com avisos de descarte de recursos do Godot, depois da gravação das capturas.

## SHA-256

| Arquivo | SHA-256 |
| --- | --- |
| `CC55_ancoras.json` | `c9767aa34f8c4c3fcc6b81e0eefa31be419068412dacee035f102f240509dfdb` |
| `CC55_automato_apagado.png` | `39de650b9438933ac3f31a18cc242cfadd15505cee9201bfd1d25be95db60ad2` |
| `CC55_automato_disponivel.png` | `dcafb199240dd68e13d00c26d069182c7ebc86b878132357832b94cabaa2ff22` |
| `CC55_automato_selecionado.png` | `d3bd4dff3a9455bc7fc4db8e7537dfc7d05dec57426ce0f1ec9f84fb9cb6d53c` |
| `CC55_barra_eco_base.png` | `c1b518ce14e1d77415d63ae1fbfbd6cfb5ed7a37296f446f3d0b509d1c3753f1` |
| `CC55_barra_eco_carga.png` | `49836869f8f5e4647da653bf55742a40e5fb3375dea2becfcbe4ae7f1070f51c` |
| `CC55_cena.png` | `f0ccd16d98e51497ce34c2518625aa0870697b0f91ca2ce58717e9ed6048418a` |
| `CC55_ciclo.png` | `5cc6b981db9edf5cc83b6f83c6c965b2f6aba4cf769ed16952a13954086f3ad5` |
| `CC55_eco_alvo.png` | `976dd3a0f950960d89f3c37e55f4b52243cd59cc85d5bc412a13f97e2aa2e06b` |
| `CC55_espectro_apagado.png` | `56ac052b30a44878e611ff794ac3bfe847822df72757b90ce2cc3d0b4233d14b` |
| `CC55_espectro_disponivel.png` | `05534f6c2565e674b951222a7d9c04faac179bcf8fce774f85ead852614d4160` |
| `CC55_espectro_selecionado.png` | `6d958cc4319e89fbb3af9232db6519306f14427cfe44e13d5575f8769936ebcd` |
| `CC55_humano_apagado.png` | `af93a6d9caea8520c78024af891449a305aa80e43e23ea1c66b9081358c826d5` |
| `CC55_humano_disponivel.png` | `75d51ff361c7840fdee4d9e5793ec3263fcc6140f3190afb36d8daeb676fddb0` |
| `CC55_humano_selecionado.png` | `e919ddf44e8f31316cc9ef18b4741bd6a24816cf3f95e190554751dafa8e1440` |
| `CC55_lince_apagado.png` | `3346f933c679f3289a23680acd10e527f4ad15fc340438ab078edb61ab50a158` |
| `CC55_lince_disponivel.png` | `1a9ae566441c833e85c950b648c56c12f018224e62d2996e9259f5e1e588469c` |
| `CC55_lince_selecionado.png` | `418d0821a1fb49e0f799713cc08f427bc3faeeb99b9deed38944676b279d7fd3` |
| `CC55_roda.png` | `74f12099ea8b4233b265ea5f1d7840644d6be9884187f19be20420d0c8ad8d0a` |
| `CC55_yeti_apagado.png` | `5c9beeaa5ab2e7c2bdeb939a17352c388ffc17536eb474d3744a7494a14eb108` |
| `CC55_yeti_disponivel.png` | `3b9b2f90f68e448f9b9cc007e621708c021f3d168e3df1a8c0ef377ff71e6d57` |
| `CC55_yeti_selecionado.png` | `6622b412258b010c3a0076e2282257b93887b3509642d8ef16d117ac92fc503b` |
