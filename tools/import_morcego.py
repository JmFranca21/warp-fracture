"""Monta a folha do tiro de estalactite (Nivária) a partir de assets/nivaria/Estalactite.
O morcego vem do GL: tools/import_gl_nivaria.py.

Tiro: a prancha da estalactite tem fundo branco; o fundo sai e ficam os 4 giros (linha de cima) e o cristal visto de ponta.

Saída: assets/nivaria/props/estalactite_tiro.png (5 células).
Rodar:  python tools/import_morcego.py
"""
import glob
import os

import numpy as np
from PIL import Image
from scipy import ndimage

SRC = os.path.join(os.path.dirname(__file__), "..", "assets", "nivaria")
OUT = os.path.join(SRC, "props")
TIRO = (48, 100)


def figuras(a, n):
    """As n maiores figuras da prancha, de cima para baixo e da esquerda para a direita."""
    lab, total = ndimage.label(a[..., 3] > 40, structure=np.ones((3, 3)))
    areas = ndimage.sum(a[..., 3] > 40, lab, range(1, total + 1))
    caixas = ndimage.find_objects(lab)
    out = []
    for i in np.argsort(areas)[::-1][:n]:
        ys, xs = caixas[i]
        f = a[ys, xs].copy()
        f[lab[ys, xs] != i + 1] = 0
        out.append((ys.start, xs.start, f))
    meio = a.shape[0] / 2.0
    out.sort(key=lambda o: (o[0] + o[2].shape[0] / 2.0 > meio, o[1]))
    return [o[2] for o in out]


def tiro():
    fonte = [p for p in glob.glob(os.path.join(SRC, "Estalactite", "*")) if not p.endswith(".import")][0]
    im = np.array(Image.open(fonte).convert("RGB"))
    claro = im.min(axis=2) > 150
    lab, _ = ndimage.label(claro)
    fundo = ndimage.binary_dilation(lab == lab[0, 0], iterations=1)      # só o branco ligado à borda, não o brilho do gelo
    a = np.dstack([im, np.where(fundo, 0, 255).astype(np.uint8)])
    figs = figuras(a, 8)
    folha = Image.new("RGBA", (TIRO[0] * 5, TIRO[1]), (0, 0, 0, 0))
    k = 92.0 / figs[0].shape[0]
    for i, j in enumerate([0, 2, 1, 3, 4]):
        f = Image.fromarray(figs[j])
        f = f.resize((round(f.width * k), round(f.height * k)), Image.LANCZOS)
        folha.paste(f, (i * TIRO[0] + (TIRO[0] - f.width) // 2, (TIRO[1] - f.height) // 2), f)
    folha.save(os.path.join(OUT, "estalactite_tiro.png"))


if __name__ == "__main__":
    tiro()
    print("ok")
