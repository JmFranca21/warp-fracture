"""Gera os pedidos de arte da Fase 4 (Umbra) e da final (Câmara Central e Eco).

Roteiro: docs/fases/umbra_final/roteiro_fase4_e_final.md (os números de jogo vêm de lá).
Saída (sobrescreve):
  colaboracao/pedidos/UM_lote1_fichas.md     fichas e pranchas UM00–UM05
  colaboracao/pedidos/UM_lote2_producao.md   produção de Umbra (Espectro, inimigos, cenário, objetos)
  colaboracao/pedidos/EC_lote3_final.md      Eco final (EC100–EC107) e Câmara Central (CC50–CC72)

Cada bloco é um prompt completo para o diretor de arte, no formato dos pedidos GL.
Para mudar um pedido, mude a lista aqui e rode de novo; não edite os .md à mão.
uso: python3 tools/gen_pedidos_umbra_final.py
"""
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
PED = ROOT / "colaboracao" / "pedidos"
DATA = "01/12/2026"
APROVADAS = {f"UM0{i}": "01/12/2026" for i in range(6)}     # fichas já aprovadas: saem do documento como uma linha     # fichas já aprovadas: saem do documento como uma linha
ROTEIRO = "../../docs/fases/umbra_final/roteiro_fase4_e_final.md"

# ---------------------------------------------------------------- textos comuns
DIRETRIZES = ("Siga a DA-01 (`colaboracao/entregas/00_padrao_visual/PADRAO_VISUAL_OFICIAL.md`), a régua **DA-02** "
              "(`DA-02_CONSISTENCIA.md`), a receita de cena **DA-03** (`DA-03_RECEITA_DE_CENA.md`) e a assinatura de estilo "
              "**DA-04** (`DA-04_ASSINATURA_DE_ESTILO.md`), todas na mesma pasta. Elas prevalecem sobre este pedido.")

INTRO_FICHA = ("Você é o diretor de arte do Warp Fracture. " + DIRETRIZES + " A peça precisa parecer desenhada pelo **mesmo artista** "
               "da ficha do Daymon, da Folha de Inimigos do Laboratório Hélix e das peças de Verdâmia. O Deserto de Ferrugem ainda "
               "está fora do padrão: **não use as peças DF como referência de estilo** (só de forma, quando o pedido mandar).")

INTRO_PROD = ("Você é o diretor de arte do Warp Fracture. " + DIRETRIZES + " Esta é uma peça de **produção**: vai direto para o "
              "jogo, então o desenho, as cores e o acabamento são os da ficha aprovada indicada abaixo, com bordas suaves e "
              "pintadas como a ficha oficial do Daymon (nada de polígono serrilhado nem pixel art). Use as **âncoras, cotas e "
              "hex medidos no ENTREGA.md da ficha aprovada**; se este pedido e a ficha divergirem num número, vale a ficha e "
              "você avisa no ENTREGA.md.")

UNIV_UMBRA = ("**Umbra (Fase 4, último universo):** o avesso do tecido da realidade, o espaço entre os universos por onde as fraturas "
              "passam. Não há sol: só um vazio violeta-escuro com ilhas de rocha negra flutuando e **pedaços de outros mundos** "
              "que caíram pelas fraturas (um cogumelo de Verdâmia, uma esteira do Deserto, uma estação de Nivária, um corredor do "
              "Hélix). **A luz ali é estrangeira e queima**: lâmpadas e faróis são o perigo, a sombra é o abrigo. A poeira do "
              "ambiente **sobe** em vez de cair. Zonas: **Margem do Vazio**, **Jardim de Faróis**, **O Instante** (a explosão do "
              "Hélix congelada no ar: destroços suspensos em volta do ponto zero) e **Coração de Umbra** (o ponto zero, onde está "
              "o 4º fragmento). Tom: estranhamento e medo controlado; no Instante, culpa. Roteiro: `docs/fases/umbra_final/"
              "roteiro_fase4_e_final.md` (branch `dev/fase-final`).")

UNIV_FINAL = ("**Final: Câmara Central do Hélix.** Daymon volta ao laboratório com os quatro fragmentos. O Hélix está tomado pelas "
              "fraturas: rachaduras roxas atravessam o teto e **ilhas negras de Umbra flutuam dentro dos corredores**. A Câmara é uma "
              "sala circular em volta da **Máquina de Dobra** (um anel vertical de ~700 px de jogo com quatro soquetes: Verdâmia "
              "lima, Ferrumgrado âmbar, Nivária rosa, Umbra violeta). Ali o jogador enfrenta o **Eco**, a cópia de Daymon que ficou "
              "presa em Umbra, trocando livremente entre as cinco formas (humano, Lince-Vagalume, Autômato, Yeti e Espectro). No "
              "Ato II a arena **se dobra** em cada universo; no Ato III o jogador sobe pelo **Poço da Máquina**. Tom: clímax, depois "
              "alívio e esperança. Roteiro: `docs/fases/umbra_final/roteiro_fase4_e_final.md` (branch `dev/fase-final`).")

REGUA = """Régua DA-02 (resumo):
- **Escala (R1):** D = 400 px = altura do Daymon; no jogo o Daymon tem ~91 px (fator 0,2275), sempre em escala uniforme. Inimigos terrestres 0,55–1,00 D; voadores com A ≥ 0,55 D ou L ≥ 0,70 D; chefes 2,5–3,5 D; interativos 0,5–1,5 D.
- **Contorno (R3, R9):** em personagens e inimigos, traço escuro em no máximo 50% do perímetro externo, cedendo à luz de recorte; objetos inertes podem fechar a borda com traço fino. Só as amostras frias `#101923`, `#1D2A3C`, `#253045`, `#302389`, `#372E4C`, nunca preto. Espessura mediana ≤ 4 px e P90 ≤ 6 px na escala D = 400.
- **Tons e saturação (R4, R5):** 2–3 tons por material dominante, 1 em detalhes; até 12 cores efetivas por figura; volume por planos chapados, sem textura espalhada nem degradê; S médio 0,20–0,55; S > 0,80 em até 10% da área sólida, só em energia e perigo.
- **Cena (R6):** fundo jogável com luma média ≤ 0,20; figura com ≥ 0,10 de diferença de luma em ⅔ do contorno. **Em Umbra a luz é o perigo:** os halos dourados das luzes só aparecem nas próprias fontes e nos feixes, nunca espalhados pelo cenário.
- **Foco dos inimigos (R7):** região focal de 4–10% da silhueta, ≥ 0,20 de luma acima do entorno, em **vermelho de perigo #E0303A**, indicando para onde o inimigo ataca.
- **Construção (R10) e montagem (R11):** planos grandes, detalhe só onde há função, luz de recorte numa direção só; a peça é aprovada como entra no jogo."""

PAL_UMBRA = ("**Paleta aprovada na UM00** (01/12/2026; valores exatos em `colaboracao/entregas/UM00/ENTREGA.md`): vazio e névoa "
             "#07060F / #120E24 / #2A1B4D; rocha-vazio #1A1730 / #2C2650 / #4A3F7A; Ponte de Sombra #1C1538 (corpo) com trama #3B2B70; "
             "membrana #8B5CF6 em transparência; aço congelado do Hélix #3A4A5E / #5B6B80 com recorte parado #9FD8FF; Verdâmia à deriva "
             "#18353B / #2B565B / #508487; Nivária à deriva #202B45 / #394C67 / #637894. **Cores de função** (cada uma com um só "
             "significado): **borda de apoio #B98CFF**, uma linha fina em **toda** superfície onde se pousa, **inclusive no teto** (o "
             "Espectro anda invertido); **luz que causa dano #FFE9A8 com halo #FFD27A**, só nas fontes e nos feixes, nunca espalhada pelo "
             "cenário (o dourado é perigo e nada mais); perigo dos inimigos **#E0303A**; destino Umbra e fraturas **#9D6BFF**; marca do "
             "Traje Âncora **#39E6FF** (só Daymon e Espectro); rachadura do Eco na luta final **#C04BFF**.")

REF_UM00 = ("`colaboracao/entregas/UM00/UM00_prancha_umbra.png` e `UM00_comparacao.png` (**a referência de ambiente aprovada**: paleta, "
            "materiais, borda de apoio, as quatro faixas de cena e a escala de jogo; leia também o `ENTREGA.md`, com as medições)")

PAL_FINAL = ("Paleta da final: o Hélix da Prancha de Elementos (azul-aço #0A1220, #141B26, #1E2A3A, #3A4A5E; luz #E8F4FF; ciano #2EC7E6) "
             "com as fraturas roxas mais fortes (#6B2FA8 → #B26CEB) e as ilhas de Umbra (#1A1730 / #2C2650, borda #B98CFF). "
             "Cores dos soquetes e das dobras: **Verdâmia lima #A6E05A**, **Ferrumgrado âmbar #F2B24C**, **Nivária rosa #FF8FD0**, "
             "**Umbra violeta #9D6BFF**. **O Eco no final** (UM03 aprovada) é roxo-grafite (#1E1430, #2E1F4A, #4A3270) com recorte "
             "frio #715C92, olhos e centro #F2E9FF e a rachadura **magenta #C04BFF** (decisão D13); o Daymon e as formas dele mantêm o "
             "**ciano #39E6FF**. Os dois nunca dividem a mesma cor de acento. Na Câmara (UM05 aprovada): aço #141B26, luz do Hélix "
             "#E8F4FF, fratura #B26CEB, borda de apoio de Umbra #B98CFF.")

REF_BASE = ("`arte_original/00_Referencias_oficiais/Ficha de Personagem Daymon Sagan.png` (escala, traço e sombreamento: **a referência "
            "principal**); `arte_original/00_Referencias_oficiais/Prancha de Elementos do Laboratório Hélix.png` e "
            "`colaboracao/entregas/VD_verdamia/E1_pedra_musgo.png` (acabamento de objetos aprovados)")
REF_INIM = "`arte_original/00_Referencias_oficiais/Folha de Inimigos do Laboratório Hélix.png` e `colaboracao/entregas/VD_verdamia/E0_inimigos.png`"
REF_ECO = "`colaboracao/entregas/A0_ficha_eco/A0_ficha_eco.png` (o Eco aprovado) e as folhas `colaboracao/entregas/A1_eco_appear` a `A5_eco_vanish`"
REF_FORMAS = ("as formas jogáveis aprovadas: Lince-Vagalume `colaboracao/entregas/VD_verdamia/D0_lince.png` e `D_lince_*.png`; "
              "Autômato `colaboracao/entregas/DF02/DF02_ficha_automato_v2.png` (só a forma; o acabamento segue a DA-04); "
              "Yeti `assets/nivaria/yeti/yeti_sheet.png` (do Caio, branch `dev/neve-fase`); Espectro `colaboracao/entregas/UM01/`")

