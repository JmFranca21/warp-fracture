"""Prepara a terra e as estalactites de Nivária a partir da arte em assets/nivaria/piso.

Saída em assets/nivaria/props:
  terra.png, ruido.png  pedras e variação da terra, usadas por assets/nivaria/terra.gdshader
  estalactites.png  folha; os recortes saem impressos para colar no código
Pisos, pontas, cristais e cachoeira vêm do GL: tools/import_gl_nivaria.py.
Rodar:  python tools/import_piso.py
"""
import glob
import os

import numpy as np
from PIL import Image
from scipy import ndimage as nd


BASE = os.path.join(os.path.dirname(__file__), "..", "assets", "nivaria")
OUT = os.path.join(BASE, "props")
K = 0.6
X0, X1, FUSAO = 190, 1980, 130

ESTALACTITES = [(71, 36, 690, 438), (729, 51, 1098, 396), (1142, 56, 1467, 389), (1506, 61, 1725, 378), (1764, 64, 1948, 314),
                (1989, 69, 2112, 265), (513, 450, 805, 695), (848, 466, 1036, 680), (1080, 461, 1270, 669)]


def abre(nome):
    return np.array(Image.open(glob.glob(os.path.join(BASE, "piso", "*", nome))[0]).convert("RGBA")).astype(float)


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
    folha(abre("Sprite*.png"), ESTALACTITES, "estalactites.png", 0.22)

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
    # no tamanho original da arte (3,3 px por unidade): o sombreador usa o mesmo tamanho no mundo
    salva(bloco, "terra.png")
    # ruído que se repete, para o sombreador variar a terra
    r = np.random.default_rng(5)
    q = np.hypot(np.fft.fftfreq(512)[:, None], np.fft.fftfreq(512)[None, :]) * 512
    esp = np.fft.fft2(r.standard_normal((512, 512))) * np.where((q > 0) & (q < 60), 1 / np.maximum(q, 2.5) ** 1.5, 0)
    z = np.fft.ifft2(esp).real
    z = np.clip(0.5 + z / z.std() * 0.17, 0, 1) * 255
    Image.fromarray(z.astype(np.uint8)).save(os.path.join(OUT, "ruido.png"))


if __name__ == "__main__":
    main()
