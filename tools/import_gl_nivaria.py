"""Leva as entregas GL de Nivária (colaboracao/entregas/GL2, GL3, GL5–GL8) para o jogo.

Tudo sai em assets/nivaria/gl/, nos formatos que os scripts leem (as entregas ficam intactas):
  yeti.png            Yeti: uma animação por linha, células de 380×250 com os pés em (190, 240)
                      linhas: idle 6 · turn 4 · run 8 · jump 4 · fall 4 · snowball 6 · spin_kick 8 ·
                      ground_pound 6 · wall 4 · hurt 4 · death 8
  morcego.png         6×3 células de 380×260, centro em (190, 130): voo, mergulho, morte (olhando para a direita)
  tartaruga.png       12×2 células de 300×180, pés em (150, 168): 0–5 anda, 6 parada, 7 recolhendo, 8 casco,
                      9 arranque, 10–11 deslizando; linha 1 = linha 0 espelhada
  tartaruga_morte.png 6 células de 300×260, pés em (150, 248)
  gelinho.png         6×3 células de 300×240, pés em (150, 228): parado, sopro, morte
  fx_*.png            efeitos (GL8) em tira, células de 192×256 com o centro no meio
  chao_neve.png, chao_gelo.png, pontas.png, subsolo.png, plat_gelo.png   terreno (GL6)
  ceu.png, montanhas.png, colinas.png, neve_frente.png, caverna.png      fundos (GL7)
  props/*.png         objetos soltos (GL5), recortados
Rodar:  python tools/import_gl_nivaria.py
"""
import json
import os
import sys

import numpy as np
from scipy import ndimage as nd

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from gl_limpa import RAIZ, abre, caixa, celulas, cola, limpa, reduz, salva  # noqa: E402

OUT = os.path.join(RAIZ, "assets", "nivaria", "gl")


def _sem_beira(c, margem=14):
    """Tira restos das células vizinhas grudados na borda esquerda/direita."""
    rot, n = nd.label(c[..., 3] > 8, structure=np.ones((3, 3)))
    for i in range(1, n + 1):
        xs = np.nonzero((rot == i).any(0))[0]
        if xs.max() < margem or xs.min() > c.shape[1] - margem:
            c[..., 3][rot == i] = 0
    return c


def quadros(nome, n, **kw):
    return [_sem_beira(c) for c in celulas(nome, n, **kw)]


def centro_x(c):
    """Centro de massa horizontal: não pula quando um braço ou perna estica."""
    a = c[..., 3]
    return (a.sum(0) * np.arange(a.shape[1])).sum() / max(a.sum(), 1)


def monta(linhas, k, cel, pe, centro=False):
    """Uma linha da folha por animação. pe = ponto da célula onde ficam os pés (ou o centro, se centro=True)."""
    cw, ch = cel
    cols = max(len(l) for l in linhas)
    f = np.zeros((ch * len(linhas), cw * cols, 4))
    for r, quad in enumerate(linhas):
        for i, c in enumerate(quad):
            x0, y0, x1, y1 = caixa(c)
            p = reduz(c[y0:y1, x0:x1], ((x1 - x0) * k, (y1 - y0) * k))
            cx = (centro_x(c[y0:y1, x0:x1])) * k
            if centro:
                y = pe[1] - p.shape[0] // 2
                cx = p.shape[1] / 2
            else:
                y = pe[1] - p.shape[0]
            cola(f, p, i * cw + int(round(pe[0] - cx)), r * ch + y)
    return f


FORTE = {"halo": (95, 50)}       # halo escuro forte (mortes dos inimigos)
FUMACA = {"fumaca": True}        # inimigos do GL3: nuvem escura pintada em volta (gl_limpa.tira_fumaca)
SEM_FUMACA = {"halo": (150, 30), "corte": 150}   # dano e morte do Yeti: a fumaça em volta some toda