ENTREGA_FICHA = ("- **Entrega:** apresente ao João Marcelo (ficha + comparação) e **só suba depois da aprovação explícita dele**. Coloque os "
                 "PNGs em `colaboracao/entregas/{ID}/` com um `ENTREGA.md`: lista de vistas ou peças, âncoras medidas em pixels, cores "
                 "por material e função, a referência usada na comparação e **a tabela da DA-02** com meta e resultado ({MED}). Inclua "
                 "a confirmação da aprovação, o SHA-256 de cada PNG e o que não conseguiu cumprir, com justificativa. Mude a linha {ID} "
                 "do `colaboracao/STATUS.md` para `ENTREGUE`. Commit com prefixo `[arte]`.")
ENTREGA_PROD = ("- **Entrega:** apresente ao João Marcelo e **só suba depois da aprovação explícita dele**. Coloque os PNGs em "
                "`colaboracao/entregas/{ID}/` com um `ENTREGA.md` (lista de quadros, âncoras medidas em pixels, cores por material, a "
                "tabela da DA-02 com meta e resultado, confirmação da aprovação, SHA-256 de cada PNG e o que não conseguiu cumprir). "
                "Atualize a linha {ID} do `colaboracao/STATUS.md` para `ENTREGUE` e faça o commit com prefixo `[arte]`.")
CONFERIR_PROD = ("cada quadro com a mesma escala e o mesmo ponto de apoio; nada cortado na borda da célula; a sequência lida em loop "
                 "(quando for loop) sem salto; a mesma peça reduzida a ~91 px de Daymon continua legível sobre a faixa de cena de "
                 "pior contraste da {PRANCHA}")
CONFERIR_CENA = ("monte a prancha de cena `{ID}_cena.png` (1920 × 1080) com a peça montada no jogo ao lado de uma cena aprovada do "
                 "Laboratório e de Verdâmia, com a silhueta do Espectro (ou do Daymon) a ~91 px; a luma média do fundo jogável ≤ 0,20; "
                 "a figura se lê em ⅔ do contorno; parece o mesmo jogo")

MED_FIG = ("A/D, L/D, L/A; hex do contorno; % do perímetro com contorno; espessura mediana e P90; tons por material e cores efetivas; "
           "S médio, S dos acentos e área com S > 0,80; contraste local sobre o fundo da zona; resultado em jogo")
MED_INI = MED_FIG.replace("; resultado em jogo", "; área, luma e tamanho do foco; resultado em jogo") + ", para cada inimigo"
MED_CEN = ("luma média de cada camada de fundo; contraste local de uma figura de teste (silhueta do Espectro) sobre cada camada; tons por "
           "material; S médio e área com S > 0,80; hex do contorno dos objetos")


def bloco(id_, titulo, univ, pal, linhas, prod):
    corpo = "\n".join(linhas)
    intro = INTRO_PROD if prod else INTRO_FICHA
    return f"""## {id_}: {titulo}

````markdown
**[{id_}] {titulo}**

{intro}

{univ}

{REGUA}

{pal}

{corpo}
````

---
"""


def prod(id_, titulo, univ, pal, ficha, campos, prancha="UM00", cena=False):
    """Pedido de produção: campos = dict com arquivos, finalidade, escala, orientacao, ancora, quadros, grade, extra."""
    ls = [
        f"- **ID:** {id_}",
        f"- **Arquivo(s):** {campos['arquivos']}",
        f"- **Finalidade no jogo:** {campos['finalidade']}",
        f"- **Ficha aprovada de referência:** {ficha}",
        f"- **Escala:** {campos['escala']}",
        f"- **Orientação:** {campos.get('orientacao', 'de perfil, olhando para a **direita** (o jogo espelha)')}",
        f"- **Âncora e pivô:** {campos['ancora']}",
        f"- **Estados e quadros:** {campos['quadros']}",
        f"- **Dimensões e grade:** {campos['grade']}",
        f"- **Fundo:** {campos.get('fundo', 'transparente (PNG RGBA), sem sombra projetada e sem texto')}.",
    ]
    if campos.get("extra"):
        ls.append(f"- **Desenho:** {campos['extra']}")
    conf = CONFERIR_CENA.replace("{ID}", id_) if cena else CONFERIR_PROD.replace("{PRANCHA}", prancha)
    if campos.get("conferir"):
        conf = campos["conferir"] + "; " + conf
    ls.append(f"- **Antes de apresentar, confira:** {conf}.")
    ls.append(ENTREGA_PROD.replace("{ID}", id_))
    return bloco(id_, titulo, univ, pal, ls, True)


def ficha(id_, titulo, univ, pal, linhas, med):
    return bloco(id_, titulo, univ, pal, linhas + [ENTREGA_FICHA.replace("{ID}", id_).replace("{MED}", med)], False)


# ================================================================= LOTE 1: fichas
L1 = []
L1.append(ficha("UM00", "Prancha de referência do universo: Umbra", UNIV_UMBRA, PAL_UMBRA, [
    "- **ID:** UM00",
    "- **Arquivo(s):** `UM00_prancha_umbra.png` e `UM00_comparacao.png`",
    "- **Finalidade no jogo:** define a paleta, os materiais e a estrutura de valores de Umbra. Todas as peças da fase (Espectro, inimigos, "
    "cenário e objetos) e o fundo das cenas do Eco seguem esta prancha. Não entra no jogo.",
    "- **Referências obrigatórias do repositório:** " + REF_BASE + "; `colaboracao/entregas/VD_verdamia/E1_cogumelo_gigante.png`, "
    "`E1_arco_templo.png` e `E1_tronco_plataforma.png` (como um universo aprovado foi resolvido em formas simples); "
    "`colaboracao/entregas/GL00/` (a noite de Nivária, o universo anterior); o esboço `docs/fases/umbra_final/esboco_umbra.png`.",
    "- **Escala:** amostras na escala D = 400 px, com a silhueta do Daymon (400 px) ao lado de uma ilha e de um teto.",
    "- **Orientação:** cenas vistas de lado, como o jogo.",
    "- **Paleta:** a proposta acima, refinada. Entregue os hex finais por material e função.",
    "- **Dimensões e formato:** PNG de 1536 × 1024 px, prancha com texto permitido (títulos, hex e nomes).",
    "- **Fundo:** o próprio vazio de Umbra nas faixas de cena; azul-violeta escuro chapado nas áreas de amostra.",
    "- **Âncora e apoio:** a linha do topo das ilhas de amostra alinhada com os pés da silhueta do Daymon.",
    "- **Conteúdo e desenho:** (1) **quatro faixas de cena** (~700 × 160 px cada), uma por zona, só fundo e superfícies: **Margem do "
    "Vazio** (ilhas negras no vazio, ao longe um pedaço de Verdâmia e um de Nivária flutuando), **Jardim de Faróis** (torres de farol "
    "de pedra com feixes dourados varrendo, ilhas pequenas), **O Instante** (a Câmara do Hélix por dentro no segundo da explosão: anel "
    "de luz parado, destroços de laboratório suspensos com rastro de movimento congelado) e **Coração de Umbra** (uma esfera de "
    "silêncio vazia, quase sem cor, com o ponto zero no centro); (2) **materiais**: rocha-vazio (topo com a borda violeta-clara, face, "
    "sombra), tecido do vazio das Pontes de Sombra (sólido e iluminado), membrana de fratura, luz estrangeira (fonte, halo e feixe), "
    "destroço do Hélix congelado, pedaço de outro mundo (como se integra ao vazio); 2–3 tons cada; (3) **superfícies de amostra**: "
    "ilha de chão, ilha usada como teto (o Espectro anda de cabeça para baixo nela), ponte de sombra, destroço-plataforma, com a "
    "silhueta do Daymon; (4) **cores de função**: luz estrangeira (perigo do universo), perigo dos inimigos (vermelho), borda das "
    "superfícies (violeta-claro), fratura/universo (violeta), marca do Traje Âncora (ciano), Eco do final (magenta); (5) uma faixa "
    "**em cinza** das quatro cenas para provar a estrutura de valores; (6) uma amostra da **poeira que sobe** (3 partículas com o "
    "rastro para cima).",
    "- **Antes de apresentar, confira:** monte a `UM00_comparacao.png` com uma faixa de Verdâmia e uma do Laboratório ao lado de cada "
    "faixa de Umbra, todas com a silhueta do Daymon a ~90 px; luma média de cada fundo ≤ 0,20; a silhueta se lê em todas as faixas "
    "**inclusive dentro de um feixe de luz**; a borda violeta das superfícies aparece a 90 px; o dourado da luz não se espalha pelo "
    "cenário; parece o mesmo jogo de Verdâmia e do Laboratório.",
], MED_CEN))

