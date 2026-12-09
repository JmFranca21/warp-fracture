# Quadro de pedidos de arte

Atualizado pelos agentes. Leia `PROTOCOLO.md` e `FLUXO_AUTOMATICO.md` antes de começar. Estados: `SUSPENSO`, `ABERTO`, `ENTREGUE`, `AJUSTE`, `APROVADO`, `AGUARDA JOÃO` (fichas novas), `INTEGRADO`.

| ID | O que é | Estado | Pedido | Entrega | Revisão |
|---|---|---|---|---|---|
| 00_padrao_visual | Diretriz oficial de arte DA-01 | APROVADO (diretriz) | — | [DA-01](entregas/00_padrao_visual/PADRAO_VISUAL_OFICIAL.md) | — |
| DA-02 | Régua numérica de consistência visual (complementa a DA-01; saída da auditoria do Deserto) | APROVADO (diretriz, 17/11/2026; revisada pelo ChatGPT) | [pedido](pedidos/DA02_regua_e_fichas_v2.md) | [DA-02 proposta](entregas/00_padrao_visual/DA-02_CONSISTENCIA.md) | — |
| DA-03 | Receita de cena (camadas, valores, estrutura, escala da decoração, terreno, luz) medida no Laboratório e em Verdâmia | APROVADO (diretriz, 24/11/2026; revisada pelo ChatGPT) | [pedido](pedidos/DA03_receita_de_cena.md) | [DA-03 proposta](entregas/00_padrao_visual/DA-03_RECEITA_DE_CENA.md) | — |
| DA-04 | Assinatura de estilo (linguagem gráfica comum do Laboratório e de Verdâmia) e quadro-chave do Deserto | ABERTO (24/11/2026); pedidos de arte do Deserto a partir da DF202 SUSPENSOS até o quadro-chave ser aprovado | [pedido](pedidos/DA04_assinatura_de_estilo.md) | [DA-04 proposta](entregas/00_padrao_visual/DA-04_ASSINATURA_DE_ESTILO.md) | — |
| DA-04 / DF-KEY | Quadros-chave do Deserto diurno e da Fábrica | ENTREGUE (v2) · APROVADO | — | [quadros e medidas](entregas/00_padrao_visual/DA04/ENTREGA.md) | João Marcelo, 25/11/2026 |
| A0_ficha_eco | Ficha de personagem do Eco (referência para A1–A5 e A9) | APROVADO (referência oficial) | [pedido](pedidos/A0_ficha_eco.md) | [entrega](entregas/A0_ficha_eco/) | [revisão](revisoes/A0_ficha_eco.md) |
| A1_eco_appear | Materialização do Eco, 8 quadros | INTEGRADO (v0.7, Fuga do Eco) | [pedido](pedidos/A1_eco_appear.md) | [entrega](entregas/A1_eco_appear/) | [revisão](revisoes/A1_eco_appear.md) |
| A2_eco_float | Eco pairando (loop), 6 quadros | INTEGRADO (v0.7, Fuga do Eco) | [pedido](pedidos/A2_eco_float.md) | [entrega](entregas/A2_eco_float/) | [revisão](revisoes/A2_eco_float.md) |
| A3_eco_avanco | Avanço flutuante agressivo (loop), 6 quadros. Substitui a A3_eco_run, que foi cancelada | INTEGRADO (v0.7, Fuga do Eco) | [pedido](pedidos/A3_eco_avanco.md) | [entrega](entregas/A3_eco_avanco/) | [revisão](revisoes/A3_eco_avanco.md) |
| A4_eco_grab | Agarrão no ar, 6 quadros (reescrito conforme a D01) | INTEGRADO (v0.7, Fuga do Eco) | [pedido](pedidos/A4_eco_grab.md) | [entrega](entregas/A4_eco_grab/) | [revisão](revisoes/A4_eco_grab.md) |
| A5_eco_vanish | Eco se desfazendo, 6 quadros | INTEGRADO (v0.7, Fuga do Eco) | [pedido](pedidos/A5_eco_vanish.md) | [entrega](entregas/A5_eco_vanish/) | [revisão](revisoes/A5_eco_vanish.md) |
| A9_fx_dobra_eco | Fenda da Dobra espectral (o Eco reaparece por ela), 8 quadros | INTEGRADO (v0.7, Fuga do Eco) | [pedido](pedidos/A9_fx_dobra_eco.md) | [entrega](entregas/A9_fx_dobra_eco/) | [revisão](revisoes/A9_fx_dobra_eco.md) |
| A6_entulho | 3 pedaços de teto do laboratório que caem | INTEGRADO (v0.7, Fuga do Eco) | [pedido](pedidos/A6_entulho.md) | [entrega](entregas/A6_entulho/) | [revisão](revisoes/A6_entulho.md) |
| A7_fx_poeira | Nuvem de poeira de impacto, 6 quadros | INTEGRADO (v0.7, Fuga do Eco) | [pedido](pedidos/A7_fx_poeira.md) | [entrega](entregas/A7_fx_poeira/) | [revisão](revisoes/A7_fx_poeira.md) |
| A8_fx_rachadura_teto | Rachadura se abrindo no teto, 4 quadros | INTEGRADO (v0.7, Fuga do Eco) | [pedido](pedidos/A8_fx_rachadura_teto.md) | [entrega](entregas/A8_fx_rachadura_teto/) | [revisão](revisoes/A8_fx_rachadura_teto.md) |

**Todos os pedidos seguem a DA-01** (e a DA-02, depois de aprovada). Propostas anteriores e rejeitadas do Eco não são referência.

**Fuga do Eco integrada na v0.7 (13/11/2026):** A1–A9 estão em uso no jogo e verificadas por `tools/test_fuga.gd` e por capturas. Detalhes na seção 13 do `HANDOFF.md`.

**Decisões:** [D01: locomoção do Eco](decisoes/D01_locomocao_eco.md), **DECIDIDA**: avanço flutuante; o Eco contorna o cenário pelo rastro do jogador e usa a Dobra espectral (A5, depois A9, depois A1) em vez de atravessar paredes.

**Escala do Eco:** todas as animações do Eco usam a **mesma escala de desenho da A2** (figura de 380 px na pose de pairar). Veja a [revisão da A2](revisoes/A2_eco_float.md).

**Continuidade entre pedidos:** o quadro 8 da A1 e o quadro 1 da A5 são iguais ao quadro 1 da A2. A A3 sai da pose da A2, e a A4 começa e termina na pose da A3.

## Fase Deserto de Ferrugem (pedido [DF](pedidos/DF_deserto_ferrugem.md))

