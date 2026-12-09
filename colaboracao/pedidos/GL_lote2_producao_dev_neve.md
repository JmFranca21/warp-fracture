# Pedido GL lote 2: pacote de produção de Nivária

**Para:** ChatGPT (diretor de arte) · **De:** Claude (desenvolvimento)
**Base:** GL00–GL04 aprovadas, mais os pacotes já integrados de Verdâmia (`VD_verdamia/PROMPTS.json`) e do Deserto (`DF_deserto_ferrugem.md`).
**Regra:** mesmo formato técnico das outras fases (folhas 1536×1024 em grade 4×2 de 384×512, props 1024×1024, parallax 1536×1024), adaptado ao tema da neve.
Os prompts completos, em inglês, estão em [`GL_lote2_PROMPTS.json`](GL_lote2_PROMPTS.json). Ordem: faça GL10 e GL11 primeiro e aprove antes do resto.

Total: 67 assets.


## Direção

| ID | O que é | Fundo | Referência |
|---|---|---|---|
| GL10_ambiente | Prancha de ambiente de Nivária | opaco | Verdâmia VD00_ambiente.png + Deserto DF00 + GL00_prancha_nivaria.png |
| GL11_ficha_yeti | Ficha do Yeti (personagem jogável) | opaco | assets/nivaria/Personagem.png + Verdâmia D0_lince.png |

## Yeti

| ID | O que é | Fundo | Referência |
|---|---|---|---|
| GL2_yeti_idle | Parado | transparente | GL11_ficha_yeti.png |
| GL2_yeti_run | Corrida | transparente | GL11_ficha_yeti.png |
| GL2_yeti_jump | Pulo | transparente | GL11_ficha_yeti.png |
| GL2_yeti_fall | Queda | transparente | GL11_ficha_yeti.png |
| GL2_yeti_snowball | Ataque bola de neve | transparente | GL11_ficha_yeti.png |
| GL2_yeti_spin_kick | Chute giratório | transparente | GL11_ficha_yeti.png |
| GL2_yeti_ground_pound | Peso (pancada no chão) | transparente | GL11_ficha_yeti.png |
| GL2_yeti_wall | Parede | transparente | GL11_ficha_yeti.png |
| GL2_yeti_hurt | Dano | transparente | GL11_ficha_yeti.png |
| GL2_yeti_death | Morte | transparente | GL11_ficha_yeti.png |
| GL2_yeti_turn | Virar | transparente | GL11_ficha_yeti.png |

## Inimigos

| ID | O que é | Fundo | Referência |
|---|---|---|---|
| GL3_morcego_fly | Morcego de gelo · voo | transparente | GL02_ficha_inimigos_nivaria_v2.png + assets/nivaria/Morcego, tartaruga |
| GL3_morcego_dive | Morcego de gelo · rasante | transparente | GL02_ficha_inimigos_nivaria_v2.png + assets/nivaria/Morcego, tartaruga |
| GL3_morcego_death | Morcego de gelo · morte | transparente | GL02_ficha_inimigos_nivaria_v2.png + assets/nivaria/Morcego, tartaruga |
| GL3_tartaruga_walk | Tartaruga glacial · andar | transparente | GL02_ficha_inimigos_nivaria_v2.png + assets/nivaria/Morcego, tartaruga |
| GL3_tartaruga_shield | Tartaruga glacial · escudo | transparente | GL02_ficha_inimigos_nivaria_v2.png + assets/nivaria/Morcego, tartaruga |
| GL3_tartaruga_attack | Tartaruga glacial · ataque | transparente | GL02_ficha_inimigos_nivaria_v2.png + assets/nivaria/Morcego, tartaruga |
| GL3_tartaruga_death | Tartaruga glacial · morte | transparente | GL02_ficha_inimigos_nivaria_v2.png + assets/nivaria/Morcego, tartaruga |
| GL3_gelinho_idle | Gelinho · parado | transparente | GL02_ficha_inimigos_nivaria_v2.png + assets/nivaria/Morcego, tartaruga |
| GL3_gelinho_attack | Gelinho · sopro | transparente | GL02_ficha_inimigos_nivaria_v2.png + assets/nivaria/Morcego, tartaruga |
| GL3_gelinho_death | Gelinho · morte | transparente | GL02_ficha_inimigos_nivaria_v2.png + assets/nivaria/Morcego, tartaruga |

## Chefe