L1.append(ficha("UM01", "Ficha de personagem: o Espectro (forma de Daymon em Umbra)", UNIV_UMBRA, PAL_UMBRA, [
    "> Depende da UM00, **aprovada em 01/12/2026**. Decisão D09 (30/11/2026): manto com capuz, sem pernas.",
    "",
    "**O que a UM00 mediu e esta ficha precisa corrigir:** com o manto provisório do jogo (gabarito de 77 px), o Espectro só teve "
    "**10,6–27,9%** do contorno com diferença de luma ≥ 0,10 nas quatro faixas (Margem 23,1%, Jardim 11,5%, Instante 27,9%, Coração "
    "10,6%) e **35,6% dentro do feixe**, e ΔY′ médio de +0,068 a +0,100. A meta da DA-02 R6 é **≥ ⅔ (66,7%) do contorno** e ΔY′ médio "
    "**≥ 0,10** em cada fundo. Os fundos jogáveis da UM00 ficam entre 0,119 e 0,168 de luma; dentro do feixe, ~0,22. Um manto azul-noite "
    "parecido com o vazio some. **Resolva por valor, não por cor:** (a) um **recorte frio e claro** na borda do manto, do lado da luz "
    "(azul-gelo, entre #A8B8F0 e #D6E0FF, cobrindo pelo menos ⅔ da silhueta), que se lê sobre o vazio escuro; (b) o **miolo do manto e o "
    "forro do capuz bem mais escuros** que o feixe, que se leem dentro da luz dourada; (c) os olhos e as costuras ciano como acento. "
    "O recorte **não pode** usar o violeta #B98CFF (é a borda das superfícies de apoio: o Espectro viraria chão), nem o dourado (é a luz "
    "que fere), nem o #C04BFF (é do Eco), nem o vermelho (é dos inimigos).",
    "",
    "**Conceito:** em Umbra, o corpo de Daymon vira sombra. O Espectro é um **manto com capuz, sem pernas**, flutuando um palmo acima do "
    "chão; a barra do manto se desfaz em **três pontas** que balançam. Tem **duas mãos longas e finas** saindo das mangas (o Toque "
    "Drenante). Dentro do capuz, só os **olhos ovais ciano** do Daymon (os mesmos da ficha oficial). As **faixas ciano #39E6FF** do "
    "Traje Âncora viram **costuras** que atravessam o manto (regra do GDD: em toda forma, a marca ciano fica visível). Ele **não pode "
    "parecer o Eco**: o Eco é um Daymon humanoide inteiro, roxo-grafite; o Espectro é um manto azul-noite sem pernas.",
    "",
    "- **ID:** UM01",
    "- **Arquivo(s):** `UM01_ficha_espectro.png` e `UM01_comparacao.png`",
    "- **Finalidade no jogo:** referência oficial da forma de Umbra. As folhas UM10–UM14 serão desenhadas a partir dela. Não entra no jogo.",
    "- **Referências obrigatórias do repositório:** " + REF_BASE + "; `colaboracao/entregas/VD_verdamia/D0_lince.png` (como uma forma "
    "de Daymon foi resolvida: marca ciano, olhos, leitura a 90 px); " + REF_ECO + " (para **não** parecer com ele); "
    "" + REF_UM00 + ".",
    "- **Escala:** D = 400 px. O Espectro tem **~0,85 D** do topo do capuz à ponta mais baixa do manto; largura do manto parado "
    "~0,45 D; aberto (planando) até ~0,9 D.",
    "- **Orientação:** frontal, lateral olhando para a **direita** e 3/4.",
    "- **Paleta:** manto em 3 tons de índigo frio com o recorte claro de (a) acima (proponha os hex e meça), forro do capuz e miolo "
    "escuros (b), mãos um tom acima do manto; costuras e olhos ciano #39E6FF. Proibidos no Espectro: #B98CFF, o dourado #FFE9A8/#FFD27A, "
    "#C04BFF e #E0303A.",
    "- **Dimensões e formato:** PNG de 1536 × 1024 px, ficha com texto permitido, no layout da ficha oficial do Daymon.",
    "- **Fundo:** o vazio de Umbra chapado (#120E24).",
    "- **Âncora e apoio:** cruz no **ponto de apoio** (8 px abaixo da ponta mais baixa do manto: o Espectro flutua); cruz no **centro do "
    "capuz**; cruz na **ponta da mão** (alcance do Toque Drenante, ~70 px de jogo à frente do corpo).",
    "- **Conteúdo e desenho:** (1) frontal; (2) lateral; (3) 3/4; (4) **planando** (manto aberto como um paraquedas, visto de lado); "
    "(5) **invertido** (de cabeça para baixo, apoiado num teto: o manto cai \"para cima\"); (6) **Atravessar** (silhueta esticada, "
    "translúcida, com 3 cópias de rastro); (7) **Toque Drenante** (mão longa esticada, fios finos voltando para a mão); (8) **Eclipse** "
    "(manto aberto engolindo a luz em volta); (9) **Exposição** em três estágios (fumaça fina; borda branca; clarão) sobre a pose "
    "lateral; (10) **transformação** Daymon → Espectro em 5 passos (o corpo vira fumaça de baixo para cima e se fecha no manto); "
    "(11) detalhes: olhos no capuz, costura ciano, as três pontas da barra; (12) paleta com hex; (13) faixa de escala ao lado da ficha "
    "oficial do Daymon e do Eco A0.",
    "- **Antes de apresentar, confira:** monte a `UM01_comparacao.png` com Daymon, Espectro e Eco (A0) lado a lado em D = 400 px, apoio "
    "alinhado; embaixo, **o teste de contraste repetido como na UM00**: o Espectro a **77 px** (0,85 × 91 px) sobre as **quatro faixas "
    "da UM00** e **dentro do feixe do Jardim de Faróis**, na pose lateral, na pose planando e **invertido sob um teto com a borda "
    "#B98CFF**; e uma linha só em silhueta. Meça com o **mesmo método da UM00** (`tools/scene_metrics.py`: Y′ sRGB; fração do contorno "
    "com diferença ≥ 0,10 em janelas de 9 px; ΔY′ médio contra o anel de 2 a 8 px) e entregue a tabela por fundo e pose. Metas: "
    "**≥ 66,7% do contorno e ΔY′ ≥ 0,10 em todos os fundos, inclusive no feixe**. Confira também: Espectro e Eco **não se confundem em "
    "silhueta nem em cor**; os olhos e as costuras ciano aparecem a 77 px; a forma invertida se lê de imediato e o recorte não se "
    "confunde com a borda de apoio do teto.",
], MED_FIG))

L1.append(ficha("UM02", "Ficha de inimigos: Sombra Imitadora, Olho Farol e Rasga-Vão", UNIV_UMBRA, PAL_UMBRA, [
    "> Depende da UM01 aprovada: os inimigos são desenhados para se distinguir do Espectro.",
    "",
    "- **ID:** UM02",
    "- **Arquivo(s):** `UM02_ficha_inimigos_umbra.png` e `UM02_comparacao.png`",
    "- **Finalidade no jogo:** referência dos três inimigos de Umbra. As folhas UM30–UM32 serão desenhadas a partir dela. Não entra no jogo.",
    "- **Referências obrigatórias do repositório:** " + REF_INIM + " (traço e linguagem de inimigo: **a referência principal**); "
    "" + REF_UM00 + "; `colaboracao/entregas/UM01/` (o Espectro, para conferir o contraste).",
    "- **Escala:** D = 400 px. **Sombra Imitadora:** 0,85 D (a silhueta do Espectro). **Olho Farol:** L ≥ 0,70 D. **Rasga-Vão:** corpo "
    "de ~1,0 D de comprimento; o rasgo na parede tem ~0,6 D de altura.",
    "- **Orientação:** lateral olhando para a **direita** e frontal de cada; o Rasga-Vão também saindo do rasgo.",
    "- **Paleta:** materiais de Umbra (UM00), **mais escuros ou mais claros que o fundo** onde vivem; foco **vermelho #E0303A**; a luz "
    "do Olho Farol no dourado da luz estrangeira; nenhum ciano (é do Espectro).",
    "- **Dimensões e formato:** PNG de 1536 × 1024 px, ficha com texto permitido.",
    "- **Fundo:** o vazio de Umbra chapado.",
    "- **Âncora e apoio:** Sombra com o apoio igual ao do Espectro. Olho Farol com cruz no centro e na **pupila** (origem do cone). "
    "Rasga-Vão com cruz na **boca** e no ponto em que o corpo sai do rasgo.",
    "- **Conteúdo e desenho:** **Sombra Imitadora** (Margem, Jardim, Instante): a mesma silhueta de manto do Espectro, mas **sem as "
    "costuras ciano**, de um preto-violeta opaco, com dois olhos **vermelhos**; ela repete o percurso do jogador com 1 s de atraso e se "
    "desfaz na luz. Mostre: (1) lateral; (2) frontal; (3) surgindo do chão; (4) **desfazendo na luz** (3 passos, de cima para baixo). "
    "**Olho Farol** (Jardim, Instante): um olho de pedra com pálpebra, do tamanho de um drone, que flutua e varre um cone de luz. A pupila "
    "é o foco vermelho; o cone sai dela. Mostre: (5) lateral com o cone (cone em peça separada); (6) frontal; (7) **alerta** (pálpebra "
    "arregalada); (8) **fechado** (drenado ou no Eclipse). **Rasga-Vão** (Jardim, Coração): uma enguia de vazio, corpo longo e liso "
    "com uma boca de bordas violeta e um único olho vermelho, que mora nos **rasgos** das paredes. Mostre: (9) o rasgo vazio; (10) o "
    "rasgo com o **aviso** (brilho vermelho); (11) o **bote** (corpo esticado para fora); (12) **preso** no fim do bote. Ainda: "
    "(13) paleta com hex; (14) faixa de escala com o Espectro.",
    "- **Antes de apresentar, confira:** monte a `UM02_comparacao.png` com o Espectro (UM01) e o Rastejador e o Drone da Folha de "
    "Inimigos do Laboratório ao lado dos três, apoio alinhado; embaixo, a mesma linha a ~90 px sobre a faixa de pior contraste da UM00. "
    "Confira: o foco vermelho aparece a 90 px e aponta o ataque; **a Sombra Imitadora e o Espectro se distinguem a 90 px** (costuras "
    "ciano × olhos vermelhos); o cone do Olho Farol se lê como perigo; o aviso do rasgo é visível antes do bote.",
], MED_INI))

L1.append(ficha("UM03", "Ficha do chefe final: o Eco (base, quatro formas e colosso)", UNIV_FINAL, PAL_FINAL, [
    "> Depende da UM01 aprovada. Decisão D13 (30/11/2026): rachadura magenta. Atualiza o Eco da A0 para a luta final; a A0 "
    "continua valendo para o Hélix.",
    "",
    "**Conceito:** o Eco é a cópia da mente de Daymon que ficou presa em Umbra na explosão. No final, ele absorveu a energia dos "
    "quatro fragmentos e **copia as formas de Daymon**. Toda forma do Eco é a forma de Daymon **\"errada\"**: a mesma silhueta, a "
    "paleta roxo-grafite da A0 e a **rachadura magenta** no lugar da marca ciano. A inquietação vem do rosto, da postura e da cor, "
    "**não de uma mudança de estilo** (regra da A0).",
    "",
    "- **ID:** UM03",
    "- **Arquivo(s):** `UM03_ficha_eco_final.png`, `UM03_formas_eco.png` e `UM03_comparacao.png`",
    "- **Finalidade no jogo:** referência do Eco na luta final. As folhas EC100–EC107 serão desenhadas a partir dela. Não entra no jogo.",
    "- **Referências obrigatórias do repositório:** " + REF_ECO + "; " + REF_FORMAS + "; " + REF_UM00 + ".",
    "- **Escala:** D = 400 px. Eco base: 1,0 D (como o Daymon). Cada forma do Eco: **a mesma escala da forma de Daymon correspondente**. "
    "Eco no topo do Poço (Ato III): **2,5 D** (só torso, braços e cabeça, saindo da máquina).",
    "- **Orientação:** lateral olhando para a **direita** e frontal do Eco base; lateral de cada forma; frontal do colosso.",
    "- **Paleta:** a da A0 (#1E1430, #2E1F4A, #4A3270) com a rachadura **magenta #C04BFF** e os olhos frios da A0. Nas formas, a "
    "rachadura fica onde a forma de Daymon tem a marca ciano. Nenhum ciano no Eco.",
    "- **Dimensões e formato:** duas pranchas PNG de 1536 × 1024 px (base + colosso; quatro formas), texto permitido.",
    "- **Fundo:** a Câmara Central escurecida (azul-aço #0A1220 chapado).",
    "- **Âncora e apoio:** apoio de cada figura numa linha de chão comum; cruz no **núcleo** (o ponto fraco: no peito do Eco base, no "
    "lugar equivalente em cada forma, no centro do torso do colosso).",
    "- **Conteúdo e desenho:** **Prancha 1:** (1) Eco base lateral e (2) frontal, com a rachadura magenta; (3) a **janela de cópia** "
    "(o anel que fecha em volta dele em 0,8 s antes de copiar a forma); (4) o **Abraço** (aviso e agarrão, como na A4); (5) **núcleo "
    "exposto** (o peito se abre, núcleo magenta pulsando); (6) **colosso do Ato III**: o Eco saindo do topo da Máquina de Dobra, "
    "2,5 D, com os braços apoiados no anel, e o núcleo exposto; (7) detalhes: rosto, rachadura, núcleo. **Prancha 2:** **Eco-Lince**, "
    "**Eco-Autômato** (com a **placa do peito como peça separada**, que o ímã arranca), **Eco-Yeti** e **Eco-Espectro**, cada um ao "
    "lado da forma de Daymon correspondente, na mesma escala; para cada um: lateral, golpe-assinatura (mergulho; chamar os martelos; "
    "rolar a bola de neve; sumir na sombra) e núcleo exposto.",
    "- **Antes de apresentar, confira:** monte a `UM03_comparacao.png` com cada par **forma de Daymon × forma do Eco** a 400 px e a "
    "~90 px, e só em silhueta. Confira: **o par tem a mesma silhueta** (é a cópia) e **se distingue na hora pela cor do acento** "
    "(ciano × magenta) e pela paleta; o núcleo aparece a 90 px; o Eco base continua sendo o Eco da A0.",
], MED_FIG))