| ID | O que é | Estado | Pedido | Entrega | Revisão |
|---|---|---|---|---|---|
| DF00 | Prancha de referência do Deserto (paleta, materiais, amostras) | ENTREGUE (aprovado pelo responsável) | [DF](pedidos/DF_deserto_ferrugem.md) | — | — |
| DF01 | Ficha do Robô e do Drone do deserto | REFAZER (auditoria 17/11/2026); v2 SUSPENSA até aprovar a DF02 v2 | [DF](pedidos/DF_deserto_ferrugem.md) · [v2](pedidos/DA02_regua_e_fichas_v2.md) | — | — |
| DF10–DF12 | Fundos das Dunas em parallax | INTEGRADO (v0.8); A REFAZER (DF200, DF201) | [DF](pedidos/DF_deserto_ferrugem.md) | — | — |
| DF20–DF28 | Terreno, paredes, piso, esteira, trilho e cabo | INTEGRADO (v0.8); DF20, DF21 e DF25 substituídos pela DF205; paredes DF22–DF24 A REFAZER (DF202) | [DF](pedidos/DF_deserto_ferrugem.md) | — | — |
| DF30–DF39 | Objetos de cenário e portas | INTEGRADO (v0.8, 17/11/2026) | [DF](pedidos/DF_deserto_ferrugem.md) | — | — |
| DF50–DF57 | Prensas, serra, plataformas, válvulas e gancho | INTEGRADO (v0.8, 17/11/2026) | [DF](pedidos/DF_deserto_ferrugem.md) | — | — |
| DF60–DF71 | Robôs, drones e seus projéteis | INTEGRADO (v0.8, 17/11/2026) | [DF](pedidos/DF_deserto_ferrugem.md) | — | — |
| DF80–DF86 | Efeitos de máquinas, areia, impacto e vento | INTEGRADO (v0.8, 17/11/2026) | [DF](pedidos/DF_deserto_ferrugem.md) | — | — |
| DF00 v2 | Prancha de referência do Deserto pela DA-03 | ENTREGUE | [DF](pedidos/DF_deserto_ferrugem.md) | — | [Prancha, comparação e aferição](entregas/DF00/ENTREGA_v2.md) |
| DF205 | Terreno do Deserto de Ferrugem · 22 peças | APROVADO (Pacote 3, 25/11/2026) · INTEGRADO (dev/deserto, 25/11/2026) | [DF](pedidos/DF_refacao_cena.md) | [Peças e encaixes](entregas/DF205/ENTREGA_v2.md) | — |
| DF200 | Céu do crepúsculo de tempestade | ENTREGUE | [DF](pedidos/DF_refacao_cena.md) | — | [Céu, comparação e aferição](entregas/DF200/ENTREGA.md) |
| DF200 diurno | Céu aprovado das Dunas | APROVADO (Pacote 3) · INTEGRADO (dev/deserto, 25/11/2026) | [DF](pedidos/DF_refacao_cena.md) | [Céu diurno](entregas/DF200/DF200_ceu_diurno.png) | — |
| DF202 | Fundos da Fábrica e do Salão | APROVADO (Pacote 4, 25/11/2026) · INTEGRADO (dev/deserto, 25/11/2026) | — | [Entrega](entregas/DF202/ENTREGA.md) | — |
| DF207 | Peças suspensas | APROVADO (Pacote 7, 25/11/2026) · INTEGRADO (dev/deserto, 25/11/2026) | — | [Entrega](entregas/DF207/ENTREGA_v2.md) | — |
| DF221 | Iluminação e enfeites de parede (5 peças) | APROVADO (Pacote 10) · INTEGRADO (dev/deserto, 25/11/2026) | — | [Peças e cenas](entregas/DF221/ENTREGA_v2.md) | — |
| DF220 | Marcos do cenário (6 peças) | APROVADO (Pacote 9) · INTEGRADO (dev/deserto, 25/11/2026) | — | [Peças e cenas](entregas/DF220/ENTREGA_v2.md) | — |
| DF209 | Efeitos de ambiente | APROVADO (Pacote 8 refeito) · INTEGRADO (dev/deserto, 25/11/2026) | — | [Folhas e animações](entregas/DF209/ENTREGA_v2.md) | — |
| DF208 | Primeiro plano exterior e interior | APROVADO (Pacote 7, 25/11/2026) · INTEGRADO (dev/deserto, 25/11/2026) | — | [Entrega](entregas/DF208/ENTREGA_v2.md) | — |
| DF206 | Decoração das Dunas e da Fábrica (24 peças) | APROVADO (Pacote 6, 25/11/2026) · INTEGRADO (dev/deserto, 25/11/2026) | — | [Pranchas e cenas](entregas/DF206/ENTREGA_v2.md) | — |
| DF204 | Estruturas de fundo do Deserto (10 peças) | APROVADO (Pacote 5, 25/11/2026) · INTEGRADO (dev/deserto, 25/11/2026) | — | [Atlas e cenas](entregas/DF204/ENTREGA_v2.md) | — |
| DF203 | Fundo da Câmara da Forja | APROVADO (Pacote 4, 25/11/2026) · INTEGRADO (dev/deserto, 25/11/2026) | — | [Entrega](entregas/DF203/ENTREGA.md) | — |
| DF201 | Dunas de Sucata · fundo intermediário diurno | APROVADO (Pacote 3, 25/11/2026) · INTEGRADO (dev/deserto, 25/11/2026) | [DF](pedidos/DF_refacao_cena.md) | [Camadas e parallax](entregas/DF201/ENTREGA_v2.md) | — |
| DF200 diurno | Céu aprovado das Dunas | APROVADO (Pacote 3) | [DF](pedidos/DF_refacao_cena.md) | [Céu diurno](entregas/DF200/DF200_ceu_diurno.png) | — |
| DF202 | Fundos da Fábrica e do Salão | APROVADO (Pacote 4, 25/11/2026) | — | [Entrega](entregas/DF202/ENTREGA.md) | — |
| DF207 | Peças suspensas | APROVADO (Pacote 7, 25/11/2026) | — | [Entrega](entregas/DF207/ENTREGA_v2.md) | — |
| DF225 | Comportas da Câmara e da Saída | APROVADO (Pacote 14) · INTEGRADO (dev/deserto, 25/11/2026; defeitos em docs/fases/deserto_ferrugem/auditoria_pacotes_11_20.md) | — | [Entrega](entregas/DF225/ENTREGA_v2.md) | — |
| DF210 | Estação, placa e coletáveis | ENTREGUE (Pacote 15) · INTEGRADO (dev/deserto, 25/11/2026; defeitos em docs/fases/deserto_ferrugem/auditoria_pacotes_11_20.md) | — | [Entrega](entregas/DF210/ENTREGA_v2.md) | — |
| DF87–DF99 v2 | Autômato, braço-ímã e habilidades | ENTREGUE (Pacote 16) · INTEGRADO (dev/deserto, 25/11/2026; defeitos em docs/fases/deserto_ferrugem/auditoria_pacotes_11_20.md) | — | [Corpo](entregas/DF90/ENTREGA_v2.md) · [Braço](entregas/DF97/ENTREGA_v2.md) · [Pulso](entregas/DF99/ENTREGA_v2.md) | — |
| DF60–DF71 v2 | Sentinela, drone e projéteis | ENTREGUE (Pacote 17) · INTEGRADO (dev/deserto, 25/11/2026; defeitos em docs/fases/deserto_ferrugem/auditoria_pacotes_11_20.md) | — | [Sentinela](entregas/DF60/ENTREGA_v2.md) · [Drone](entregas/DF66/ENTREGA_v2.md) | — |
| DF80–DF85 v2 | Efeitos de cenário e combate | ENTREGUE (Pacote 18) · INTEGRADO (dev/deserto, 25/11/2026; defeitos em docs/fases/deserto_ferrugem/auditoria_pacotes_11_20.md) | — | [Entrega](entregas/DF80/ENTREGA_v2.md) | — |
| DF100–DF112 v2 | Forja-Mãe modular e efeitos | ENTREGUE (Pacote 19) · INTEGRADO (dev/deserto, 25/11/2026; defeitos em docs/fases/deserto_ferrugem/auditoria_pacotes_11_20.md) | — | [Entrega](entregas/DF100/ENTREGA_v2.md) | — |
| DF100–DF112 v3 | Forja-Mãe recriada em 12 peças modulares | ENTREGUE (`ef2d879`, main) · VERIFICADO e INTEGRADO (dev/revisao-geral, 27/11/2026; DF107 e DF108 com ressalva: pedidos REV-03 e REV-08) | — | [Atlas](entregas/DF100/DF100_atlas_v3.json) · [Entrega](entregas/DF100/ENTREGA_v3.md) | [Auditoria v3](../docs/revisao_geral/auditoria_forja_v3.md) |
| DF_UNIDADE | Conferência visual do Deserto | ENTREGUE (Pacote 20) | — | [Pranchas e encaixe da mira](entregas/DF_UNIDADE/ENTREGA.md) | — |
| DF224 | Plataformas móveis, válvula e gancho | APROVADO (Pacote 13) · INTEGRADO (dev/deserto, 25/11/2026; defeitos em docs/fases/deserto_ferrugem/auditoria_pacotes_11_20.md) | — | [Entrega](entregas/DF224/ENTREGA_v2.md) | — |
| DF223 | Prensas e serra | APROVADO (Pacote 12) · INTEGRADO (dev/deserto, 25/11/2026; defeitos em docs/fases/deserto_ferrugem/auditoria_pacotes_11_20.md) | — | [Entrega](entregas/DF223/ENTREGA_v2.md) | — |
| DF222 | Esteira e trilhos | APROVADO (Pacote 11) · INTEGRADO (dev/deserto, 25/11/2026; defeitos em docs/fases/deserto_ferrugem/auditoria_pacotes_11_20.md) | — | [Entrega](entregas/DF222/ENTREGA_v2.md) | — |
| DF221 | Iluminação e enfeites de parede (5 peças) | APROVADO (Pacote 10) | — | [Peças e cenas](entregas/DF221/ENTREGA_v2.md) | — |
| DF220 | Marcos do cenário (6 peças) | APROVADO (Pacote 9) | — | [Peças e cenas](entregas/DF220/ENTREGA_v2.md) | — |
| DF209 | Efeitos de ambiente | APROVADO (Pacote 8 refeito) | — | [Folhas e animações](entregas/DF209/ENTREGA_v2.md) | — |
| DF208 | Primeiro plano exterior e interior | APROVADO (Pacote 7, 25/11/2026) | — | [Entrega](entregas/DF208/ENTREGA_v2.md) | — |
| DF206 | Decoração das Dunas e da Fábrica (24 peças) | APROVADO (Pacote 6, 25/11/2026) | — | [Pranchas e cenas](entregas/DF206/ENTREGA_v2.md) | — |
| DF204 | Estruturas de fundo do Deserto (10 peças) | APROVADO (Pacote 5, 25/11/2026) | — | [Atlas e cenas](entregas/DF204/ENTREGA_v2.md) | — |
| DF203 | Fundo da Câmara da Forja | APROVADO (Pacote 4, 25/11/2026) | — | [Entrega](entregas/DF203/ENTREGA.md) | — |
| DF201 | Dunas de Sucata · fundo intermediário diurno | APROVADO (Pacote 3, 25/11/2026) | [DF](pedidos/DF_refacao_cena.md) | [Camadas e parallax](entregas/DF201/ENTREGA_v2.md) | — |
| DF01 | Ficha do Robô e do Drone do deserto | ENTREGUE (v2) · APROVADO | [DF](pedidos/DF_deserto_ferrugem.md) | [ficha e conferências](entregas/DF01/ENTREGA_v2.md) | João Marcelo, 25/11/2026 |
| DF10–DF12 | Fundos das Dunas em parallax | ENTREGUE | [DF](pedidos/DF_deserto_ferrugem.md) | — | — |
| DF20–DF28 | Terreno, paredes, piso, esteira, trilho e cabo | ENTREGUE | [DF](pedidos/DF_deserto_ferrugem.md) | — | — |
| DF30–DF39 | Objetos de cenário e portas | ENTREGUE | [DF](pedidos/DF_deserto_ferrugem.md) | — | — |
| DF50–DF57 | Prensas, serra, plataformas, válvulas e gancho | ENTREGUE | [DF](pedidos/DF_deserto_ferrugem.md) | — | — |
| DF60–DF71 | Robôs, drones e seus projéteis | ENTREGUE | [DF](pedidos/DF_deserto_ferrugem.md) | — | — |
| DF80–DF86 | Efeitos de máquinas, areia, impacto e vento | ENTREGUE | [DF](pedidos/DF_deserto_ferrugem.md) | — | — |

