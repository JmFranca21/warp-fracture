"""Prepara os pisos, cristais, estalactites e a cachoeira de Nivária a partir da arte em assets/nivaria/piso.

Saída em assets/nivaria/props (o jogo desenha tudo pela metade, menos a cachoeira):
  chao_neve / chao_caverna / chao_gelo .png  faixa que se repete na horizontal: neve sobre terra, neve sobre rocha
                                             azul e gelo escorregadio
  terra / terra_azul .png  o miolo do terreno, repete nos dois sentidos
  pontas.png        beirais das pontas: uma linha por piso, esquerda e direita
  cristais.png, estalactites.png  folhas; os recortes saem impressos para colar no código
  cachoeira.png     boca e meio (repete na vertical), lado a lado
Rodar:  python tools/import_piso.py
"""
import glob
import os

import numpy as np
from PIL import Image

BASE = os.path.join(os.path.dirname(__file__), "..", "assets", "nivaria")
OUT = os.path.join(BASE, "props")
K = 0.6
LARG = 1000                 # largura da faixa (500 px no jogo)
X0, X1, FUSAO = 190, 1980, 130
TOPO = 220                  # linha da arte onde a faixa começa

CRISTAIS = [(64, 26, 472, 410), (519, 19, 1014, 417), (1494, 75, 1827, 417), (45, 446, 241, 686), (1063, 481, 1343, 682),
            (1376, 519, 1514, 680), (1062, 50, 1444, 417), (1873, 135, 2133, 417), (1654, 515, 1828, 679), (1852, 515, 2134, 677)]
ESTALACTITES = [(71, 36, 690, 438), (729, 51, 1098, 396), (1142, 56, 1467, 389), (1506, 61, 1725, 378), (1764, 64, 1948, 314),
                (1989, 69, 2112, 265), (513, 450, 805, 695), (848, 466, 1036, 680), (1080, 461, 1270, 669)]


def abre(nome):
    return np.array(Image.open(glob.glob(os.path.join(BASE, "piso", "*", nome))[0]).convert("RGBA")).astype(float)


def azula(img):
    """Troca a terra marrom pela rocha azul da plataforma de gelo; a neve fica como está."""
    r, g, b = img[..., 0], img[..., 1], img[..., 2]
    lum = (r + g + b) / 3
    m = np.clip((r - b + 6) / 12, 0, 1) * np.clip((190 - lum) / 40, 0, 1)
    t = np.clip(lum / 130, 0, 1)
    azul = np.stack([8 + 62 * t, 20 + 130 * t, 42 + 160 * t], -1)
    out = img.copy()
    out[..., :3] = img[..., :3] * (1 - m[..., None]) + azul * m[..., None]
    return out


def emenda(img):
    """Junta as duas pontas para a faixa se repetir sem costura."""
    f = img[:, X0:X1].copy()
    t = np.linspace(0, 1, FUSAO)[None, :, None]
    f[:, :FUSAO] = f[:, :FUSAO] * t + f[:, -FUSAO:] * (1 - t)
    return f[:, :-FUSAO]


def reduz(img, tam=None):
    """Reduz com alfa pré-multiplicado, para não criar contorno escuro."""
    a = img[..., 3:] / 255
    p = np.concatenate([img[..., :3] * a, img[..., 3:]], -1).clip(0, 255)
    tam = tam or (round(img.shape[1] * K), round(img.shape[0] * K))
    q = np.stack([np.array(Image.fromarray(p[..., c].astype(np.float32)).resize(tam, Image.LANCZOS)) for c in range(4)], -1)
    al = np.maximum(q[..., 3:] / 255, 1 / 255)
    return np.concatenate([q[..., :3] / al, q[..., 3:]], -1).clip(0, 255)


def salva(img, nome):
    Image.fromarray(img.clip(0, 255).astype(np.uint8)).save(os.path.join(OUT, nome))


def folha(img, caixas, nome, some=0.0):
    recs, x = [], 0
    pecas = []
    for x0, y0, x1, y1 in caixas:
        p = img[y0 - 3:y1 + 3, x0 - 3:x1 + 3].copy()
        p[..., 3][p[..., 3] < 60] = 0
        if some:
            # o alto (a neve) some aos poucos: a estalactite sai direto da rocha
            t = np.linspace(0, 1, len(p))[:, None]
            p[..., 3] *= np.clip((t - some) / 0.12, 0, 1)
        p = reduz(p)
        pecas.append(p)
        recs.append((x, 0, p.shape[1], p.shape[0]))
        x += p.shape[1] + 4
    f = np.zeros((max(p.shape[0] for p in pecas), x, 4))
    for p, r in zip(pecas, recs):
        f[:p.shape[0], r[0]:r[0] + p.shape[1]] = p
    salva(f, nome)
    print(nome, ", ".join("Rect2(%d, %d, %d, %d)" % r for r in recs))


