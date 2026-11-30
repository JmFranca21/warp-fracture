# LG01 — Opções finalizadas de logo

Data: 30/11/2026. Estado: ENTREGUE — publicação como opções autorizada por João Marcelo.

## Aprovação e escopo
João Marcelo autorizou explicitamente: **“pode commitar todas como opcoes”**, seguido de **“finalize entao os assets da logo, com algumas versoes e variações como (com cor, sem cor, reduzida, completa, e expandida) etc”**.
Esta confirmação autoriza a publicação do conjunto como alternativas. Não registra a escolha de uma única logo oficial definitiva nem integração no jogo.

## Arquivos
Todos os PNGs de marca são RGBA com transparência; apenas a prancha de prévia tem fundo opaco.

| Arquivo | Dimensões |
|---|---|
| `LG01_logo_principal.png` | 2048 × 1024 |
| `LG01_logo_horizontal.png` | 2400 × 800 |
| `LG01_logo_expandida.png` | 3200 × 1000 |
| `LG01_emblema.png` | 1024 × 1024 |
| `LG01_logo_mono_preta.png` | 2048 × 1024 |
| `LG01_logo_mono.png` | 2048 × 1024 |
| `LG01_logo_cinza.png` | 2048 × 1024 |
| `LG01_horizontal_cinza.png` | 2400 × 800 |
| `LG01_logo_reduzida.png` | 300 × 250 |
| `LG01_emblema_256.png` | 256 × 256 |
| `LG01_emblema_128.png` | 128 × 128 |
| `LG01_emblema_64.png` | 64 × 64 |
| `LG01_emblema_32.png` | 32 × 32 |
| `LG01_letreiro.png` | 1600 × 560 |
| `LG01_letreiro_300.png` | 300 × 110 |
| `LG01_previa.png` | 1920 × 1080 |

`LG01_icone_windows.ico`: ícone multirresolução 16/32/48/64/128/256 px.
`GALERIA.html`: comparação dos assets sobre fundos claro e escuro.
`dimensoes.json`: tamanhos esperados. `VALIDACAO.txt`: saída do verificador do repositório.
`PROMPTS.md`: geração e exportação. `SHA256SUMS.txt`: hashes dos arquivos auxiliares e de arte.

## Uso
- Completa/colorida: menu e peças de divulgação; manter proporção e margem transparente.
- Horizontal/expandida: cabeçalhos e banners. Expandida é ampliação de exportação; não adiciona detalhes nativos.
- Monocromática branca: fundos escuros; preta: fundos claros. É uma adaptação simplificada, com a fenda em espaço negativo.
- Cinza: aplicações sem cor que ainda precisam preservar tons/facetas.
- Letreiro: composição sem o portal. Versão 300 px para interfaces pequenas.
- Emblema: ícone; quatro soquetes e fenda conservados. Em 32 px, detalhes do diafragma se fundem naturalmente; usar 64 px ou mais quando precisarem aparecer.
- O fundo de laboratório na prévia é ilustrativo e não constitui entrega de cenário para a fase.

## Paleta
Referência nominal: azul-marinho #0A1220, #141B26, #1E2A3A; aço #3A4A5E e #5B6B80; luz #E8F4FF; ciano #2EC7E6; roxo #7A5CFF; lavanda #CDB8FF; lima #A6E05A; âmbar #F2B24C. Os PNGs coloridos preservam os tons das imagens geradas e suas suavizações, não são indexados estritamente a esses hexadecimais. Sem acentos vermelhos.
Monocromáticas finais: RGB único #F4FAFF ou #000000, com alfa suavizado. Cinza: canais RGB iguais.

## Verificação
15 PNGs transparentes passaram no `tools/fluxo/check_art.py` com dimensões específicas, margem de 1 px e ocupação 0.80–0.98. Prévia 1920x1080 conferida separadamente. Inspeção em fundo claro/escuro; letreiro 300 px legível; emblemas 32/64 px incluídos em escala real na prévia. Nenhum componente de alfa >16 com menos de 8 pixels encontrado nas exportações. Matriz monocromática limpa usada no lugar das tentativas brancas com falhas. Não houve alteração de código ou integração de menu.

## SHA-256 por arquivo

| Arquivo | SHA-256 |
|---|---|
| `GALERIA.html` | `f6901cabcc58a773aabe21bfd9131c9f391a3139ff9840e98d5feed12b2a06ca` |
| `LG01_emblema.png` | `c1c629b2fd2b3c443a5669015000e06856e8f3443a9d29a422104460834460ac` |
| `LG01_emblema_128.png` | `e5c443fd390dfea8be9660ac60679061bc8189868d1d21f21de4e8874b6a3d9f` |
| `LG01_emblema_256.png` | `76d6e318408c52355fbb4006605615775424158dba750e01528404643435e2da` |
| `LG01_emblema_32.png` | `a510798bd5ae71484e84e958e1863029fca475f24c8d64dd0730b528913cb437` |
| `LG01_emblema_64.png` | `86af2b9e0a6e7fa918953f83626fcfd7e1d585375b141deca064a0bcd5fbeb27` |
| `LG01_horizontal_cinza.png` | `1681083d7f01c175434f5c3bd76b19c667fa269390a166cdc59452959cd16b5d` |
| `LG01_icone_windows.ico` | `94191c010839d78406b0cbc4c820024ec08c7d67082f716f15088ddaa6f89b20` |
| `LG01_letreiro.png` | `eeaf4c36f97972d330e1dc8c12512a088fbf63287b8366f0148b654345267b5f` |
| `LG01_letreiro_300.png` | `975ceebf04eee347d2c32c94a8f16c5f54e8ed1fb31dcb2b66851083d3515094` |
| `LG01_logo_cinza.png` | `4118ecfd1dde77e572f57fc94b022f41cee3561fb61439c780dc2da28467685f` |
| `LG01_logo_expandida.png` | `e7a372155f56879833e3e668fafb819005806ab263ff202d981513985c9a523c` |
| `LG01_logo_horizontal.png` | `6d221c039126bd52414e710dafa6142a8d03d51ec2d6d99031e6346df89423f0` |
| `LG01_logo_mono.png` | `6ab56429f127022e8e61eab9f3cc3fa6aea8a680d7d8ecf83205403e9215f910` |
| `LG01_logo_mono_preta.png` | `20c1c37cf04e8abd8b658f4e5e4f6d8d79478f4d35934eb921c18b49e5dbb824` |
| `LG01_logo_principal.png` | `332583b900bb863d24c0187428285f7c8c5698f96c3afe0455a40e8b586d450b` |
| `LG01_logo_reduzida.png` | `66f446d0e26602ff17ee80582e76a6befc8c3a0fb54364585168b50ba880c4ef` |
| `LG01_previa.png` | `81a92a2c816427306dae55e719b36cb0a7a52af4f6be12a6724a3f45edc697c9` |
| `PROMPTS.md` | `ea3bdfec60321127ef9a2c73aaf786806774bd2a4c1a823f8b40bc9927901796` |
| `VALIDACAO.txt` | `329778225d6c96fed4ae7869648b4226ea2996721a844395cd979d08be7bf335` |
| `dimensoes.json` | `6a906295b3fd6af4458e53aaded8ec94afa0ce07db411e4aa92f0f6f0f3915ee` |