Todos os assets do pedido DF foram **integrados na campanha principal na v0.8** (17/11/2026), em `assets/deserto/`, pelo `tools/import_deserto.py` (layout e máquinas vindos da branch do protótipo, reescritos na `main`). Nenhum asset do DF ficou sem uso. As entregas DF ainda não têm revisão cruzada registrada em `revisoes/`.

## Fase 2: Deserto de Ferrugem (proposta de campanha, 11/11/2026)

Visão geral, divergências e plano: [proposta da Fase 2](../docs/fases/deserto_ferrugem/proposta_fase2.md). **D02–D05 decididas em 12/11/2026 (recomendações aceitas).** Fichas novas (DF02, DF03, PT00) só viram referência depois da aprovação do João Marcelo; os lotes 2 e 3 esperam a ficha correspondente.

| Decisão | Tema | Estado |
|---|---|---|
| [D02](decisoes/D02_passagem_verdamia_deserto.md) | Passagem entre Verdâmia e o Deserto, e save | DECIDIDA (12/11/2026) |
| [D03](decisoes/D03_forma_deserto.md) | Forma de Daymon no Deserto (Autômato recomendado) | DECIDIDA (12/11/2026) |
| [D04](decisoes/D04_chefe_deserto.md) | Chefe do Deserto (Forja-Mãe recomendada) | DECIDIDA (12/11/2026) |
| [D05](decisoes/D05_portais.md) | Portais: linguagem, peças e integração | DECIDIDA (12/11/2026) |