def yeti():
    k = 190 / 360
    nomes = [("idle", 6, {}), ("turn", 4, {}), ("run", 8, {}), ("jump", 4, {"corte": 110}), ("fall", 4, {}),
             ("snowball", 6, {}), ("spin_kick", 8, {}), ("ground_pound", 6, {}), ("wall", 4, {}),
             ("hurt", 4, SEM_FUMACA), ("death", 8, SEM_FUMACA)]
    salva(monta([quadros("GL2_yeti_" + n, q, **kw) for n, q, kw in nomes], k, (380, 250), (190, 240)),
          os.path.join(OUT, "yeti.png"))


def morcego():
    k = 0.58
    linhas = [quadros("GL3_morcego_fly", 6, **FUMACA), quadros("GL3_morcego_dive", 6, **FUMACA), quadros("GL3_morcego_death", 6, **FORTE, **FUMACA)]
    f = monta(linhas, k, (380, 260), (190, 130), centro=True)
    salva(f, os.path.join(OUT, "morcego.png"))
    salva(f[520:780], os.path.join(OUT, "morcego_morte.png"))


def tartaruga():
    k = 0.6
    anda = quadros("GL3_tartaruga_walk", 6, **FUMACA)
    esc = quadros("GL3_tartaruga_shield", 3, **FUMACA)
    linha = anda + [anda[0], esc[1], esc[2], esc[2], esc[2], esc[2]]
    f = monta([linha], k, (300, 180), (150, 168))
    # linha 1: cada quadro espelhado no lugar
    g = np.concatenate([f[:, i * 300:(i + 1) * 300][:, ::-1] for i in range(12)], 1)
    salva(np.concatenate([f, g], 0), os.path.join(OUT, "tartaruga.png"))
    salva(monta([quadros("GL3_tartaruga_death", 6, **FORTE, **FUMACA)], k, (300, 260), (150, 248)), os.path.join(OUT, "tartaruga_morte.png"))


def gelinho():
    k = 0.42
    linhas = [quadros("GL3_gelinho_idle", 6, fumaca=195, **SEM_FUMACA), quadros("GL3_gelinho_attack", 6, fumaca=195, **SEM_FUMACA), quadros("GL3_gelinho_death", 6, **FORTE, **FUMACA)]
    f = monta(linhas, k, (300, 240), (150, 228))
    salva(f, os.path.join(OUT, "gelinho.png"))
    salva(f[480:720], os.path.join(OUT, "gelinho_morte.png"))


FX = {"bola_impacto": 6, "chute_arco": 4, "clarao": 6, "congelar": 6, "estacas": 6, "estacas_aviso": 4,
      "lasca": 6, "neve_impacto": 6, "pancada": 6, "sopro": 6}


def efeitos():
    for nome, n in FX.items():
        cs = celulas("GL8_fx_" + nome, n, fx=True)
        tira = np.concatenate([reduz(c, (192, 256)) for c in cs], 1)
        salva(tira, os.path.join(OUT, "fx_" + nome + ".png"))


def _emenda(f, fusao):
    """Junta as duas pontas da faixa para ela se repetir sem costura."""
    f = f.copy()
    t = np.linspace(0, 1, fusao)[None, :, None]
    f[:, :fusao] = f[:, :fusao] * t + f[:, -fusao:] * (1 - t)
    return f[:, :-fusao]


def _so_claro(f, lum_min):
    """Só a neve/gelo claro do alto (a rocha embaixo vem do sombreador), com borda macia."""
    lum = f[..., :3] @ np.array([0.3, 0.5, 0.2])
    claro = (lum > lum_min) & (f[..., 3] > 100)
    rot, _ = nd.label(claro)
    if rot.max() == 0:
        return f
    claro = nd.binary_fill_holes(rot == np.bincount(rot[rot > 0]).argmax())
    m = nd.gaussian_filter(nd.binary_dilation(claro, iterations=3).astype(float), 1.5)
    f = f.copy()
    f[..., 3] *= m
    return f