L1.append(ficha("UM04", "Prancha de objetos, perigos e coletáveis de Umbra", UNIV_UMBRA, PAL_UMBRA, [
    "> Depende da UM00 aprovada.",
    "",
    "- **ID:** UM04",
    "- **Arquivo(s):** `UM04_prancha_objetos_umbra.png` e `UM04_comparacao.png`",
    "- **Finalidade no jogo:** referência de todos os objetos de Umbra. As folhas UM60–UM63 e UM70–UM72 saem dela. Não entra no jogo.",
    "- **Referências obrigatórias do repositório:** " + REF_BASE + "; `colaboracao/entregas/GL04/` (como os objetos de Nivária foram "
    "resolvidos); " + REF_UM00 + ".",
    "- **Escala:** D = 400 px; cada objeto com a silhueta do Daymon ao lado. Tamanhos de jogo no roteiro (seção 4).",
    "- **Orientação:** lateral.",
    "- **Dimensões e formato:** PNG de 1536 × 1024 px, texto permitido.",
    "- **Fundo:** o vazio de Umbra chapado.",
    "- **Âncora e apoio:** cruz no ponto de apoio de cada objeto e no **ponto de origem da luz** das fontes.",
    "- **Conteúdo e desenho:** **Perigos:** (1) **Lâmpada de Fase** (~0,4 D, presa numa ilha por um suporte), acesa, apagada (drenada) "
    "e piscando antes de voltar; (2) **Farol** (torre de pedra de ~2,5 D com a lente que gira) e um trecho do **feixe**; (3) **Rasgo** "
    "na parede (do Rasga-Vão), parado e em aviso; (4) **onda de choque** do Instante (uma frente de luz e destroços). **Superfícies "
    "especiais:** (5) **Ponte de Sombra** em três estados por célula (sólida: trama escura; aviso: piscando; iluminada: transparente com "
    "brilho); (6) **Membrana** (parede fina de trama violeta translúcida; parada e ondulando quando o Espectro atravessa); (7) seis "
    "**destroços do Instante** que viram plataforma (bancada, pedaço de parede com painel, monitor, tubo, porta de emergência, laje de "
    "piso), cada um com o rastro de movimento congelado e a borda de luz parada. **Interação:** (8) **Lanterna Negra** (checkpoint: "
    "uma lanterna de ferro que emite luz **escura**, um halo violeta que escurece em volta), apagada e acesa; (9) **Espelho de Fase** "
    "(placa no chão com moldura, gravando e reproduzindo); (10) **Relógio do Instante** (terminal do Hélix com um mostrador de ponteiro "
    "único) e o **Ponteiro** solto (o item que Daymon leva); (11) **Lâmina de corrente lateral** (a marca de chão que mostra a direção "
    "da gravidade no Salão Torto). **Coletáveis:** (12) **fragmento 4** (cristal da Máquina de Dobra no violeta de Umbra, girando) e a "
    "**esfera de silêncio** do ponto zero; (13) **Núcleo de Integridade** na versão de Umbra; (14) **Registro** (tablet do Hélix "
    "caído); (15) Célula de Fase. **Decoração narrativa:** (16) quatro **pedaços de outros mundos** flutuando (um cogumelo de "
    "Verdâmia, um trecho de esteira, uma estação de Nivária, um pedaço de corredor do Hélix), já integrados ao vazio. (17) paleta.",
    "- **Antes de apresentar, confira:** monte a `UM04_comparacao.png` com os objetos a ~90 px de Daymon sobre a faixa de pior contraste "
    "da UM00. Confira: **o que fere tem luz dourada ou vermelho; o que é seguro não tem**; a Ponte sólida e a iluminada se distinguem sem "
    "cor (em cinza); a Membrana é a mesma em toda parte; os destroços se leem como plataformas (topo plano e borda de luz).",
], MED_CEN))

L1.append(ficha("UM05", "Prancha da Câmara Central: máquina, arena, dobras e Poço", UNIV_FINAL, PAL_FINAL, [
    "> Depende da UM00 aprovada.",
    "",
    "- **ID:** UM05",
    "- **Arquivo(s):** `UM05_prancha_camara_central.png`, `UM05_esquema_arena.png` e `UM05_comparacao.png`",
    "- **Finalidade no jogo:** referência do cenário final. As peças CC50–CC55 saem dela. Não entra no jogo.",
    "- **Referências obrigatórias do repositório:** `arte_original/00_Referencias_oficiais/Prancha de Elementos do Laboratório Hélix.png` "
    "(**a referência principal**: é o Hélix); `colaboracao/entregas/PT00/PT00_ficha_portais.png` (o anel do Arco e os glifos); "
    "" + REF_UM00 + "; `colaboracao/entregas/VD_verdamia/`, `colaboracao/entregas/GL00/` e a ficha "
    "`DF02` (só a forma) para as dobras; o esboço `docs/fases/umbra_final/esboco_camara_central.png`.",
    "- **Escala:** D = 400 px. A arena tem 1.600 × 900 px **de jogo** (≈ 7.000 × 4.000 na escala D); desenhe o esquema em escala "
    "reduzida com as medidas de jogo anotadas.",
    "- **Orientação:** vista lateral.",
    "- **Dimensões e formato:** prancha e esquema em PNG de 1536 × 1024 px, texto permitido.",
    "- **Fundo:** o próprio cenário.",
    "- **Âncora e apoio:** o chão da arena marcado; o centro do anel (eixo do espelho do Ato I) marcado.",
    "- **Medidas da versão jogável** (01/12/2026, menu → \"Prévia: Câmara Central\"; desenhe por cima delas, sem mudar a geometria): "
    "arena de 1.600 × 900 px de jogo; anel com centro 480 px acima do chão e raio ~320 px; duas plataformas suspensas de 260 × 24 px a "
    "300 px do chão; dois **poleiros** de 140 px junto das paredes, a 560 px do chão (o Eco-Lince pousa neles); entrada de 160 px de "
    "altura na parede esquerda; **Poço da Máquina** de 900 × 3.600 px em cima do teto da arena, com quatro trechos: **Verdâmia** "
    "(chaminé de 172 px entre dois paredões de cogumelo, 800 px de altura), **Ferrumgrado** (quatro beirais de mão única de 180 px, "
    "180 px um acima do outro, com um **trilho magnético** 90 px acima de cada), **Nivária** (quatro beirais de gelo de 230 px com "
    "**ganchos de gelo** e bolas de neve caindo), **Umbra** (lajes soltas de 300 px a 290 px uma da outra, só se sobe invertendo) e o "
    "topo com a máquina e a **alavanca de inversão**.",
    "- **Conteúdo e desenho:** (1) a **Máquina de Dobra** (anel vertical de ~700 px de jogo, com suportes, cabos e o núcleo vazio no "
    "centro) em três estados: desligada com os quatro soquetes vazios; ligada com os quatro fragmentos (lima, âmbar, rosa, violeta); "
    "**rasgada** no centro (de onde o Eco sai); (2) a **arena** completa no esquema (chão, duas plataformas suspensas de 200 px em y 560, "
    "paredes e os dois poleiros) com o Daymon e o Eco em escala; (3) as **quatro dobras** do Ato II como faixas da mesma arena: Verdâmia (paredes de "
    "cogumelo nas laterais, chão de raízes), Ferrumgrado (esteira no chão, prensa num lado, ganchos dos martelos no teto), Nivária (chão "
    "de gelo, estalactites), Umbra (ilhas no teto, duas lâmpadas e um farol no centro do teto); e uma **Dobra Dupla** (metade de cada, com a costura "
    "visível); (4) o **Poço da Máquina** (900 × 3.600 de jogo) em corte, com os quatro trechos (de baixo para cima: Verdâmia, "
    "Ferrumgrado, Nivária, Umbra) e o vazio subindo; (5) o **corredor do Hélix fraturado** (o caminho até a Câmara), com ilhas de "
    "Umbra flutuando dentro do laboratório; (6) paleta e as quatro cores de soquete.",
    "- **Antes de apresentar, confira:** monte a `UM05_comparacao.png` com uma cena aprovada do Laboratório ao lado da Câmara, com a "
    "silhueta do Daymon a ~90 px; **as quatro dobras se reconhecem de longe** como cada universo e continuam sendo a mesma arena "
    "(chão no mesmo lugar); a Máquina não compete com as figuras (luma do fundo ≤ 0,20 onde há luta).",
], MED_CEN))

# ================================================================= LOTE 2: produção de Umbra
U1 = "UM01 aprovada (`colaboracao/entregas/UM01/`)"
U2 = "UM02 aprovada (`colaboracao/entregas/UM02/`)"
U0 = "UM00 aprovada (`colaboracao/entregas/UM00/`)"
U4 = "UM04 aprovada (`colaboracao/entregas/UM04/`)"
ESCALA_ESP = ("D = 400 px; o Espectro com ~0,85 D (340 px) do capuz à ponta do manto, como na UM01; no jogo ~77 px "
              "(fator 0,2275, uniforme)")