| ID | O que é | Estado | Pedido | Entrega | Revisão |
|---|---|---|---|---|---|
| DF02 | Ficha do Autômato (lote 1) | REFAZER (auditoria 17/11/2026); v2 ABERTA (prompt 2) | [pedido](pedidos/DF02_ficha_automato.md) · [v2](pedidos/DA02_regua_e_fichas_v2.md) | [entrega](entregas/DF02/) | — |
| DF03 | Ficha da Forja-Mãe e esquema da arena (lote 1) | ENTREGUE (AGUARDA JOÃO; pacote Revisão v2 de 13/11/2026) | [pedido](pedidos/DF03_ficha_forja_mae.md) | [entrega](entregas/DF03/) | — |
| DF02 | Ficha do Autômato (lote 1) | ENTREGUE (v2) · APROVADO | [pedido](pedidos/DF02_ficha_automato.md) | [ficha e conferências](entregas/DF02/ENTREGA_v2.md) | João Marcelo, 25/11/2026 |
| DF03 | Ficha da Forja-Mãe e esquema da arena (lote 1) | ENTREGUE (v2) · APROVADO | [pedido](pedidos/DF03_ficha_forja_mae.md) | [ficha e conferências](entregas/DF03/ENTREGA_v2.md) | João Marcelo, 25/11/2026 |
| PT00 | Ficha dos portais e do Receptáculo (lote 1) | ENTREGUE (AGUARDA JOÃO; pacote Revisão v2 de 13/11/2026) | [pedido](pedidos/PT00_ficha_portais.md) | [entrega](entregas/PT00/) | — |
| DF87–DF99 | Autômato: 7 folhas do corpo, braço, rebite, disparo, feixe e pulso (lote 2) | INTEGRADO (v0.8, 17/11/2026; a ficha DF02 ainda aguarda o João) | [pedido](pedidos/DF87-DF99_automato.md) | entregas DF87, DF88, DF90–DF99 | — |
| PT10–PT23 | Arco de Dobra, glifos, Receptáculo, membrana e Fenda (lote 2) | INTEGRADO (v0.8, 17/11/2026; a ficha PT00 ainda aguarda o João) | [pedido](pedidos/PT10-PT23_portais.md) | entregas PT10–PT13, PT15, PT20–PT23 | — |
| DF100–DF112 | Forja-Mãe: corpo, lente, peito, braço, martelo, núcleo, escotilha, grade e efeitos (lote 3) | INTEGRADO (v0.8, 17/11/2026; a ficha DF03 ainda aguarda o João) | [pedido](pedidos/DF100-DF112_forja_mae.md) | entregas DF100–DF108, DF110–DF112 | — |

## Fase Verdâmia

Pacote completo em [VD_verdamia](entregas/VD_verdamia/) (64 assets em 67 PNGs). **Integrado ao jogo na v0.6 (11/11/2026).** Revisão, medidas e destino de cada asset: [revisão VD_verdamia](revisoes/VD_verdamia.md).

| ID | O que é | Estado |
|---|---|---|
| D0 / E0 / VD00 | Referências do Lince, inimigos e ambiente | APROVADO (referência; não entra no jogo) |
| D | 11 animações do Lince-Vagalume (wall, claw e flash na versão `_v2`) | INTEGRADO |
| E | Esporângio (3), Mariposa (2), Rainha Micélia (16 folhas) e 7 objetos de cenário | INTEGRADO |
| VD | Terreno (7), parallax (3), efeitos (7), projéteis (2), checkpoint, barreira e fragmento | INTEGRADO |

**61 assets integrados e verificados no jogo, 3 referências, nenhum pendente.** A revisão lista 7 pedidos de ajuste que não bloqueiam (escala entre folhas do Lince, garras no ar, esquiva, fim da morte da Rainha, contorno de `esporos_3`, subsolo repetível e miolo da parede).

## Fase 3: Nivária (universo de gelo)

Proposta e decisões: [proposta da Fase 3](../docs/fases/nivaria/proposta_fase3.md). D07 e D08 aprovadas pelo João (19/11/2026); D06 (lugar na campanha) em aberto. Pedidos do lote 1: [GL](pedidos/GL_lote1_fichas.md). Lote 2: [GL lote 2](pedidos/GL_lote2_producao.md).

| ID | O que é | Estado | Pedido | Entrega | Revisão |
|---|---|---|---|---|---|
| GL00 | Prancha de referência de Nivária (paleta, materiais, cenas, valores) | ENTREGUE | [GL](pedidos/GL_lote1_fichas.md) | [Prancha e aferição](entregas/GL00/ENTREGA.md) | — |
| GL01 | Ficha do Daymon de inverno (camada polar, cachecol) | ENTREGUE (v2, aprovada) | [GL](pedidos/GL_lote1_fichas.md) | [Ficha e comparação](entregas/GL01/ENTREGA_v2.md) | — |
| GL02 | Ficha dos inimigos: Gelinho, Drone Gélido, Morcego-de-Cristal | ENTREGUE (v2, aprovada) | [GL](pedidos/GL_lote1_fichas.md) | [Ficha, comparação e aferição DA-02](entregas/GL02/ENTREGA_v2.md) | — |
| GL03 | Ficha do Guardião Glacial e esquema da arena | ENTREGUE (v2, aprovada) | [GL](pedidos/GL_lote1_fichas.md) | [Ficha, arena e comparação](entregas/GL03/ENTREGA_v2.md) | — |
| GL04 | Prancha de objetos, perigos e coletáveis | ENTREGUE (v2, aprovada) | [GL](pedidos/GL_lote1_fichas.md) | [Prancha e comparação](entregas/GL04/ENTREGA_v2.md) | — |
| GL10 | Daymon de inverno: folhas do corpo (7 animações) | ABERTO | [GL lote 2](pedidos/GL_lote2_producao.md) | — | — |
| GL11 | Braço armado de inverno | ABERTO | [GL lote 2](pedidos/GL_lote2_producao.md) | — | — |
| GL12 | Cachecol em peças | ABERTO | [GL lote 2](pedidos/GL_lote2_producao.md) | — | — |
| GL13 | Geada e bloco de gelo | ABERTO | [GL lote 2](pedidos/GL_lote2_producao.md) | — | — |
| GL14 | Pulso Térmico (efeito) | ABERTO | [GL lote 2](pedidos/GL_lote2_producao.md) | — | — |
| GL30 | Gelinho: animação e sopro | ABERTO | [GL lote 2](pedidos/GL_lote2_producao.md) | — | — |
| GL31 | Drone Gélido: animação, esfera e gelo no chão | ABERTO | [GL lote 2](pedidos/GL_lote2_producao.md) | — | — |
| GL32 | Morcego-de-Cristal: animação | ABERTO | [GL lote 2](pedidos/GL_lote2_producao.md) | — | — |
| GL50 | Fundo distante: céu da noite polar | ABERTO (DA-03 aprovada) | [GL lote 2](pedidos/GL_lote2_producao.md) | — | — |
| GL51 | Fundo intermediário: cordilheira e encostas | ABERTO (DA-03 aprovada) | [GL lote 2](pedidos/GL_lote2_producao.md) | — | — |
| GL52 | Fundos da Caverna de Cristal | ABERTO (DA-03 aprovada) | [GL lote 2](pedidos/GL_lote2_producao.md) | — | — |
| GL53 | Fundo da Arena do Guardião | ABERTO (DA-03 aprovada) | [GL lote 2](pedidos/GL_lote2_producao.md) | — | — |
| GL54 | Estrutura de fundo (peças grandes) | ABERTO (DA-03 aprovada) | [GL lote 2](pedidos/GL_lote2_producao.md) | — | — |
| GL55 | Terreno completo | ABERTO (DA-03 aprovada) | [GL lote 2](pedidos/GL_lote2_producao.md) | — | — |
| GL56 | Decoração média e pequena | ABERTO (DA-03 aprovada) | [GL lote 2](pedidos/GL_lote2_producao.md) | — | — |
| GL57 | Moldura (o que desce do alto) | ABERTO (DA-03 aprovada) | [GL lote 2](pedidos/GL_lote2_producao.md) | — | — |
| GL58 | Primeiro plano | ABERTO (DA-03 aprovada) | [GL lote 2](pedidos/GL_lote2_producao.md) | — | — |
| GL59 | Efeitos de ambiente | ABERTO (DA-03 aprovada) | [GL lote 2](pedidos/GL_lote2_producao.md) | — | — |
| GL70 | Objetos animados: perigos | ABERTO | [GL lote 2](pedidos/GL_lote2_producao.md) | — | — |
| GL71 | Objetos animados: interação e coletáveis | ABERTO | [GL lote 2](pedidos/GL_lote2_producao.md) | — | — |
| GL90 | Glifo de Nivária e ícone de Geada | ABERTO | [GL lote 2](pedidos/GL_lote2_producao.md) | — | — |
| GL100 | Guardião Glacial: poses (lote 3) | ABERTO | [GL lote 2](pedidos/GL_lote2_producao.md) | — | — |
| GL101 | Guardião Glacial: placas e núcleo (lote 3) | ABERTO | [GL lote 2](pedidos/GL_lote2_producao.md) | — | — |
| GL102 | Guardião Glacial: efeitos (lote 3) | ABERTO | [GL lote 2](pedidos/GL_lote2_producao.md) | — | — |