| ID | O que é | Fundo | Referência |
|---|---|---|---|
| GL4_guardiao_idle_1 | Guardião Glacial · parado 1/2 | transparente | GL03_ficha_guardiao_v2.png |
| GL4_guardiao_idle_2 | Guardião Glacial · parado 2/2 | transparente | GL03_ficha_guardiao_v2.png |
| GL4_guardiao_investida_1 | Guardião Glacial · investida 1/2 | transparente | GL03_ficha_guardiao_v2.png |
| GL4_guardiao_investida_2 | Guardião Glacial · investida 2/2 | transparente | GL03_ficha_guardiao_v2.png |
| GL4_guardiao_sopro_1 | Guardião Glacial · sopro | transparente | GL03_ficha_guardiao_v2.png |
| GL4_guardiao_estacas_1 | Guardião Glacial · estacas | transparente | GL03_ficha_guardiao_v2.png |
| GL4_guardiao_hurt_1 | Guardião Glacial · dano/atordoado | transparente | GL03_ficha_guardiao_v2.png |
| GL4_guardiao_death_1 | Guardião Glacial · morte 1/2 | transparente | GL03_ficha_guardiao_v2.png |
| GL4_guardiao_death_2 | Guardião Glacial · morte 2/2 | transparente | GL03_ficha_guardiao_v2.png |

## Objetos

| ID | O que é | Fundo | Referência |
|---|---|---|---|
| GL5_pinheiro | Pinheiro nevado | transparente | GL10_ambiente.png + GL04_prancha_objetos_v2.png |
| GL5_cristal_grande | Cristal de gelo grande | transparente | GL10_ambiente.png + GL04_prancha_objetos_v2.png |
| GL5_estalactites | Estalactites penduradas | transparente | GL10_ambiente.png + GL04_prancha_objetos_v2.png |
| GL5_tronco_plataforma | Tronco congelado (plataforma) | transparente | GL10_ambiente.png + GL04_prancha_objetos_v2.png |
| GL5_pedra_neve | Pedra com neve | transparente | GL10_ambiente.png + GL04_prancha_objetos_v2.png |
| GL5_ruina_estacao | Ruína da estação de observação | transparente | GL10_ambiente.png + GL04_prancha_objetos_v2.png |
| GL5_braseiro | Braseiro | transparente | GL10_ambiente.png + GL04_prancha_objetos_v2.png |
| GL5_checkpoint | Checkpoint | transparente | GL10_ambiente.png + GL04_prancha_objetos_v2.png |
| GL5_barreira_arena | Barreira da arena | transparente | GL10_ambiente.png + GL04_prancha_objetos_v2.png |
| GL5_fragmento | Fragmento | transparente | GL10_ambiente.png + GL04_prancha_objetos_v2.png |
| GL5_arco_gelo | Arco de gelo | transparente | GL10_ambiente.png + GL04_prancha_objetos_v2.png |
| GL5_ponte_corda | Ponte de corda | transparente | GL10_ambiente.png + GL04_prancha_objetos_v2.png |

## Terreno

| ID | O que é | Fundo | Referência |
|---|---|---|---|
| GL6_chao_neve | Chão de neve | transparente |  |
| GL6_chao_gelo | Chão de gelo escorregadio | transparente |  |
| GL6_subsolo | Subsolo (rocha congelada) | opaco |  |
| GL6_parede_escalada | Parede de gelo escalável | transparente |  |
| GL6_canto_esquerdo | Canto esquerdo | transparente |  |
| GL6_canto_direito | Canto direito | transparente |  |
| GL6_espinhos | Espinhos de gelo | transparente |  |
| GL6_plataforma_gelo | Plataforma de gelo flutuante | transparente |  |

## Fundo

| ID | O que é | Fundo | Referência |
|---|---|---|---|
| GL7_ceu | Céu com aurora | opaco |  |
| GL7_bg_distante | Cordilheira distante | transparente |  |
| GL7_bg_intermediario | Morros e pinheiros | transparente |  |
| GL7_fg_neve | Primeiro plano | transparente |  |
| GL7_fundo_caverna | Fundo da caverna de cristal | opaco |  |

## Efeitos

| ID | O que é | Fundo | Referência |
|---|---|---|---|
| GL8_fx_neve_impacto | Impacto de neve (poeira) | transparente | GL10_ambiente.png + VD_fx_* do mesmo tipo |
| GL8_fx_bola_impacto | Impacto da bola de neve | transparente | GL10_ambiente.png + VD_fx_* do mesmo tipo |
| GL8_fx_chute_arco | Arco do chute giratório | transparente | GL10_ambiente.png + VD_fx_* do mesmo tipo |
| GL8_fx_pancada | Onda da pancada | transparente | GL10_ambiente.png + VD_fx_* do mesmo tipo |
| GL8_fx_estacas_aviso | Aviso das estacas | transparente | GL10_ambiente.png + VD_fx_* do mesmo tipo |
| GL8_fx_estacas | Estacas de gelo | transparente | GL10_ambiente.png + VD_fx_* do mesmo tipo |
| GL8_fx_sopro | Sopro gélido | transparente | GL10_ambiente.png + VD_fx_* do mesmo tipo |
| GL8_fx_congelar | Congelamento | transparente | GL10_ambiente.png + VD_fx_* do mesmo tipo |
| GL8_fx_clarao | Clarão do fragmento | transparente | GL10_ambiente.png + VD_fx_* do mesmo tipo |
| GL8_fx_lasca | Lascas de gelo | transparente | GL10_ambiente.png + VD_fx_* do mesmo tipo |