ANCORA_ESP = "o ponto de apoio da UM01 (8 px abaixo da ponta do manto), **no mesmo lugar de cada célula**: x 256, y 480"
L2 = []
L2.append(prod("UM10", "Espectro: folhas de movimento", UNIV_UMBRA, PAL_UMBRA, U1, {
    "arquivos": "`UM10_idle.png`, `UM10_move.png`, `UM10_jump.png`, `UM10_fall.png`, `UM10_inversao.png`, `UM10_atravessar.png`, "
                "`UM10_hurt.png`, `UM10_death.png`",
    "finalidade": "o corpo do Espectro em Umbra (forma `espectro`). Os golpes estão na UM11 e a Exposição na UM12.",
    "escala": ESCALA_ESP,
    "ancora": ANCORA_ESP + "; na **inversão**, o quadro 3 é o meio do giro e o último quadro já está de cabeça para baixo com o apoio "
              "espelhado em y (o jogo vira o sprite; a folha mostra o giro de 0° a 180°)",
    "quadros": "idle 8 (loop: o manto ondula, as três pontas balançam em fases diferentes) · move 8 (loop: inclinado para a frente, "
               "pontas para trás) · jump 3 · fall 4 (loop; os dois últimos com o manto aberto, **planando**) · inversão 6 · "
               "atravessar 5 (silhueta esticada e translúcida a 50%; o rastro é a UM14) · hurt 2 (clarão branco) · death 8 (o manto "
               "se desfaz de baixo para cima)",
    "grade": "uma folha por animação, células de **512 × 512 px** numa fileira",
}, prancha="UM00"))
L2.append(prod("UM11", "Espectro: Toque Drenante e Eclipse", UNIV_UMBRA, PAL_UMBRA, U1, {
    "arquivos": "`UM11_toque.png`, `UM11_eclipse.png`",
    "finalidade": "o ataque (Toque Drenante, alcance 70 px de jogo, 0,25 s) e o Eclipse (tecla F: apaga as luzes num raio de 360 px "
                  "por 4 s).",
    "escala": ESCALA_ESP + "; a mão esticada alcança ~300 px à frente do apoio na escala D (70 px de jogo)",
    "ancora": ANCORA_ESP,
    "quadros": "toque 6 (quadro 3 = acerto: a mão no ponto mais longe; quadros 4–6: fios finos voltam para a mão) · eclipse 8 "
               "(quadro 4 = o manto totalmente aberto, quando as luzes apagam)",
    "grade": "células de **768 × 512 px** (a mão cabe), apoio em x 256, y 480",
}))
L2.append(prod("UM12", "Espectro: Exposição (sobreposição)", UNIV_UMBRA, PAL_UMBRA, U1, {
    "arquivos": "`UM12_exposicao.png`",
    "finalidade": "desenhada **por cima** de qualquer animação do Espectro enquanto ele está na luz; três estágios (1/3, 2/3, cheio).",
    "escala": ESCALA_ESP,
    "ancora": ANCORA_ESP,
    "quadros": "estágio 1: fumaça branca fina saindo das bordas, 4 (loop) · estágio 2: borda do manto branca e mais fumaça, 4 (loop) · "
               "estágio 3: clarão branco do dano, 4",
    "grade": "3 fileiras × 4 células de **512 × 512 px**; a fumaça respeita a silhueta parada (idle quadro 1) e não cobre os olhos",
    "conferir": "a sobreposição funciona sobre move, fall e inversão sem parecer descolada",
}))
L2.append(prod("UM13", "Transformação Daymon ↔ Espectro", UNIV_UMBRA, PAL_UMBRA, U1, {
    "arquivos": "`UM13_transformar.png`",
    "finalidade": "cena C2 (chegada em Umbra) e a saída (o mesmo, tocado ao contrário).",
    "escala": "D = 400 px; começa no Daymon humano (400 px, ficha oficial) e termina no Espectro (UM01)",
    "ancora": "o apoio dos pés do Daymon e o apoio do Espectro no mesmo ponto (x 256, y 480)",
    "quadros": "10: Daymon caindo devagar (1–2) · faixas ciano acendem (3) · o corpo vira fumaça índigo de baixo para cima (4–7) · a "
               "fumaça se fecha no manto (8–9) · os olhos abrem (10)",
    "grade": "uma fileira de 10 células de **512 × 512 px**",
}))
L2.append(prod("UM14", "Efeitos do Espectro", UNIV_UMBRA, PAL_UMBRA, U1, {
    "arquivos": "`UM14_inversao.png`, `UM14_rastro.png`, `UM14_fios.png`, `UM14_onda_eclipse.png`",
    "finalidade": "efeitos das ações do Espectro: anel de poeira na inversão (no chão e no teto), rastro do Atravessar, fios do Toque "
                  "Drenante, onda escura do Eclipse (raio 360 px de jogo).",
    "escala": "inversão: anel achatado de ~1,0 D de largura; rastro: 3 cópias do Espectro; fios: até 300 px; onda: entregue a 1/2 da "
              "escala D (o jogo amplia de modo uniforme), diâmetro 1.580 px nessa escala",
    "orientacao": "lateral; a onda é circular",
    "ancora": "inversão: centro da base; rastro: o apoio do Espectro; fios: a ponta da mão; onda: o centro",
    "quadros": "inversão 6 · rastro 5 · fios 4 · onda 8 (abre e some)",
    "grade": "inversão 6 × 512 × 256; rastro 5 × 768 × 512; fios 4 × 512 × 256; onda 8 × 1.600 × 1.600 (duas fileiras de 4)",
}))
L2.append(prod("UM30", "Sombra Imitadora: folha de animação", UNIV_UMBRA, PAL_UMBRA, U2, {
    "arquivos": "`UM30_sombra.png`",
    "finalidade": "repete o percurso do jogador com 1 s de atraso (inclusive inversões); encostar dá 1 de dano; na luz, se desfaz.",
    "escala": "0,85 D, a mesma silhueta do Espectro (UM02)",
    "ancora": "o apoio do Espectro (x 256, y 480)",
    "quadros": "surgir do chão 6 · idle 6 (loop) · mover 8 (loop) · inverter 6 · desfazer na luz 8",
    "grade": "5 fileiras (uma por animação) de células de **512 × 512 px**",
}))
L2.append(prod("UM31", "Olho Farol: folha de animação e cone de luz", UNIV_UMBRA, PAL_UMBRA, U2, {
    "arquivos": "`UM31_olho.png`, `UM31_cone.png`",
    "finalidade": "voador que varre um cone de luz de 90° e 300 px de jogo (3 s de um lado ao outro); ao ver o Espectro, fixa o cone "
                  "por 1,5 s. Drenado por trás ou pelo teto (2 toques); o Eclipse o fecha por 4 s.",
    "escala": "olho com L ≥ 0,70 D; o cone entregue a 1/2 da escala D (o jogo amplia de modo uniforme e gira pela pupila)",
    "orientacao": "olho de perfil, a pupila para a **direita**; o cone apontando para a direita, com a origem na borda esquerda",
    "ancora": "olho: centro do corpo e **pupila** marcada; cone: a origem (ponta) no meio da borda esquerda",
    "quadros": "flutuar 6 (loop) · alerta 3 · fixar 2 · fechar 4 · morte 6 · cone: 4 (loop, a poeira dourada anda) + 2 de fixar "
               "(mais forte)",
    "grade": "olho: 5 fileiras de células de **512 × 512 px**; cone: 6 células de **1.400 × 1.400 px** (a ponta em x 0, y 700)",
}))
L2.append(prod("UM32", "Rasga-Vão: folha de animação e rasgo", UNIV_UMBRA, PAL_UMBRA, U2, {
    "arquivos": "`UM32_rasgavao.png`, `UM32_rasgo.png`",
    "finalidade": "mora num rasgo da parede; o rasgo brilha 0,6 s e ele dá um bote de 260 px de jogo; fica preso 1 s no fim; drenado "
                  "em 3 toques.",
    "escala": "corpo de ~1,0 D de comprimento esticado; rasgo de ~0,6 D de altura",
    "orientacao": "saindo do rasgo para a **direita**",
    "ancora": "rasga-vão: o ponto em que o corpo sai do rasgo (x 64, y 192 de cada célula); rasgo: o centro",
    "quadros": "dentro do rasgo 4 (loop: só o olho) · aviso 4 · bote 4 (quadro 2 = boca no ponto mais longe) · preso 4 (loop) · recolher "
               "4 · morte 6; rasgo: parado 4 (loop) · aviso 4",
    "grade": "rasga-vão: 6 fileiras de células de **1.280 × 384 px**; rasgo: 2 fileiras de 4 células de **256 × 384 px**",
}))