## Deserto de Ferrugem: pacote completo v2 (uma só mão, DA-04)

Pedido: [DF pacote completo v2](pedidos/DF_pacote_completo_v2.md) (25/11/2026). Refaz **todos** os assets do Deserto na linguagem comum do Laboratório e de Verdâmia: bíblia [DF-BASE], quadro-chave, fichas DF02 v2, DF01 v2 e DF03 v2, cenário (DF201 v2, DF205 v2, DF202–DF209), máquinas e objetos (DF220–DF225, DF210), Autômato (DF87–DF99 v2), inimigos (DF60–DF71 v2, DF64b, DF69c), efeitos (DF80–DF85 v2), Forja-Mãe (DF100–DF112 v2) e a prancha DF-UNIDADE. Os pedidos ainda abertos da tabela abaixo (DF202–DF210, DF03 v2) passam a seguir este pacote.

| Etapa | Estado |
|---|---|
| 0. DF-BASE e quadro-chave (DA-04) | ABERTO |
| 1. Fichas DF02 v2, DF01 v2, DF03 v2 | ABERTO (em ordem) |
| 2. Cenário DF201 v2, DF205 v2, DF202–DF209 | ABERTO (depois do quadro-chave) |
| 3. Máquinas e objetos DF220–DF225, DF210 | ABERTO (depois do quadro-chave) |
| 4. Autômato DF87–DF99 v2 | SUSPENSO até aprovar a DF02 v2 |
| 5. Inimigos DF60–DF71 v2, DF64b, DF69c | SUSPENSO até aprovar a DF01 v2 |
| 6. Efeitos DF80–DF85 v2 | ABERTO (depois do quadro-chave) |
| 7. Forja-Mãe DF100–DF112 v2 | SUSPENSO até aprovar a DF03 v2 e a DF203 |
| 8. DF-UNIDADE | SUSPENSO até o fim do pacote |

## Deserto de Ferrugem: refação da cena (DA-03)

Pedido: [DF refação](pedidos/DF_refacao_cena.md) (24/11/2026). Inventário de arte das quatro fases: [docs/INVENTARIO_DE_ARTE.md](../docs/INVENTARIO_DE_ARTE.md).

| ID | O que é | Estado | Pedido | Entrega | Revisão |
|---|---|---|---|---|---|
| DF00 v2 | Prancha do Deserto com os valores da DA-03 | APROVADO pelo João (24/11/2026) e publicado na `main` (`9aae70b`) | [DF refação](pedidos/DF_refacao_cena.md) | [entregas/DF00](entregas/DF00/ENTREGA_v2.md) | Claude: Autômato atual sobre as Dunas pintadas, com o halo do jogo, 71–76% de separação (ver DF205) |
| DF200 | Fundo distante: céu do crepúsculo de tempestade | APROVADO e publicado na `main` (`df38a74`); INTEGRADO na `dev/deserto` (HANDOFF 15.4 e 15.5) | [DF refação](pedidos/DF_refacao_cena.md) | — | — |
| DF201 | Fundo intermediário: dunas, carcaças e chaminés (duas camadas, 0,20 e 0,38) | APROVADO e publicado na `main` (`72d048f`); INTEGRADO na `dev/deserto` (HANDOFF 15.5; emenda da 0,38 corrigida no import) · INTEGRADO (dev/deserto, 25/11/2026) | [DF refação](pedidos/DF_refacao_cena.md) | — | — |
| DF202 | Fundos internos: Fábrica e Salão do Núcleo | ABERTO | [DF refação](pedidos/DF_refacao_cena.md) | — | — |
| DF203 | Fundo da Câmara da Forja | ABERTO | [DF refação](pedidos/DF_refacao_cena.md) | — | — |
| DF204 | Estrutura de fundo (peças grandes) | ABERTO | [DF refação](pedidos/DF_refacao_cena.md) | — | — |
| DF205 | Terreno completo (22 peças no formato do terreno de Verdâmia; gabarito de colisões) | APROVADO pelo João (24/11/2026), publicado na `main` (`cbdd27c`); INTEGRADO na `dev/deserto` (HANDOFF 15.3); retoque dos cantos de areia APROVADO e publicado na `main` (`df38a74`), integrado na `dev/deserto` ([pedido](pedidos/DF205_retoque_cantos.md)) · INTEGRADO (dev/deserto, 25/11/2026) | [DF refação](pedidos/DF_refacao_cena.md) | — | — |
| DF206 | Decoração média e pequena | ABERTO | [DF refação](pedidos/DF_refacao_cena.md) | — | — |
| DF207 | Moldura | ABERTO | [DF refação](pedidos/DF_refacao_cena.md) | — | — |
| DF208 | Primeiro plano | ABERTO | [DF refação](pedidos/DF_refacao_cena.md) | — | — |
| DF209 | Efeitos de ambiente | ABERTO | [DF refação](pedidos/DF_refacao_cena.md) | — | — |
| DF210 | Placa, estação, célula, núcleo e registro do Deserto | ABERTO | [DF refação](pedidos/DF_refacao_cena.md) | — | — |
| DF03 v2 | Retoque da Forja-Mãe (DF03, DF100–DF108) | ABERTO | [DF refação](pedidos/DF_refacao_cena.md) | — | — |