def main():
    solo = abre("Camada*.png")
    neve = abre("Plataforma de Neve*.png")
    gelo = abre("Plataforma de Gelo*.png")
    pontas = []
    for nome, img, terra in [("chao_neve", neve, solo), ("chao_caverna", azula(neve), azula(solo)), ("chao_gelo", gelo, azula(solo))]:
        alt, fim, fus = 590, 462, 40
        f = np.zeros((alt, img.shape[1], 4))
        f[:fim - TOPO] = img[TOPO:fim]
        desl = 310 - (fim - fus - TOPO)        # a terra entra já abaixo da faixa clara do topo
        for y in range(fim - fus - TOPO, alt):
            s = terra[min(y + desl, 672)]
            t = min(1.0, (y - (fim - fus - TOPO)) / fus)
            f[y] = f[y] * (1 - t) + s * t if y < fim - TOPO else s
        salva(reduz(emenda(f), (LARG, round(alt * K))), nome + ".png")
        # beirais: só a neve ou o gelo das pontas, sumindo para dentro
        par = []
        for lado in (0, 1):
            x = 130 if lado == 0 else 2045 - 130
            p = img[TOPO:TOPO + 170, x:x + 130].copy()
            h = np.linspace(0, 1, 130) if lado else np.linspace(1, 0, 130)
            v = np.linspace(1, 0, 170)
            p[..., 3] *= np.clip(h * 2.2, 0, 1)[None, :] * np.clip(v * 4, 0, 1)[:, None]
            escuro = p[..., :3].mean(-1) < 95
            p[..., 3][escuro] = 0
            par.append(p)
        pontas.append(np.concatenate(par, 1))
    salva(reduz(np.concatenate(pontas, 0)), "pontas.png")
    folha(abre("Cartela*.png"), CRISTAIS, "cristais.png")
    folha(abre("Sprite*.png"), ESTALACTITES, "estalactites.png", 0.22)

    # cachoeira: a boca vem da cortina avulsa da prancha e o meio da cortina grande, sem cristais nem neve em volta
    c = abre("Cachoeira*.png")
    c[..., 3] = np.clip((c[..., 3] - 14) * 255 / 241, 0, 255)
    W, F = 600, 60
    sai = np.zeros((410, W * 2, 4))
    boca = reduz(c[258:560, 705:1089].copy(), (432, 340))
    boca[..., 3] *= np.clip((340 - np.arange(340))[:, None] / F, 0, 1)
    sai[:340, 319 - 219:319 - 219 + 432] = boca
    meio = c[390:800, 250:558].copy()
    v = np.arange(410)[:, None]
    meio[..., 3] *= np.clip((410 - v) / F, 0, 1) * np.clip(v / F, 0, 1)
    sai[:, W + 165:W + 473] = meio
    salva(sai, "cachoeira.png")

    # terra que enche o resto do terreno: sem o degradê da prancha e repetindo nos dois sentidos
    t = solo[318:668].copy()
    lum = t[:, X0:X1, :3].mean((1, 2))
    t[..., :3] *= (34 / lum)[:, None, None]
    t = emenda(t)
    n, f = t.shape[0], 70
    linhas = [np.roll(t, d, 1) for d in (0, 590, 1130)]
    bloco = np.zeros(((n - f) * 3, t.shape[1], 4))
    peso = np.zeros((len(bloco), 1, 1))
    r = np.minimum(1, np.minimum(np.arange(n) + 1, n - np.arange(n)) / f)[:, None, None]
    for i, l in enumerate(linhas):
        ys = (np.arange(n) + i * (n - f)) % len(bloco)
        bloco[ys] += l * r
        peso[ys] += r
    bloco /= peso
    bloco[..., 3] = 255
    for nome, b in [("terra", bloco), ("terra_azul", azula(bloco))]:
        salva(reduz(b, (LARG, round(len(b) * K))), nome + ".png")


if __name__ == "__main__":
    main()