CENA = {"orientacao": "lateral, como o jogo", "fundo": "opaco nas camadas de fundo; transparente nas peças de primeiro plano e de terreno"}
L2.append(prod("UM50", "Fundo distante: o vazio de Umbra", UNIV_UMBRA, PAL_UMBRA, U0, dict(CENA, **{
    "arquivos": "`UM50_vazio.png`",
    "finalidade": "camada 1 da DA-03 (a mais distante), repetível na horizontal, para as zonas Margem e Jardim.",
    "escala": "tela de jogo 1280 × 720; entregue a 2× (2.560 × 1.440), repetível na horizontal",
    "ancora": "bordas esquerda e direita que se encaixam",
    "quadros": "1 imagem estática (a nebulosa se move por código)",
    "grade": "2.560 × 1.440 px",
    "extra": "vazio violeta-escuro com uma nebulosa lenta, **ilhas negras muito ao longe** e dois pedaços de outros mundos minúsculos "
             "(um cogumelo, uma torre de Nivária) — nada de estrelas (não há céu em Umbra). Luma média ≤ 0,12.",
}), cena=True))
L2.append(prod("UM51", "Fundo intermediário: ilhas e pedaços de outros mundos", UNIV_UMBRA, PAL_UMBRA, U0, dict(CENA, **{
    "arquivos": "`UM51_ilhas.png`",
    "finalidade": "camada 2 da DA-03, com paralaxe, Margem e Jardim.",
    "escala": "2.560 × 900 px a 2× da escala de jogo, repetível",
    "ancora": "bordas que se encaixam; linha do horizonte de paralaxe marcada",
    "quadros": "1",
    "grade": "2.560 × 900 px, transparente em cima",
    "extra": "ilhas de rocha-vazio de vários tamanhos com a **borda violeta apagada** (não jogáveis), pedaços de Verdâmia, do Deserto, "
             "de Nivária e do Hélix presos nelas, e fios de fratura ligando algumas. Mais escuro que o plano do jogo.",
}), cena=True))
L2.append(prod("UM52", "Fundo do Jardim de Faróis", UNIV_UMBRA, PAL_UMBRA, U0, dict(CENA, **{
    "arquivos": "`UM52_jardim.png`",
    "finalidade": "camada 3 da DA-03 no Jardim: torres de farol ao longe, com feixes que giram por código.",
    "escala": "2.560 × 1.200 px a 2×",
    "ancora": "bordas repetíveis; a lente de cada farol distante marcada (o jogo desenha os feixes)",
    "quadros": "1",
    "grade": "2.560 × 1.200 px",
    "extra": "três ou quatro torres de pedra de tamanhos diferentes sobre ilhas, **sem os feixes** (o código desenha), e ruínas de um "
             "jardim de pedra: pedestais, arcos quebrados.",
}), cena=True))
L2.append(prod("UM53", "Fundo do Instante: a Câmara do Hélix congelada", UNIV_UMBRA, PAL_UMBRA, U0, dict(CENA, **{
    "arquivos": "`UM53_instante.png`, `UM53_anel.png`",
    "finalidade": "o fundo da zona O Instante: a Câmara Central do Hélix por dentro, no segundo da explosão, parada. O anel de luz é "
                  "peça separada (o jogo o faz pulsar quando o tempo anda).",
    "escala": "fundo 3.200 × 1.440 px a 2× (a zona tem 2.800 px); anel 1.600 × 1.600 px",
    "ancora": "o **ponto zero** marcado no fundo (centro do anel)",
    "quadros": "fundo 1 · anel 4 (pulso)",
    "grade": "fundo 3.200 × 1.440; anel 4 × 1.600 × 1.600 (2 × 2)",
    "extra": "o mesmo lugar da UM05 (a Câmara Central), mas **no instante da explosão**: o anel de luz rompendo, pedaços de parede "
             "parados no ar, faíscas paradas, o monitor de IRIS rachado. Tudo em azul-aço dessaturado e frio; o único brilho é o anel. "
             "Deve ser reconhecível como o mesmo lugar da luta final.",
}), cena=True))
L2.append(prod("UM54", "Fundo do Coração de Umbra (ponto zero)", UNIV_UMBRA, PAL_UMBRA, U0, dict(CENA, **{
    "arquivos": "`UM54_coracao.png`",
    "finalidade": "camada de fundo do Coração e da perseguição.",
    "escala": "3.200 × 1.440 px a 2×",
    "ancora": "centro da esfera de silêncio marcado",
    "quadros": "1",
    "grade": "3.200 × 1.440 px",
    "extra": "o vazio fica quase sem cor perto do ponto zero (uma esfera onde até a névoa para), e as fraturas de todos os mundos "
             "convergem para lá como raios finos. É o lugar mais vazio do jogo: poucas formas, muito espaço.",
}), cena=True))
L2.append(prod("UM55", "Terreno completo de Umbra", UNIV_UMBRA, PAL_UMBRA, U0, {
    "arquivos": "`UM55_terreno.png` (folha de peças)",
    "finalidade": "as superfícies jogáveis: ilhas de rocha-vazio (chão e teto), equivalente ao conjunto de oito peças de Verdâmia "
                  "(`assets/verdamia/terreno/`).",
    "escala": "no jogo, a borda violeta-clara do topo tem 4–6 px e a crosta 16–24 px; entregue a 2× da escala do jogo",
    "orientacao": "lateral",
    "ancora": "linha do topo marcada em cada peça; peças de teto com a linha de baixo marcada; cantos com o ponto de encontro",
    "quadros": "topo de ilha (repetível) · face/subsolo (repetível) · **base da ilha** (a parte de baixo, que afina e se desfaz em "
               "pedrinhas: as ilhas flutuam) · **teto** (a mesma ilha vista por baixo, com a borda violeta embaixo: o Espectro anda "
               "nela invertido) · cantos esquerdo e direito · ilha pequena inteira (3 tamanhos) · parede lateral · laje do Hélix "
               "caída (para o Instante). 12 peças",
    "grade": "tiles de 512 × 256 (topo, teto), 512 × 512 (face), 512 × 384 (base, cantos), ilhas inteiras em 1.024 × 512",
    "extra": "o topo nunca é uma linha reta; a borda violeta é contínua em toda superfície onde se pousa (chão e teto) e **nunca** "
             "aparece no que não é jogável.",
    "conferir": "a costura dos tiles não aparece a ~91 px de Daymon",
}))
L2.append(prod("UM56", "Decoração média e pequena", UNIV_UMBRA, PAL_UMBRA, U0, {
    "arquivos": "`UM56_decoracao.png`",
    "finalidade": "decoração em três escalas sobre as ilhas (DA-03): nada jogável.",
    "escala": "pequena 0,1–0,3 D; média 0,4–1,0 D",
    "orientacao": "lateral",
    "ancora": "base de cada peça",
    "quadros": "cristais negros, raízes secas de fratura, ossadas de pedra, pedestais quebrados do Jardim, pedaços pequenos de outros "
               "mundos (um cogumelo murcho, uma engrenagem, um pingente de gelo, um parafuso do Hélix), fios de fratura soltos. "
               "~16 peças",
    "grade": "células de 512 × 512 px, 4 × 4",
}))
L2.append(prod("UM57", "Moldura: o que desce do alto e o que sobe de baixo", UNIV_UMBRA, PAL_UMBRA, U0, {
    "arquivos": "`UM57_moldura.png`",
    "finalidade": "moldura da tela (DA-03): fios de fratura e pontas de ilhas que entram pelas bordas de cima e **de baixo** (em Umbra "
                  "as coisas também sobem).",
    "escala": "peças de 0,5–2 D",
    "orientacao": "lateral",
    "ancora": "a borda que encosta na tela marcada",
    "quadros": "6 peças de cima, 6 de baixo",
    "grade": "células de 1.024 × 512 px",
}))
L2.append(prod("UM58", "Primeiro plano", UNIV_UMBRA, PAL_UMBRA, U0, {
    "arquivos": "`UM58_primeiro_plano.png`",
    "finalidade": "silhuetas escuras entre a câmera e o jogo, com paralaxe rápida.",
    "escala": "1–3 D",
    "orientacao": "lateral",
    "ancora": "base de cada peça",
    "quadros": "6 silhuetas (pontas de ilha, um pedaço de farol, um destroço do Hélix), quase pretas (#07060F com borda #2A1B4D)",
    "grade": "células de 1.024 × 1.024 px",
}))
L2.append(prod("UM59", "Efeitos de ambiente", UNIV_UMBRA, PAL_UMBRA, U0, {
    "arquivos": "`UM59_ambiente.png`",
    "finalidade": "partículas e efeitos do lugar: **poeira que sobe**, fios de fratura que piscam, névoa lenta, faísca parada do "
                  "Instante.",
    "escala": "partículas de 8–40 px de jogo (entregue a 2×)",
    "orientacao": "—",
    "ancora": "centro",
    "quadros": "poeira 4 · fio 4 · névoa 4 · faísca parada 4",
    "grade": "4 fileiras de 4 células de 256 × 256 px",
}))
L2.append(prod("UM60", "Pontes de Sombra (células)", UNIV_UMBRA, PAL_UMBRA, U4, {
    "arquivos": "`UM60_ponte.png`",
    "finalidade": "faixas de tecido do vazio sólidas só onde a luz não bate, em **células de 24 px de jogo**: o jogo troca cada célula "
                  "entre sólida, aviso e iluminada.",
    "escala": "célula de 24 × 22 px de jogo; entregue a 4× (96 × 88 px por célula)",
    "orientacao": "horizontal",
    "ancora": "topo da célula (linha de apoio) marcado",
    "quadros": "sólida 1 (+ variação 2) · aviso 2 (pisca) · iluminada 2 · formar 4 · abrir 4 · ponta esquerda e direita (sólidas)",
    "grade": "células de 96 × 88 px numa folha de 8 × 3",
    "conferir": "células vizinhas se emendam sem costura; sólida e iluminada se distinguem em cinza",
}))
L2.append(prod("UM61", "Destroços do Instante (plataformas)", UNIV_UMBRA, PAL_UMBRA, U4, {
    "arquivos": "`UM61_destrocos.png`",
    "finalidade": "os destroços da explosão que andam pela trajetória quando o tempo anda (Relógio e Ponteiro): são plataformas.",
    "escala": "de 90 × 24 px a 300 × 60 px de jogo; entregue a 4×",
    "orientacao": "lateral, com o rastro de movimento congelado **separado** (o jogo o estica na direção da trajetória)",
    "ancora": "o topo plano de cada destroço (linha de apoio) e o centro",
    "quadros": "6 destroços (bancada, pedaço de parede com painel, monitor, tubo, porta de emergência, laje) × 2 estados (parado; "
               "andando, com a borda de luz mais forte) + 1 rastro repetível",
    "grade": "células de 1.280 × 320 px",
}))
L2.append(prod("UM62", "Farol: torre e feixe", UNIV_UMBRA, PAL_UMBRA, U4, {
    "arquivos": "`UM62_farol.png`, `UM62_feixe.png`",
    "finalidade": "o Farol do Jardim: a lente gira (período de 6 a 9 s) e o feixe é cortado por rochas; o jogo gira e recorta o feixe.",
    "escala": "torre ~2,5 D; feixe entregue a 1/2 da escala D, com 900 px de jogo de comprimento",
    "orientacao": "feixe apontando para a direita, com a origem na borda esquerda",
    "ancora": "torre: base e **centro da lente**; feixe: a origem",
    "quadros": "torre 1 + lente 8 (gira, loop) · feixe 4 (loop)",
    "grade": "torre 1.024 × 1.280; lente 8 × 256 × 256; feixe 4 × 2.048 × 512",
}))
L2.append(prod("UM63", "Membrana e Rasgo (animados)", UNIV_UMBRA, PAL_UMBRA, U4, {
    "arquivos": "`UM63_membrana.png`",
    "finalidade": "parede fina de fratura que o Atravessar passa; sempre a mesma em todo o jogo.",
    "escala": "segmentos de 24 × 96 px de jogo, empilháveis na vertical e na horizontal; entregue a 4×",
    "orientacao": "vertical (o jogo gira para a horizontal)",
    "ancora": "centro",
    "quadros": "parada 4 (loop) · ondular ao ser atravessada 6 · ponta de cima e de baixo",
    "grade": "células de 96 × 384 px",
}))
L2.append(prod("UM70", "Objetos de Umbra animados (perigos)", UNIV_UMBRA, PAL_UMBRA, U4, {
    "arquivos": "`UM70_lampada.png`, `UM70_onda.png`",
    "finalidade": "Lâmpada de Fase (acende, apaga drenada por 6 s, pisca 1 s antes de voltar; a luz é desenhada por código a partir "
                  "da fonte) e a onda de choque do Instante (frente vertical que atravessa a tela).",
    "escala": "lâmpada ~0,4 D com o suporte; onda com 720 px de jogo de altura (entregue a 2×)",
    "orientacao": "lateral",
    "ancora": "lâmpada: ponto de fixação e **centro da luz**; onda: a frente (borda direita) no meio da altura",
    "quadros": "lâmpada: acesa 4 (loop) · apagar 4 · apagada 1 · piscar 4 · acender 3 · onda: 6 (loop)",
    "grade": "lâmpada: células de 384 × 512; onda: 6 × 512 × 1.440",
}))
L2.append(prod("UM71", "Objetos de Umbra animados (interação e coletáveis)", UNIV_UMBRA, PAL_UMBRA, U4, {
    "arquivos": "`UM71_lanterna.png`, `UM71_espelho.png`, `UM71_relogio.png`, `UM71_ponteiro.png`, `UM71_coletaveis.png`",
    "finalidade": "Lanterna Negra (checkpoint), Espelho de Fase (gravar 5 s / reproduzir), Relógio do Instante (terminal), Ponteiro "
                  "(item), Núcleo de Integridade, Registro e Célula na versão de Umbra.",
    "escala": "lanterna ~0,9 D; espelho 1,2 D de largura; relógio ~1,0 D; ponteiro ~0,3 D; coletáveis como os de Verdâmia",
    "orientacao": "lateral",
    "ancora": "base de cada objeto; centro dos coletáveis",
    "quadros": "lanterna: apagada 1 · acender 6 · acesa 6 (loop, o halo escuro respira) · espelho: parado 1 · gravando 6 (loop, com "
               "contagem de 5 marcas) · reproduzindo 6 (loop) · relógio: parado 1 · em uso 6 (o ponteiro gira) · ponteiro: 6 (loop) · "
               "núcleo 6 · registro 4 · célula 6",
    "grade": "células de 512 × 512 px, uma fileira por objeto",
}))
L2.append(prod("UM72", "Fragmento 4 e a esfera de silêncio", UNIV_UMBRA, PAL_UMBRA, U4, {
    "arquivos": "`UM72_fragmento.png`, `UM72_esfera.png`",
    "finalidade": "o 4º fragmento no ponto zero (cena C4: o Eco o arranca) e depois no HUD e no Receptáculo.",
    "escala": "fragmento ~0,35 D; esfera com 300 px de jogo de diâmetro (entregue a 2×)",
    "orientacao": "frontal",
    "ancora": "centro",
    "quadros": "fragmento: girar 8 (loop) · esfera: 6 (loop, quase imóvel) · romper 6 (quando o Eco o arranca)",
    "grade": "fragmento 8 × 384 × 384; esfera 12 × 640 × 640",
}))
L2.append(prod("UM90", "Glifo de Umbra no Arco e ícone de Exposição", UNIV_UMBRA, PAL_UMBRA, U0, {
    "arquivos": "`UM90_glifo.png`, `UM90_exposicao.png`",
    "finalidade": "o glifo do destino Umbra no Arco de Dobra (como os da PT13 e de Nivária) e o ícone da Exposição no HUD (um olho com "
                  "três pétalas que se enchem de branco).",
    "escala": "glifo numa célula de **192 × 256 px** (a mesma das PT13: o jogo desenha com 140 px de altura); ícone 64 × 64 px",
    "orientacao": "frontal",
    "ancora": "centro",
    "quadros": "glifo: apagado e aceso · ícone: vazio, 1, 2 e 3 pétalas, e piscando (cheio)",
    "grade": "glifo 2 × 192 × 256; ícone 5 × 64 × 64",
    "extra": "o glifo de Umbra é uma **onda invertida** (o pico para baixo), o mesmo sinal da calibração do portal.",
}))