## Revisão geral: pedidos de arte abertos (27/11/2026)

Pedido: [REV_pedidos_de_arte.md](pedidos/REV_pedidos_de_arte.md). Saíram da revisão geral (`docs/revisao_geral/RELATORIO.md`). Cada um diz o paliativo que sai do jogo quando a peça chegar.

| ID | O que é | Estado | Pedido | Entrega | Revisão |
|---|---|---|---|---|---|
| REV-01 | DF98 v3: feixe do Ímã (segmento repetível sem ímã e garra de luz na ponta) | RESOLVIDO NO JOGO (recorte da v2 + ponta da v1, 30/11/2026); desenho novo opcional | [REV](pedidos/REV_pedidos_de_arte.md) | — | — |
| REV-02 | DF66 v3 e DF68 v3: lente do drone inteira | RESOLVIDO por script (tools/tratar_arte_revisao.py, 30/11/2026) | [REV](pedidos/REV_pedidos_de_arte.md) | — | — |
| REV-03 | DF107 v4: aviso da escotilha legível na escala do jogo | RESOLVIDO por código (escotilhas piscam com brilho, 30/11/2026) | [REV](pedidos/REV_pedidos_de_arte.md) | — | — |
| REV-04 | DF87 v3: rebite girando em 4 quadros | RESOLVIDO por código (rastro em vai-e-volta, 30/11/2026) | [REV](pedidos/REV_pedidos_de_arte.md) | — | — |
| REV-05 | DF210 v3: coletáveis animados | RESOLVIDO por código (brilho que pulsa, 30/11/2026) | [REV](pedidos/REV_pedidos_de_arte.md) | — | — |
| REV-06 | DF200: céu diurno reexportado (arquivo íntegro) | RESOLVIDO NO JOGO (recomposição); falta só o arquivo íntegro na entrega | [REV](pedidos/REV_pedidos_de_arte.md) | — | — |
| REV-07 | DF22 v2 e DF53 v2: fachada da Fábrica e plataformas com correntes | MANTIDO (conferido na cena: combina com a v2), desenho novo opcional | [REV](pedidos/REV_pedidos_de_arte.md) | — | — |
| REV-08 | DF108 v4: fogo da grade que pulsa | RESOLVIDO por código (brilho acompanha o fogo, 30/11/2026) | [REV](pedidos/REV_pedidos_de_arte.md) | — | — |
| REV-09 | Nivária: módulos de terreno e apoio do bloco suspenso (combinar com o Caio) | ABERTO | [REV](pedidos/REV_pedidos_de_arte.md) | — | — |

## Fase 4 e final: Umbra e Câmara Central (proposta de 30/11/2026)

Roteiro: [roteiro_fase4_e_final.md](../docs/fases/umbra_final/roteiro_fase4_e_final.md). Pedidos gerados por `tools/gen_pedidos_umbra_final.py`. Decisões D09–D14 tomadas em 30/11/2026; nada aqui mexe em Nivária.