def _seamless(img):
    """Textura que se repete nos dois sentidos: mistura com a cópia deslocada pela metade."""
    out = img.copy()
    for eixo in (1, 0):
        n = out.shape[eixo]
        t = 1 - np.abs(np.linspace(-1, 1, n))
        t = np.clip(t * 2.2, 0, 1)
        t = t[None, :, None] if eixo == 1 else t[:, None, None]
        out = out * t + np.roll(out, n // 2, eixo) * (1 - t)
    return out


# faixas: (entrega, primeira linha, última linha, escala, brilho mínimo, fusão)
FAIXAS = {"chao_neve": ("GL6_chao_neve", 434, 740, 0.36, 135, 140),
          "chao_gelo": ("GL6_chao_gelo", 348, 600, 0.42, 120, 160)}


def terreno():
    faixas = {}
    for nome, (ent, y0, y1, k, lum, fus) in FAIXAS.items():
        f = _so_claro(abre(ent)[y0:y1], lum)
        f = _emenda(f, fus)
        f = reduz(f, (f.shape[1] * k, f.shape[0] * k))
        faixas[nome] = f
        salva(f, os.path.join(OUT, nome + ".png"))
    # beirais (78×102 por célula): neve das peças de canto; gelo arredondando a ponta da própria faixa
    _, y0, y1, k, lum, _ = FAIXAS["chao_neve"]
    alto = int(102 / k)
    larg = int(78 / k)
    esq = _so_claro(abre("GL6_canto_esquerdo")[346:346 + alto], lum)
    x0 = caixa(esq, 60)[0] - 12
    esq = esq[:, x0:x0 + larg]
    dir_ = _so_claro(abre("GL6_canto_direito")[346:346 + alto], lum)
    x1 = caixa(dir_, 60)[2] + 12
    dir_ = dir_[:, x1 - larg:x1]
    pontas = np.zeros((204, 156, 4))
    for lado, p in ((0, esq), (1, dir_)):
        p = reduz(p, (78, 102))
        h = np.linspace(0, 1, 78) if lado else np.linspace(1, 0, 78)
        p[..., 3] *= np.clip(h * 2.4, 0, 1)[None, :]
        pontas[0:102, lado * 78:(lado + 1) * 78] = p
    g = faixas["chao_gelo"]
    for lado in (0, 1):
        p = np.zeros((102, 78, 4))
        tira = g[:102, :62] if lado == 0 else g[:102, -62:]
        cola(p, tira, 16 if lado == 0 else 0, 0)
        # ponta arredondada do lado de fora, sumindo para dentro
        yy, xx = np.mgrid[0:102, 0:78]
        bx = 16 if lado == 0 else 62
        r = np.hypot((xx - (bx + (14 if lado == 0 else -14))) / 16.0, (yy - 20) / 40.0)
        fora = (xx < bx + 14) if lado == 0 else (xx > bx - 14)
        p[..., 3] *= np.where(fora, np.clip((1.15 - r) * 4, 0, 1), 1)
        h = np.linspace(0, 1, 78) if lado else np.linspace(1, 0, 78)
        p[..., 3] *= np.clip(h * 2.4, 0, 1)[None, :]
        pontas[102:, lado * 78:(lado + 1) * 78] = p
    salva(pontas, os.path.join(OUT, "pontas.png"))
    # rocha do miolo do terreno (azul), repetindo nos dois sentidos
    s = abre("GL6_subsolo")
    s = reduz(s, (564, 564))
    s = _seamless(s)
    s[..., 3] = 255
    salva(s, os.path.join(OUT, "subsolo.png"))
    # plataforma de gelo flutuante: recortada justa
    p = limpa(abre("GL6_plataforma_gelo"), halo=(0, 1))
    x0, y0, x1, y1 = caixa(p, 30)
    p = reduz(p[y0:y1, x0:x1], ((x1 - x0) * 0.5, (y1 - y0) * 0.5))
    salva(p, os.path.join(OUT, "plat_gelo.png"))


def fundos():
    # céu, cordilheira e colinas numa pintura só (a camada distante da fase, como o Cenário 1)
    ceu = abre("GL7_ceu")
    for nome in ("GL7_bg_distante", "GL7_bg_intermediario"):
        cola(ceu, abre(nome), 0, 0)
    ceu[..., 3] = 255
    salva(ceu, os.path.join(OUT, "fundo.png"))
    c = abre("GL7_fundo_caverna")
    c[..., 3] = 255
    salva(c, os.path.join(OUT, "caverna.png"))
    f = limpa(abre("GL7_fg_neve"), corte=20, cheio=120, halo=(0, 1))
    x0, y0, x1, y1 = caixa(f, 10)
    salva(reduz(f[y0:y1], (f.shape[1] * 0.5, (y1 - y0) * 0.5)), os.path.join(OUT, "neve_frente.png"))


OBJETOS = ["arco_gelo", "barreira_arena", "braseiro", "checkpoint", "cristal_grande", "estalactites", "fragmento",
           "pedra_neve", "pinheiro", "ponte_corda", "ruina_estacao", "tronco_plataforma"]


def objetos():
    meta = {}
    for nome in OBJETOS:
        img = abre("GL5_" + nome)
        img = limpa(img, corte=135 if nome == "estalactites" else 30, cheio=200, minimo=0.002, halo=(0, 1))
        x0, y0, x1, y1 = caixa(img, 20)
        img = img[y0:y1, x0:x1]
        k = min(1.0, 640 / max(img.shape[:2]))
        img = reduz(img, (img.shape[1] * k, img.shape[0] * k))
        salva(img, os.path.join(OUT, "props", nome + ".png"))
        meta[nome] = [img.shape[1], img.shape[0]]
    with open(os.path.join(OUT, "props", "tamanhos.json"), "w") as f:
        json.dump(meta, f, indent=1)


def cachoeira():
    """GL20: boca e meio da cortina lado a lado em células de 1200 px, a cortina entre x=330 e 946 (niv_cachoeira.gd)."""
    img = abre("GL20_cachoeira")
    img[..., 3] = np.where(img[..., 3] < 20, 0, img[..., 3])
    sai = np.zeros((820, 2400, 4))
    for i, (x0, x1) in enumerate(((0, 768), (768, 1536))):
        metade = img[:, x0:x1]
        cols = np.nonzero(metade[500, :, 3] > 128)[0]
        a, b = cols.min(), cols.max() + 1
        k = 616 / (b - a)
        p = reduz(metade, (metade.shape[1] * k, metade.shape[0] * k))
        dx = int(round(330 - a * k))
        if i == 0:
            p = p[:680]
            p[..., 3] *= np.clip((680 - np.arange(680))[:, None] / 120, 0, 1)
        else:
            y0 = (p.shape[0] - 820) // 2
            p = p[y0:y0 + 820]
            v = np.arange(820)[:, None]
            p[..., 3] *= np.clip((820 - v) / 120, 0, 1) * np.clip(v / 120, 0, 1)
        cola(sai, p, 1200 * i + dx, 0)
    salva(sai, os.path.join(OUT, "cachoeira.png"))


def _recorta(img, limiar=20):
    img = img.copy()
    img[..., 3] = np.where(img[..., 3] < limiar, 0, img[..., 3])
    x0, y0, x1, y1 = caixa(img, limiar)
    return img[y0:y1, x0:x1]


def _vinheta(img, borda):
    """Fundo opaco que se apaga nas bordas (para não aparecer o retângulo)."""
    h, w = img.shape[:2]
    y = np.minimum(np.arange(h), h - 1 - np.arange(h))[:, None] / borda
    x = np.minimum(np.arange(w), w - 1 - np.arange(w))[None, :] / borda
    img = img.copy()
    img[..., 3] = 255 * np.clip(np.minimum(x, y), 0, 1) ** 1.5
    return img


def _pecas(img, limiar=20):
    """Peças soltas de uma folha sem grade, da esquerda para a direita e de cima para baixo."""
    rot, n = nd.label(img[..., 3] > limiar, structure=np.ones((3, 3)))
    out = []
    for i, sl in enumerate(nd.find_objects(rot)):
        if (sl[0].stop - sl[0].start) * (sl[1].stop - sl[1].start) < 4000:
            continue
        p = img[sl].copy()
        p[..., 3] = np.where(rot[sl] == i + 1, p[..., 3], 0)
        out.append((sl[0].start, sl[1].start, p))
    return out


def lote3():
    """GL21–GL33: gruta, cristais, plataformas, bolas, Yeti congelado, gigante, poço e arena."""
    meta = {}
    # GL21 / GL41 / GL32: pinturas de fundo
    g = abre("GL21_gruta_fundo"); g[..., 3] = 255
    salva(g, os.path.join(OUT, "gruta.png"))
    s = reduz(abre("GL41_cranio_interior"), (1250, 833))      # GL41: o oco da cabeça (antes, GL29 com costelas)
    salva(_vinheta(s, 150), os.path.join(OUT, "gigante_cranio.png"))
    p = abre("GL32_fundo_poco"); p[..., 3] = 255
    salva(reduz(p, (768, 1152)), os.path.join(OUT, "fundo_poco.png"))

    # GL22: oito cristais lado a lado, mesma escala (o mais alto fica com 240 px)
    cs = [_recorta(c) for c in celulas("GL22_cristais_variados", 8, halo=(0, 1), minimo=0.002)]
    k = 240 / max(c.shape[0] for c in cs)
    cs = [reduz(c, (c.shape[1] * k, c.shape[0] * k)) for c in cs]
    folha = np.zeros((max(c.shape[0] for c in cs), sum(c.shape[1] + 4 for c in cs), 4))
    x, rects = 0, []
    for c in cs:
        cola(folha, c, x, 0)
        rects.append([x, 0, c.shape[1], c.shape[0]])
        x += c.shape[1] + 4
    salva(folha, os.path.join(OUT, "cristais.png"))
    meta["cristais"] = rects

    # GL23: plataformas de cristal (pequena, roxa, pilar, larga); "topo" = onde fica a neve que se pisa, em fração
    nomes = {(0, 0): "plat_pequena", (0, 1): "plat_cristal", (1, 0): "plat_pilar", (1, 1): "plat_larga"}
    for y0, x0, pc in _pecas(abre("GL23_plataformas_cristal")):
        nome = nomes[(int(y0 > 380), int(x0 > 600))]
        pc = _recorta(pc)
        a = pc[..., 3] > 128
        w = pc.shape[1]
        topo = np.median([np.argmax(a[:, c]) for c in range(int(w * 0.2), int(w * 0.8))])
        kk = min(1.0, 400 / w)
        salva(reduz(pc, (w * kk, pc.shape[0] * kk)), os.path.join(OUT, nome + ".png"))
        meta[nome] = round(float(topo / pc.shape[0]), 3)

    # GL24: bolas (pequena, grande) e o estouro em tira
    folha = abre("GL24_bolas_neve")
    bolas = sorted(_pecas(folha[:512]), key=lambda t: t[1])      # pequena, pequena, grande, grande rachada
    for i, nome in ((1, "bola_p"), (2, "bola_g")):
        c = _recorta(bolas[i][2])
        kk = 160 / max(c.shape[:2])
        salva(reduz(c, (c.shape[1] * kk, c.shape[0] * kk)), os.path.join(OUT, nome + ".png"))
    b = celulas("GL24_bolas_neve", 8, halo=(0, 1), minimo=0.002)
    salva(np.concatenate([reduz(_sem_beira(c), (192, 256)) for c in b[4:]], 1), os.path.join(OUT, "fx_bola.png"))


    # GL26: Yeti congelado, 8 quadros de 380×300 com os pés em (190, 290), mesmo tamanho do yeti.png
    q = quadros("GL26_yeti_congelado", 8, halo=(0, 1))
    x0, y0, x1, y1 = caixa(q[0])
    salva(monta([q], 190 / (y1 - y0), (380, 300), (190, 290)), os.path.join(OUT, "yeti_congelado.png"))

    # GL33: tela inteira (as posições no jogo são medidas nela); o resto recortado
    # (a cabeça do gigante, GL38, sai de tools/encaixa_cabeca.py, que também acerta o polígono)
    img = abre("GL33_arena")
    img[..., 3] = np.where(img[..., 3] < 20, 0, img[..., 3])
    salva(img, os.path.join(OUT, "gigante_arena.png"))
    for ent, nome, larg in (("GL28_gigante_mao", "gigante_mao", 760), ("GL39_cerebro_congelado", "gigante_cerebro", 480),
                            ("GL31_braco_poco", "gigante_braco", 560)):
        img = _recorta(abre(ent))
        kk = larg / img.shape[1]
        img = reduz(img, (larg, img.shape[0] * kk))
        if nome == "gigante_braco":
            # o pulso, cortado reto na arte, some no escuro do fundo do poço
            img[..., 3] *= np.clip((img.shape[0] - np.arange(img.shape[0])) / 260, 0, 1)[:, None]
        salva(img, os.path.join(OUT, nome + ".png"))
        meta[nome] = [img.shape[1], img.shape[0]]
    print(json.dumps(meta))
    with open(os.path.join(OUT, "lote3.json"), "w") as f:
        json.dump(meta, f, indent=1)


def gelo_estalactite():
    """GL34: gelo fino do lago (inteiro, rachado, quebrado), GL35: estalactites que caem e o estilhaço em tira."""
    meta = {}
    img = abre("GL34_gelo_fino")
    img[..., 3] = np.where(img[..., 3] < 20, 0, img[..., 3])
    faixas = [img[i * 341:(i + 1) * 341] for i in range(3)]
    xs = [caixa(f, 20) for f in faixas]
    x0, x1 = min(c[0] for c in xs), max(c[2] for c in xs)
    linhas = [f[c[1]:c[3], x0:x1] for f, c in zip(faixas, xs)]
    h = max(l.shape[0] for l in linhas)
    folha = np.zeros((h * 3, x1 - x0, 4))
    for i, l in enumerate(linhas):
        folha[i * h:i * h + l.shape[0]] = l
    a = linhas[0][..., 3] > 128
    placa = np.median([np.argmin(a[:, c]) if not a[:, c].all() else a.shape[0] for c in range(a.shape[1]) if a[0, c] or a[1, c]])
    salva(folha, os.path.join(OUT, "gelo_fino.png"))
    meta["gelo_fino"] = {"linha": int(h), "placa": float(placa)}

    cs = celulas("GL35_estalactites", 8, fumaca=205, halo=(150, 30), corte=120, minimo=0.002)
    pecas, rects, x = [], [], 0
    for c in cs[:4]:
        c = _recorta(c)
        kk = 300 / c.shape[0]
        c = reduz(c, (c.shape[1] * kk, 300))
        pecas.append(c)
        rects.append([x, 0, c.shape[1], c.shape[0]])
        x += c.shape[1] + 4
    tira = np.zeros((300, x, 4))
    for c, r in zip(pecas, rects):
        cola(tira, c, r[0], 0)
    salva(tira, os.path.join(OUT, "estalactites_gl.png"))
    meta["estalactites"] = rects
    salva(np.concatenate([reduz(_sem_beira(c), (192, 256)) for c in cs[4:]], 1), os.path.join(OUT, "fx_estalactite.png"))
    print(json.dumps(meta))


def pele_gigante():
    """GL36: pele de pedra facetada do gigante (textura contínua, 1024×1024), puxada para o cinza-azul da cabeça (GL27)."""
    img = abre("GL36_pele_gigante")[..., :3]
    h, w = img.shape[:2]
    # repete 3×3 antes de reduzir, para a borda continuar emendando
    grande = np.tile(img, (3, 3, 1))
    grande = np.concatenate([grande, np.full(grande.shape[:2] + (1,), 255.0)], -1)
    peq = reduz(grande, (3072, 3072))[1024:2048, 1024:2048]
    cor = np.array([83.0, 97.0, 134.0]) / np.median(img.reshape(-1, 3), 0)
    peq[..., :3] *= 1.0 + (cor - 1.0) * 0.8
    salva(peq, os.path.join(OUT, "pele_gigante.png"))


def nevoa():
    """GL37: fiapos de névoa em fundo preto. A luz vira o alfa; a cor fica clara e o jogo tinge."""
    img = abre("GL37_nevoa_terror")[..., :3]
    lum = img.max(-1)
    a = np.clip((lum - 12.0) / (np.percentile(lum, 99.5) - 12.0), 0, 1) ** 0.75 * 255
    h, w = lum.shape
    tira, x = [], 0
    for j in range(2):
        for i in range(3):
            c = np.zeros((h // 2, w // 3, 4))
            c[..., :3] = 235
            c[..., 3] = a[j * h // 2:(j + 1) * h // 2, i * w // 3:(i + 1) * w // 3]
            # some antes da borda da célula: nada de corte reto
            yy, xx = np.mgrid[0:c.shape[0], 0:c.shape[1]]
            borda = np.minimum.reduce([yy, xx, c.shape[0] - 1 - yy, c.shape[1] - 1 - xx]) / 40.0
            c[..., 3] *= np.clip(borda, 0, 1)
            tira.append(reduz(c, (384, 384)))
    salva(np.concatenate(tira, 1), os.path.join(OUT, "nevoa.png"))


def nevasca():
    """Riscos de neve soprada, retos: 6 células de 384×96 (o risco no meio da altura, a ponta na direita).

    Feitos aqui mesmo (os rastros ondulados do GL40 pareciam outra coisa): um traço fino que afina nas
    duas pontas, mais claro e mais grosso perto da ponta da frente, com um grão de neve ao longo dele.
    """
    rng = np.random.default_rng(40)
    tira = np.zeros((96, 384 * 6, 4))
    y, x = np.mgrid[0:96, 0:384].astype(float)
    for n in range(6):
        comp = rng.uniform(0.55, 1.0) * 380          # comprimento do traço dentro da célula
        x0 = 382 - comp
        u = np.clip((x - x0) / comp, 0, 1)           # 0 na cauda, 1 na ponta
        dentro = (x >= x0) & (x <= 382)
        grosso = 1.6 + 3.2 * u ** 1.6 * rng.uniform(0.8, 1.2)
        perfil = np.exp(-((y - 48) / grosso) ** 2)
        # afina nas pontas: a cauda some devagar, a ponta da frente fecha rápido
        ponta = np.clip(u / 0.85, 0, 1) ** 1.3 * np.clip((1 - u) / 0.06, 0, 1)
        # grão: falhas e brilhos pequenos ao longo do traço, como neve fina
        grao = np.interp(x[0], np.arange(0, 400, 6), rng.uniform(0.65, 1.0, 400 // 6 + 1))[None, :]
        a = perfil * ponta * grao * dentro * 255
        c = np.zeros((96, 384, 4))
        c[..., 0], c[..., 1], c[..., 2] = 225, 238, 255
        c[..., 3] = a
        tira[:, n * 384:(n + 1) * 384] = c
    salva(tira, os.path.join(OUT, "nevasca.png"))

if __name__ == "__main__":
    partes = sys.argv[1:] or ["yeti", "morcego", "tartaruga", "gelinho", "efeitos", "terreno", "fundos", "objetos", "cachoeira", "lote3", "gelo_estalactite", "pele_gigante", "nevoa", "nevasca"]
    for p in partes:
        globals()[p]()