# ================================================================= LOTE 3: final
U3 = "UM03 aprovada (`colaboracao/entregas/UM03/`: ficha do Eco, formas e colosso)"
U5 = ("UM05 aprovada (`colaboracao/entregas/UM05/`: prancha da Câmara e **`UM05_esquema_arena.png`, com as cotas da arena e do "
      "Poço que o jogo usa**)")
ANC_ECO = "o apoio dos pés no mesmo lugar de cada célula (x 256, y 496) e o **núcleo** marcado em cada quadro"
L3 = []
L3.append(prod("EC100", "Eco base: folhas da luta final", UNIV_FINAL, PAL_FINAL, U3, {
    "arquivos": "`EC100_idle.png`, `EC100_flutuar.png`, `EC100_copiar.png`, `EC100_abraco.png`, `EC100_dano.png`, `EC100_grito.png`",
    "finalidade": "o Eco humanoide nos Atos I e II (entre as formas).",
    "escala": "1,0 D, como o Daymon (UM03)",
    "ancora": ANC_ECO,
    "quadros": "idle 6 (loop; a rachadura magenta pulsa) · flutuar 6 (loop) · **copiar forma** 8 (o corpo se desfaz e refaz: é a "
               "transição para qualquer forma; o anel da janela é a EC106) · abraço: aviso 3 + agarrar 4 · dano 2 · grito (fim de "
               "ato) 8",
    "grade": "uma fileira por animação, células de **512 × 512 px**",
}, prancha="UM05"))
for id_, nome, slug, ref, q in (
    ("EC101", "Eco-Lince", "lince", "folhas do Lince (`colaboracao/entregas/VD_verdamia/D_lince_*.png`)",
     "idle 6 (loop) · salto na parede 4 · mergulho com quique 4 · preso nas raízes 4 (loop) · núcleo exposto 4 (loop)"),
    ("EC102", "Eco-Autômato", "automato", "folhas do Autômato (`colaboracao/entregas/DF87` a `DF99`, só a forma)",
     "idle 6 (loop) · chamar os martelos 6 · placa arrancada 4 · núcleo exposto 4 (loop); **placa do peito** em peça separada (1 "
     "quadro + 4 girando no ar, puxada pelo ímã)"),
    ("EC103", "Eco-Yeti", "yeti", "folhas do Yeti (`assets/nivaria/yeti/yeti_sheet.png`, branch `dev/neve-fase`)",
     "idle 6 (loop) · rolar bola 6 · atingido pela bola 4 · núcleo exposto 4 (loop); a **bola de neve gigante** do Eco em peça separada "
     "(rolar 6, loop; quebrar 6), roxa por dentro"),
    ("EC104", "Eco-Espectro", "espectro", "folhas do Espectro (UM10)",
     "idle 8 (loop) · sumir na sombra 6 · bote da sombra 4 · revelado (pelo Eclipse ou pelo clarão) 4 · núcleo exposto 4 (loop)"),
):
    L3.append(prod(id_, f"{nome}: folha de animação", UNIV_FINAL, PAL_FINAL, U3 + " (prancha 2)", {
        "arquivos": f"`{id_}_{slug}.png`",
        "finalidade": "o Eco na forma copiada (Ato I) e na dobra do seu universo (Ato II), com o golpe-assinatura daquele mundo.",
        "escala": "a mesma escala da forma de Daymon correspondente; mesma silhueta da UM03, paleta do Eco e rachadura magenta",
        "ancora": f"**o mesmo apoio e a mesma grade** das {ref}, para o jogo trocar a forma sem mexer no rig; núcleo marcado",
        "quadros": q,
        "grade": f"a mesma célula das {ref}; uma fileira por animação",
    }, prancha="UM05"))
L3.append(prod("EC105", "Eco no topo do Poço (colosso do Ato III)", UNIV_FINAL, PAL_FINAL, U3, {
    "arquivos": "`EC105_colosso.png`",
    "finalidade": "o Eco saindo do topo da Máquina no fim do Poço: joga destroços enquanto o jogador sobe; no alto, cai sobre a máquina "
                  "e expõe o núcleo para os 6 tiros finais.",
    "escala": "2,5 D (torso, braços e cabeça)",
    "orientacao": "frontal (o jogador está embaixo)",
    "ancora": "a linha em que o torso sai do anel da máquina e o núcleo marcados",
    "quadros": "flutuar 6 (loop) · arremessar 6 (quadro 4 = soltar) · cair sobre a máquina 6 · núcleo exposto 6 (loop) · tiro recebido 4 "
               "(um por cor: lima, âmbar, rosa, violeta)",
    "grade": "células de **1.280 × 1.280 px**",
}, prancha="UM05"))
L3.append(prod("EC106", "Efeitos da luta final", UNIV_FINAL, PAL_FINAL, U3, {
    "arquivos": "`EC106_janela.png`, `EC106_reflexo.png`, `EC106_nucleo.png`, `EC106_dobra.png`, `EC106_troca.png`, `EC106_tiro.png`, "
                "`EC106_vazio.png`, `EC106_aviso.png`",
    "finalidade": "o anel da janela de 0,8 s (Ato I), o tiro espelhado (Reflexo), o brilho do núcleo exposto, as fendas da dobra da arena "
                  "(Ato II), o flash de troca de forma (uma cor por forma), o tiro carregado de quatro cores, o vazio subindo (Ato III) e "
                  "a sombra de aviso dos destroços.",
    "escala": "anel 1,4 D; flash 1,2 D; fendas na altura da tela (720 px de jogo, a 2×); vazio repetível na horizontal (900 px de "
              "jogo, a 2×)",
    "orientacao": "—",
    "ancora": "centro (anel, núcleo, flash, tiro, aviso); borda de cima (vazio); borda esquerda (fendas)",
    "quadros": "janela 8 (fecha em 0,8 s) · reflexo 4 · núcleo 6 (loop) · dobra 8 · troca 6 × 5 formas (ciano no humano; lima, âmbar, "
               "rosa, violeta) · tiro 4 × 4 cores · vazio 6 (loop) · aviso 4 (loop)",
    "grade": "células de 512 × 512 px (fendas e vazio em 1.800 × 1.440), uma fileira por efeito",
}, prancha="UM05"))
L3.append(prod("EC107", "Final: A Inversão", UNIV_FINAL, PAL_FINAL, U3, {
    "arquivos": "`EC107_agarrar.png`, `EC107_espelho.png`, `EC107_mao.png`, `EC107_dissolver.png`",
    "finalidade": "a cena interativa do fim: o Eco agarra Daymon pelas costas; tela dividida (o Eco espelhado no escuro); as mãos se "
                  "tocam; o Eco se desfaz em fumaça que entra nas faixas do traje (que ficam violeta por um instante e voltam ao "
                  "ciano).",
    "escala": "1,0 D (Daymon e Eco juntos)",
    "ancora": "o apoio dos pés do Daymon fixo em todas as células (x 384, y 496)",
    "quadros": "agarrar 6 · espelho 6 (loop; o Eco no escuro, refletido) · estender a mão 6 (Daymon e Eco, em células separadas) · "
               "dissolver 10 (inclui as faixas do traje violeta → ciano)",
    "grade": "células de **768 × 512 px**",
}, prancha="UM05"))
for id_, nome, q, fim in (
    ("CC50", "Fundo da Câmara Central", "camadas 1–3 da DA-03: o salão circular, as paredes do Hélix com fraturas, cabos e passarelas "
     "ao fundo; uma variação **escurecida** para o Ato III", "fundo 3.200 × 1.800 px a 2×, duas variações"),
    ("CC51", "Máquina de Dobra animada", "anel parado 1 · soquete acendendo 6 × 4 cores · núcleo rasgando 8 · rasgo aberto 6 (loop) · "
     "inversão 10 (o anel gira ao contrário e se fecha)", "anel 1.600 × 1.600 a 2×; soquetes 256 × 256"),
    ("CC52", "Arena: chão e plataformas nas quatro dobras", "para cada dobra (Hélix base, Verdâmia, Ferrumgrado, Nivária, Umbra): chão "
     "(tile repetível), plataforma suspensa de 200 px de jogo, borda de parede; mais a **costura** entre duas dobras (8 quadros, anda) "
     "e as peças de dobra: paredes de cogumelo, esteira (8, loop), prensa, estalactites, ilhas de teto, lâmpada",
     "tiles 512 × 256; plataformas 1.024 × 192; peças em células de 512 × 512 a 1.024 × 1.024"),
    ("CC53", "Poço da Máquina", "quatro trechos tileáveis na vertical (Verdâmia: paredes de cogumelo paralelas; Ferrumgrado: trilhos "
     "magnéticos no teto; Nivária: ganchos de gelo; Umbra: ilhas alternadas de chão e teto), as paredes do poço por dentro da máquina "
     "e a transição entre trechos", "trechos de 1.800 × 1.600 px a 2× (900 × 800 de jogo), repetíveis na vertical"),
    ("CC54", "Corredor do Hélix fraturado", "peças para montar o corredor de chegada: paredes e teto do Hélix com rachaduras roxas "
     "fortes, ilhas de Umbra flutuando **dentro** do laboratório (3 tamanhos), o Receptáculo com 4 fragmentos, a porta da Câmara",
     "células de 512 × 512 a 1.024 × 1.024"),
    ("CC55", "HUD da final: Seletor de Dobra, ciclo e barras", "roda de 5 ícones (humano, Lince, Autômato, Yeti, Espectro), cada um "
     "apagado, disponível e selecionado; o ciclo do Ato I (4 ícones em anel com setas); a barra de vida do Eco com 3 segmentos (um por "
     "ato) e o nome", "ícones 96 × 96; roda 384 × 384; barra 1.200 × 64"),
):
    L3.append(prod(id_, nome, UNIV_FINAL, PAL_FINAL, U5, {
        "arquivos": f"`{id_}_*.png` (um PNG por peça, nomes descritivos)",
        "finalidade": f"{nome} (Câmara Central, seção 7 do roteiro). Substitui o placeholder desenhado por código.",
        "escala": "medidas de jogo na UM05; entregue a 2× da escala de jogo",
        "orientacao": "lateral" if id_ != "CC55" else "frontal",
        "ancora": "linha de apoio e bordas de encaixe marcadas em cada peça",
        "quadros": q,
        "grade": fim,
        "fundo": ("opaco (é a camada de fundo), sem texto" if id_ == "CC50" else
                  "transparente (PNG RGBA), sem sombra projetada e sem texto" + (" (o jogo escreve os nomes)" if id_ == "CC55" else "")),
    }, prancha="UM05", cena=id_ in ("CC50", "CC52", "CC53", "CC54")))
