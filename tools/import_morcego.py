"""Monta as folhas do morcego de gelo (Nivária) a partir de assets/nivaria/Morcego e assets/nivaria/Estalactite.

Morcego: três pranchas de 6 quadros (de frente, para a direita, para a esquerda). Cada figura é isolada e
alinhada pelos olhos vermelhos, para o corpo não tremer entre os quadros.
Tiro: a prancha da estalactite tem fundo branco; o fundo sai e ficam os 4 giros (linha de cima) e o cristal visto de ponta.

Saída: assets/nivaria/props/morcego.png (6×3 células) e estalactite_tiro.png (5 células).
Rodar:  python tools/import_morcego.py
"""
import glob
import os

import numpy as np
from PIL import Image
from scipy import ndimage

SRC = os.path.join(os.path.dirname(__file__), "..", "assets", "nivaria")
OUT = os.path.join(SRC, "props")
K = 0.5                     # escala da folha (o jogo desenha pela metade disso)
CELL = (380, 260)
# posição dos olhos na célula: frente, direita, esquerda (o centro da célula é o centro do corpo)
OLHOS = {"frente": (190, 104), "direita": (218, 108), "esquerda": (162, 108)}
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


def olhos(f):
    r, g, b = f[..., 0].astype(int), f[..., 1].astype(int), f[..., 2].astype(int)
    ys, xs = np.nonzero((f[..., 3] > 200) & (r > 170) & (g < 90) & (b < 100))
    return xs.mean(), ys.mean()


def morcego():
    pranchas = {}
    for p in glob.glob(os.path.join(SRC, "Morcego", "*.png")):
        figs = figuras(np.array(Image.open(p).convert("RGBA")), 6)
        ox, _ = olhos(figs[0])
        q = ox / figs[0].shape[1]
        pranchas["direita" if q > 0.7 else ("esquerda" if q < 0.3 else "frente")] = figs
    folha = Image.new("RGBA", (CELL[0] * 6, CELL[1] * 3), (0, 0, 0, 0))
    for linha, nome in enumerate(["frente", "direita", "esquerda"]):
        for i, f in enumerate(pranchas[nome]):
            ox, oy = olhos(f)
            im = Image.fromarray(f)
            im = im.resize((round(im.width * K), round(im.height * K)), Image.LANCZOS)
            cel = Image.new("RGBA", CELL, (0, 0, 0, 0))
            x, y = round(OLHOS[nome][0] - ox * K), round(OLHOS[nome][1] - oy * K)
            if x < 0 or y < 0 or x + im.width > CELL[0] or y + im.height > CELL[1]:
                print("aviso: quadro cortado", nome, i, x, y, im.size)
            cel.paste(im, (x, y), im)
            folha.paste(cel, (i * CELL[0], linha * CELL[1]))
    folha.save(os.path.join(OUT, "morcego.png"))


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
    morcego()
    tiro()
    print("ok")