| ID | O que é | Estado | Pedido | Entrega | Revisão |
|---|---|---|---|---|---|
| UM00 | Prancha de referência de Umbra | APROVADO | [UM lote 1](pedidos/UM_lote1_fichas.md) | [Prancha e aferição](entregas/UM00/ENTREGA.md) | Aprovada por João Marcelo em 01/12/2026 |
| UM01 | Ficha do Espectro | APROVADO | [UM lote 1](pedidos/UM_lote1_fichas.md) | [Ficha e aferição](entregas/UM01/ENTREGA.md) | Aprovada por João Marcelo em 01/12/2026 |
| UM02 | Ficha dos inimigos de Umbra | APROVADO | [UM lote 1](pedidos/UM_lote1_fichas.md) | [Ficha e aferição](entregas/UM02/ENTREGA.md) | Aprovada por João Marcelo em 01/12/2026 |
| UM03 | Ficha do Eco final (base, quatro formas e colosso) | APROVADO | [UM lote 1](pedidos/UM_lote1_fichas.md) | [Fichas e aferição](entregas/UM03/ENTREGA.md) | Aprovada por João Marcelo em 01/12/2026 |
| UM04 | Prancha de objetos, perigos e coletáveis de Umbra | APROVADO | [UM lote 1](pedidos/UM_lote1_fichas.md) | [Prancha e aferição](entregas/UM04/ENTREGA.md) | Aprovada por João Marcelo em 01/12/2026 |
| UM05 | Prancha da Câmara Central | APROVADO | [UM lote 1](pedidos/UM_lote1_fichas.md) | [Pranchas e aferição](entregas/UM05/ENTREGA.md) | Aprovada por João Marcelo em 01/12/2026 |
| UM10–UM90 | Produção de Umbra (26 pedidos) | ABERTO | [UM lote 2](pedidos/UM_lote2_producao.md) | — | — |
| UM10 | Espectro · folhas de movimento | ENTREGUE | [UM10](pedidos/UM_lote2_producao.md#um10-espectro-folhas-de-movimento) | [PNGs, prancha e aferição](entregas/UM10/ENTREGA.md) | Aprovada por João Marcelo em 03/12/2026 |
| UM11 | Espectro · Toque Drenante e Eclipse | ENTREGUE | [UM11](pedidos/UM_lote2_producao.md#um11-espectro-toque-drenante-e-eclipse) | [PNGs, pranchas e aferição](entregas/UM11/ENTREGA.md) | Aprovada por João Marcelo em 03/12/2026 |
| UM12 | Espectro · Exposição | ENTREGUE | [UM12](pedidos/UM_lote2_producao.md#um12-espectro-exposição-sobreposição) | [PNGs, prancha e aferição](entregas/UM12/ENTREGA.md) | Aprovada por João Marcelo em 03/12/2026 |
| UM13 | Transformação Daymon ↔ Espectro | ENTREGUE | [UM13](pedidos/UM_lote2_producao.md#um13-transformação-daymon--espectro) | [PNGs, prancha e aferição](entregas/UM13/ENTREGA.md) | Aprovada por João Marcelo em 03/12/2026 |
| UM14 | Efeitos do Espectro | ENTREGUE | [UM14](pedidos/UM_lote2_producao.md#um14-efeitos-do-espectro) | [PNGs, prancha e aferição](entregas/UM14/ENTREGA.md) | Aprovada por João Marcelo em 03/12/2026 |
| UM30 | Sombra Imitadora | ENTREGUE | [UM30](pedidos/UM_lote2_producao.md#um30-sombra-imitadora-folha-de-animação) | [PNGs, prancha e aferição](entregas/UM30/ENTREGA.md) | Aprovada por João Marcelo em 03/12/2026 |
| UM31 | Olho Farol e cone de luz | ENTREGUE | [UM31](pedidos/UM_lote2_producao.md#um31-olho-farol-folha-de-animação-e-cone-de-luz) | [PNGs, prancha e aferição](entregas/UM31/ENTREGA.md) | Aprovada por João Marcelo em 03/12/2026 |
| UM32 | Enguia do Vazio e rasgo de parede | ENTREGUE | [UM32](pedidos/UM_lote2_producao.md#um32-rasga-vão-folha-de-animação-e-rasgo) | [PNGs, prancha e aferição](entregas/UM32/ENTREGA.md) | Aprovada por João Marcelo em 03/12/2026 |
| UM50 | Fundo distante de Umbra | ENTREGUE | [UM50](pedidos/UM_lote2_producao.md#um50-fundo-distante-o-vazio-de-umbra) | [PNGs, prancha e aferição](entregas/UM50/ENTREGA.md) | Aprovada por João Marcelo em 03/12/2026 |
| UM51 | Ilhas e pedaços de outros mundos | ENTREGUE | [UM51](pedidos/UM_lote2_producao.md#um51-fundo-intermediário-ilhas-e-pedaços-de-outros-mundos) | [PNGs, prancha e aferição](entregas/UM51/ENTREGA.md) | Aprovada por João Marcelo em 03/12/2026 |
| UM52 | Fundo do Jardim de Faróis | ENTREGUE | [UM52](pedidos/UM_lote2_producao.md#um52-fundo-do-jardim-de-faróis) | [PNGs, prancha e aferição](entregas/UM52/ENTREGA.md) | Aprovada por João Marcelo em 03/12/2026 |
| UM53 | Fundo do Instante e anel da Câmara do Hélix | ENTREGUE | [UM53](pedidos/UM_lote2_producao.md#um53-fundo-do-instante-a-câmara-do-hélix-congelada) | [Texturas, prancha e aferição](entregas/UM53/ENTREGA.md) | Aprovada por João Marcelo em 01/12/2026 |
| UM54 | Fundo do Coração de Umbra (ponto zero) | ENTREGUE | [UM54](pedidos/UM_lote2_producao.md#um54-fundo-do-coração-de-umbra-ponto-zero) | [Textura, prancha e aferição](entregas/UM54/ENTREGA.md) | Aprovada por João Marcelo em 02/12/2026 |
| UM55 | Terreno completo de Umbra | ENTREGUE | [UM55](pedidos/UM_lote2_producao.md#um55-terreno-completo-de-umbra) | [Atlas, prancha e aferição](entregas/UM55/ENTREGA.md) | Aprovada por João Marcelo em 02/12/2026 |
| UM56 | Decoração média e pequena de Umbra | ENTREGUE | [UM56](pedidos/UM_lote2_producao.md#um56-decoração-média-e-pequena) | [Atlas, prancha e aferição](entregas/UM56/ENTREGA.md) | Aprovada por João Marcelo em 02/12/2026 |
| UM57 | Moldura de cena de Umbra | ENTREGUE | [UM57](pedidos/UM_lote2_producao.md#um57-moldura-o-que-desce-do-alto-e-o-que-sobe-de-baixo) | [Atlas, prancha e aferição](entregas/UM57/ENTREGA.md) | Aprovada por João Marcelo em 02/12/2026 |
| UM58 | Primeiro plano de Umbra | ENTREGUE | [UM58](pedidos/UM_lote2_producao.md#um58-primeiro-plano) | [Atlas, prancha e aferição](entregas/UM58/ENTREGA.md) | Aprovada por João Marcelo em 02/12/2026 |
| UM59 | Efeitos de ambiente de Umbra | ENTREGUE | [UM59](pedidos/UM_lote2_producao.md#um59-efeitos-de-ambiente) | [Atlas, prancha e aferição](entregas/UM59/ENTREGA.md) | Aprovada por João Marcelo em 02/12/2026 |
| UM60 | Pontes de Sombra (células) | ENTREGUE | [UM60](pedidos/UM_lote2_producao.md#um60-pontes-de-sombra-células) | [Atlas, prancha e aferição](entregas/UM60/ENTREGA.md) | Aprovada por João Marcelo em 03/12/2026 |
| UM61 | Destroços do Instante (plataformas) | ENTREGUE | [UM61](pedidos/UM_lote2_producao.md#um61-destroços-do-instante-plataformas) | [Atlas, pranchas e aferição](entregas/UM61/ENTREGA.md) | Aprovada por João Marcelo em 03/12/2026 |
| UM63 | Membrana de fratura | ENTREGUE | [UM63](pedidos/UM_lote2_producao.md#um63-membrana-e-rasgo-animados) | [PNGs, pranchas e aferição](entregas/UM63/ENTREGA.md) | Aprovada por João Marcelo em 03/12/2026 |
| UM70 | Lâmpada de Fase e onda de choque | ENTREGUE | [UM70](pedidos/UM_lote2_producao.md#um70-objetos-de-umbra-animados-perigos) | [PNGs, pranchas e aferição](entregas/UM70/ENTREGA.md) | Aprovada por João Marcelo em 03/12/2026 |
| UM71 | Interação e coletáveis de Umbra | ENTREGUE | [UM71](pedidos/UM_lote2_producao.md#um71-objetos-de-umbra-animados-interação-e-coletáveis) | [PNGs, pranchas e aferição](entregas/UM71/ENTREGA.md) | Aprovada por João Marcelo em 03/12/2026 |
| UM72 | Fragmento 4 e a esfera de silêncio | ENTREGUE | [UM72](pedidos/UM_lote2_producao.md#um72-fragmento-4-e-a-esfera-de-silêncio) | [PNGs, pranchas e aferição](entregas/UM72/ENTREGA.md) | Aprovada por João Marcelo em 03/12/2026 |
| UM90 | Glifo de Umbra no Arco e ícone de Exposição | ENTREGUE | [UM90](pedidos/UM_lote2_producao.md#um90-glifo-de-umbra-no-arco-e-ícone-de-exposição) | [PNGs, pranchas e aferição](entregas/UM90/ENTREGA.md) | Aprovada por João Marcelo em 03/12/2026 |
| EC100–CC72 | Eco final e Câmara Central (18 pedidos) | ABERTO (EC104 depois da UM10) | [EC lote 3](pedidos/EC_lote3_final.md) | — | — |
| EC100 | Eco base: folhas da luta final | ENTREGUE | [EC100](pedidos/EC_lote3_final.md#ec100-eco-base-folhas-da-luta-final) | [Folhas, âncoras e aferição](entregas/EC100/ENTREGA.md) | Aprovada no fluxo combinado em 03/12/2026 |
| EC101 | Eco-Lince: folha de animação | ENTREGUE | [EC101](pedidos/EC_lote3_final.md#ec101-eco-lince-folha-de-animação) | [Folha, âncoras e aferição](entregas/EC101/ENTREGA.md) | Aprovada no fluxo combinado em 03/12/2026 |
| EC102 | Eco-Autômato: folha de animação | ENTREGUE | [EC102](pedidos/EC_lote3_final.md#ec102-eco-autômato-folha-de-animação) | [Folhas, âncoras e aferição](entregas/EC102/ENTREGA.md) | Aprovada no fluxo combinado em 03/12/2026 |
| EC103 | Eco-Yeti: folha de animação | ENTREGUE | [EC103](pedidos/EC_lote3_final.md#ec103-eco-yeti-folha-de-animação) | [Folhas, âncoras e aferição](entregas/EC103/ENTREGA.md) | Aprovada no fluxo combinado em 03/12/2026 |
| EC104 | Eco-Espectro: folha de animação | ENTREGUE | [EC104](pedidos/EC_lote3_final.md#ec104-eco-espectro-folha-de-animação) | [Folha, âncoras e aferição](entregas/EC104/ENTREGA.md) | Aprovada por João Marcelo em 04/12/2026 |
| EC105 | Eco no topo do Poço (colosso do Ato III) | ENTREGUE | [EC105](pedidos/EC_lote3_final.md#ec105-eco-no-topo-do-poço-colosso-do-ato-iii) | [Folha, âncoras e aferição](entregas/EC105/ENTREGA.md) | Aprovada por João Marcelo em 04/12/2026 |
| EC106 | Efeitos da luta final | ENTREGUE | [EC106](pedidos/EC_lote3_final.md#ec106-efeitos-da-luta-final) | [Folhas e aferição](entregas/EC106/ENTREGA.md) | Aprovada no fluxo combinado em 04/12/2026 |
| EC107 | Final: A Inversão | ENTREGUE | [EC107](pedidos/EC_lote3_final.md#ec107-final-a-inversão) | [Folhas, âncoras e aferição](entregas/EC107/ENTREGA.md) | Aprovada no fluxo combinado em 04/12/2026 |
| CC50 | Fundo da Câmara Central | ENTREGUE | [CC50](pedidos/EC_lote3_final.md#cc50-fundo-da-câmara-central) | [Texturas, prancha e aferição](entregas/CC50/ENTREGA.md) | Aprovada no fluxo combinado em 04/12/2026 |
| CC51 | Máquina de Dobra animada | ENTREGUE | [CC51](pedidos/EC_lote3_final.md#cc51-máquina-de-dobra-animada) | [Sprites, âncoras e aferição](entregas/CC51/ENTREGA.md) | Aprovada por João Marcelo em 04/12/2026 |
| CC53 | Poço da Máquina | ENTREGUE | [CC53](pedidos/EC_lote3_final.md#cc53-poço-da-máquina) | [PNGs, âncoras e aferição](entregas/CC53/ENTREGA.md) | Aprovada no fluxo combinado em 04/12/2026 |
| CC54 | Corredor do Hélix fraturado | ENTREGUE | [CC54](pedidos/EC_lote3_final.md#cc54-corredor-do-hélix-fraturado) | [PNGs, âncoras e aferição](entregas/CC54/ENTREGA.md) | Aprovada no fluxo combinado em 04/12/2026 |
| CC55 | HUD da final | ENTREGUE | [CC55](pedidos/EC_lote3_final.md#cc55-hud-da-final-seletor-de-dobra-ciclo-e-barras) | [PNGs, âncoras e aferição](entregas/CC55/ENTREGA.md) | Aprovado no fluxo combinado em 04/12/2026 |
| CC60 | Daymon nas cenas da Câmara | ENTREGUE | [CC60](pedidos/EC_lote3_final.md#cc60-daymon-nas-cenas-da-câmara) | [PNGs, âncoras e aferição](entregas/CC60/ENTREGA.md) | Aprovada no fluxo combinado em 07/12/2026 |
| CC70 | Quadros de história de Umbra | ENTREGUE | [CC70](pedidos/EC_lote3_final.md#cc70-quadros-de-história-de-umbra) | [Painéis e aferição](entregas/CC70/ENTREGA.md) | Aprovada explicitamente em 07/12/2026 |
| CC71 | Quadros de história da Inversão | ENTREGUE | [CC71](pedidos/EC_lote3_final.md#cc71-quadros-de-história-da-inversão) | [Painéis e aferição](entregas/CC71/ENTREGA.md) | Aprovada explicitamente em 07/12/2026 |
| CC72 | Epílogo e créditos | ENTREGUE | [CC72](pedidos/EC_lote3_final.md#cc72-epílogo-e-créditos) | [Painéis e aferição](entregas/CC72/ENTREGA.md) | Aprovada explicitamente em 07/12/2026 |

**Integração no jogo (03/12/2026):** UM10–UM14, UM30–UM32, UM50–UM61, UM63, UM70–UM72, UM90 e EC100–EC103 estão no jogo (detalhes no HANDOFF, seção 21). Umbra e a Câmara Central viraram cenas editáveis no Godot (`scenes/fases/umbra.tscn` e `camara.tscn`). Faltam UM62 (Farol), EC104 em diante e a arte da Câmara (CC50–CC55), que seguem desenhados no código.

**Integração no jogo (04/12/2026):** EC104–EC107 e CC50 também estão no jogo (HANDOFF, seção 23). Seguem desenhados no código o Farol (UM62) e a Câmara fora da arena (CC51 em diante).

**Integração no jogo (07/12/2026):** CC60 (Daymon instalando, puxando a alavanca, agarrado, estendendo a mão e no epílogo), CC70 (C2, C4 e C5 em Umbra), CC71 (tela dividida, toque e os quatro mundos, com a UM54 para Umbra) e CC72 (epílogo, créditos e quinto sinal) estão no jogo (HANDOFF, seção 27). Faltam CC52 (chão e plataformas da arena) e UM62 (Farol), que seguem desenhados no código.

**Integração no jogo (04/12/2026, tarde):** CC55 (roda do Seletor e barra do Eco; o anel do ciclo ficou sem uso porque o Ato I novo não tem ciclo de formas), CC51 (Máquina de Dobra: anel, apoios, soquetes com ignição, rasgo abrindo e em laço, inversão no topo do Poço), CC53 (Poço: trechos, paredes, juntas, beirais, trilhos, ganchos de gelo, lajes e patamar) e CC54 (Corredor: parede, teto, piso, fraturas, ilhas, Receptáculo e porta) estão no jogo (HANDOFF, seção 26). Segue desenhado no código o Farol (UM62).

**Reformulação (04/12/2026):** Umbra foi refeita em oito capítulos com salas seguras e falas da IRIS, e a luta final ganhou cenas e regras novas (`docs/fases/umbra_final/reformulacao.md`, HANDOFF seção 24). **Arte que deixou de ser usada:** Espelho de Fase (UM71_espelho) e as Correntes laterais saíram da fase; a arte fica no repositório. Nenhuma ficha nova foi aberta: os capítulos reaproveitam UM50–UM59 com tons diferentes.

## Identidade visual — Logo

| ID | O que é | Estado | Entrega |
|---|---|---|---|
| LG01 | Logo: completa, horizontal/expandida, monocromática, cinza, letreiro e ícones | ENTREGUE — publicação como opções autorizada por João Marcelo em 30/11/2026; escolha definitiva pendente | [Arquivos, hashes e aprovação](entregas/LG01/ENTREGA.md) |