L3.append(prod("CC60", "Daymon nas cenas da Câmara", UNIV_FINAL, PAL_FINAL, "a ficha oficial do Daymon e as folhas atuais (`arte_original/USADAS_NO_JOGO.md`)", {
    "arquivos": "`CC60_instalar.png`, `CC60_alavanca.png`, `CC60_agarrado.png`, `CC60_mao.png`, `CC60_monitor.png`",
    "finalidade": "as ações de Daymon (humano) nas cenas C7–C9: instalar um fragmento no soquete, puxar a alavanca de inversão, ser "
                  "agarrado, estender a mão, olhar o monitor no epílogo.",
    "escala": "D = 400 px, exatamente a ficha oficial",
    "ancora": "o apoio e o pivô do ombro **no mesmo lugar das folhas atuais** do Daymon (o braço armado continua separado onde ele "
              "aparece)",
    "quadros": "instalar 8 · alavanca 6 · agarrado 4 · estender a mão 6 · monitor 4",
    "grade": "a mesma célula das folhas atuais do Daymon (`arte_original/02_Daymon_com_bracos/`)",
}, prancha="UM05"))
for id_, nome, q in (
    ("CC70", "Quadros de história de Umbra", "três painéis: C2 (Daymon caindo no vazio e virando sombra), C4 (a sombra do Espectro se "
     "levanta do chão e vira o Eco, que arranca o fragmento), C5 (o Eco ferido sorri e entra numa fenda: \"nos vemos em casa\")"),
    ("CC71", "Quadros de história da Inversão", "cinco painéis: a tela dividida (Daymon na luz, o Eco no escuro, espelhados); as mãos "
     "se tocando; Verdâmia em paz; as fábricas do Deserto paradas; o céu de Nivária clareando (o quarto, Umbra quieta, é o último)"),
    ("CC72", "Epílogo e créditos", "três painéis: o Hélix em silêncio com a **primeira luz da manhã** do jogo entrando por uma rachadura "
     "do teto; Daymon diante do monitor de IRIS; o monitor com o \"quinto sinal\" (bolhas; sem mostrar Hidrópolis); mais o fundo dos "
     "créditos (a Máquina desligada, as quatro cores apagadas)"),
):
    L3.append(prod(id_, nome, UNIV_FINAL, PAL_FINAL, "UM00, UM03 e UM05 aprovadas", {
        "arquivos": f"`{id_}_painel_1.png` … (um PNG por painel)",
        "finalidade": "painéis estáticos das cenas, mostrados com movimento de câmera por código (como as cenas rápidas antes de cada "
                      "chefe, GDD pág. 2).",
        "escala": "personagens na mesma construção das fichas; enquadramento de cinema",
        "orientacao": "livre (é ilustração), mantendo o estilo do jogo",
        "ancora": "—",
        "quadros": q,
        "grade": "PNG de **1920 × 1080 px** por painel",
        "fundo": "opaco, sem texto (as falas são do jogo)",
        "conferir": "é o mesmo jogo: mesmo traço, mesmas cores e as mesmas proporções das fichas; nada de realismo nem de pintura "
                    "detalhada",
    }, prancha="UM05"))


# ================================================================= saída
def tabela(lst):
    linhas = ["| ID | Peça |", "|---|---|"]
    for b in lst:
        t = b.split("\n", 1)[0][3:]
        i, n = t.split(": ", 1)
        linhas.append(f"| {i} | {n} |")
    return "\n".join(linhas)


CAB1 = f"""# Pedido UM (lote 1): fichas e pranchas de Umbra e da final

**Lote 1: fichas de referência.** Fase 4 (Umbra) e final (Câmara Central), [roteiro]({ROTEIRO}).
**Estado:** UM00 a UM05 **APROVADAS** (01/12/2026). Este lote está completo: os pedidos seguintes estão no lote 2 (Umbra) e no lote 3 (final). (Decisões D09–D14 tomadas em 30/11/2026.)
**Para:** diretor de arte · **De:** Claude (desenvolvimento) · {DATA}
**Diretrizes obrigatórias:** DA-01, DA-02, DA-03 e DA-04, que prevalecem sobre este pedido.

Nada a mandar daqui: as seis fichas estão aprovadas e ficam como registro.

As folhas de produção (lotes 2 e 3) usam as âncoras, cotas e cores **medidas** nestas fichas.

Gerado por `tools/gen_pedidos_umbra_final.py`: para mudar um pedido, mude o script e rode de novo.

"""
CAB2 = f"""# Pedido UM (lote 2): produção de Umbra

**Lote 2: folhas de produção.** Fase 4, Umbra ([roteiro]({ROTEIRO})).
**Estado:** **ABERTO** (fichas UM00 a UM05 aprovadas em 01/12/2026). A ordem está logo abaixo. Cada pedido diz qual ficha usa.
**Para:** diretor de arte · **De:** Claude (desenvolvimento) · {DATA}

A fase já roda com **placeholders** desenhados por código (menu → "Prévia: Umbra"): compare cada entrega com o que está no jogo. Ordem sugerida: **cenário primeiro** (UM55 → UM50 → UM51 → UM53 → UM52 → UM54 → UM56 → UM57 → UM58 → UM59), depois o Espectro (UM10 → UM11 → UM12 → UM14 → UM13), as superfícies especiais (UM60 → UM61 → UM62 → UM63), os inimigos (UM30 → UM31 → UM32), os objetos (UM70 → UM71 → UM72) e o glifo (UM90). **Os pedidos de cenário seguem a DA-03** e cada entrega traz a prancha de cena ao lado do Laboratório e de Verdâmia.

Cada bloco é um prompt completo. Copie **um por vez** e mande o seguinte só depois de aprovar o anterior.

"""
CAB3 = f"""# Pedido EC/CC (lote 3): o Eco e a Câmara Central

**Lote 3: a final.** ([roteiro]({ROTEIRO}), seções 7–9.)
**Estado:** **ABERTO** (UM03 e UM05 aprovadas em 01/12/2026). Ordem sugerida: **EC100 → EC101–EC104 → EC105 → EC106 → CC50–CC55 → CC60 → EC107 → CC70–CC72**. As folhas EC101–EC104 usam a grade das folhas de cada forma de Daymon, e a EC104 usa a UM10: mande a EC104 depois da UM10 aprovada.
**Para:** diretor de arte · **De:** Claude (desenvolvimento) · {DATA}

Ordem sugerida: **CC50 → CC51 → CC52 → CC54 → CC53 → EC100 → EC106 → EC101 → EC102 → EC103 → EC104 → EC105 → EC107 → CC55 → CC60 → CC70 → CC71 → CC72**. As formas do Eco (EC101–EC104) usam **a mesma grade das formas de Daymon**, para o jogo trocar a forma sem mexer no rig.

Cada bloco é um prompt completo. Copie **um por vez** e mande o seguinte só depois de aprovar o anterior.

"""

if __name__ == "__main__":
    PED.mkdir(parents=True, exist_ok=True)
    for nome, cab, lst in (("UM_lote1_fichas.md", CAB1, L1), ("UM_lote2_producao.md", CAB2, L2), ("EC_lote3_final.md", CAB3, L3)):
        blocos = []
        for b in lst:
            bid = b.split("\n", 1)[0][3:].split(":", 1)[0]
            if bid in APROVADAS:
                blocos.append(f"## {bid}: APROVADA em {APROVADAS[bid]}\n\nEntregue em `colaboracao/entregas/{bid}/`. Não mande de novo; "
                              "os pedidos abaixo usam o que ela definiu.\n\n---\n")
            else:
                blocos.append(b)
        texto = cab + tabela(lst) + "\n\n---\n\n" + "\n".join(blocos)
        (PED / nome).write_text(texto.rstrip() + "\n", encoding="utf-8")
        print(f"{nome}: {len(lst)} pedidos")
