"""Monta a folha da tartaruga de gelo (Nivária) a partir das duas pranchas em assets/nivaria/tartaruga.

As pranchas trazem: ela em pé, recolhendo a cabeça, só o casco e o deslize (rastro para os dois lados).
A passada não vem na arte: os quadros de andar saem da pose em pé, balançando as patas.

Saída: assets/nivaria/props/tartaruga.png, células de 300×180 com os pés em (150, 168).
Linha 0 olhando para a direita, linha 1 para a esquerda. Colunas: 0–5 andando, 6 em pé, 7 recolhendo, 8 casco,
9 arrancando, 10–11 deslizando.
Rodar:  python tools/import_tartaruga.py
"""
import glob
import math
import os

import numpy as np
from PIL import Image

SRC = os.path.join(os.path.dirname(__file__), "..", "assets", "nivaria")
K = 0.58                    # escala da folha (o jogo desenha pela metade disso)
CELL = (300, 180)
PES = (150, 168)
U = 2172 / 1400.0           # as medidas abaixo foram tiradas da prancha reduzida a 1400 px de largura

# prancha: (cortes entre as figuras, centro do casco de cada uma, linha do chão)
ATAQUE = ([10, 253, 466, 675, 902, 1125, 1400], [126, 352, 570, 786, 1001, 1225], 292)
VOLTA = ([0, 248, 480, 708, 920, 1142, 1400], [153, 379, 603, 811, 1038, 1281], 296)


def prancha(nome, dados):
    img = np.array(Image.open(glob.glob(os.path.join(SRC, "tartaruga", nome))[0]).convert("RGBA"))
    img[img[..., 3] < 30] = 0
    cortes, centros, chao = dados
    out = []
    for i in range(6):
        x0, x1 = int(cortes[i] * U), int(cortes[i + 1] * U)
        out.append((img[:, x0:x1].copy(), centros[i] * U - x0, chao * U))
    return out


def celula(fig):
    f, cx, chao = fig
    im = Image.fromarray(f)
    im = im.resize((round(im.width * K), round(im.height * K)), Image.LANCZOS)
    cel = Image.new("RGBA", CELL, (0, 0, 0, 0))
    cel.paste(im, (round(PES[0] - cx * K), round(PES[1] - chao * K)), im)
    return cel


def passo(fig, patas, fase, sentido):
    """Balança as duas patas em sentidos opostos: o topo fica preso no casco e o pé anda e levanta."""
    f, cx, chao = fig
    out = f.copy()
    topo, base = 394, int(chao) + 6
    for n, (a, b) in enumerate(patas):
        ang = fase * 2 * math.pi + n * math.pi
        anda, sobe = 13.0 * math.sin(ang) * sentido, 9.0 * max(0.0, math.cos(ang))
        pata = f[topo:base, a:b].copy()
        out[topo:base, a:b] = 0
        for y in range(base - topo):
            k = y / (base - topo)
            fonte = int(y + sobe * k)
            if fonte >= len(pata):
                continue
            x = a + int(round(anda * k))
            linha = pata[fonte]
            m = linha[:, 3] > 0
            out[topo + y, x:x + b - a][m] = linha[m]
    return out, cx, chao


def main():
    at, vo = prancha("*Ataque*.png", ATAQUE), prancha("*Transforma*.png", VOLTA)
    x0d, x0e = int(ATAQUE[0][0] * U), int(VOLTA[0][5] * U)
    direita = [passo(at[0], [(66 - x0d, 146 - x0d), (253 - x0d, 322 - x0d)], i / 6, 1) for i in range(6)]
    esquerda = [passo(vo[5], [(1848 - x0e, 1921 - x0e), (2032 - x0e, 2114 - x0e)], i / 6, -1) for i in range(6)]
    direita += [at[0], at[1], at[2], vo[2], vo[1], vo[0]]
    esquerda += [vo[5], vo[4], vo[3], at[3], at[4], at[5]]
    folha = Image.new("RGBA", (CELL[0] * 12, CELL[1] * 2), (0, 0, 0, 0))
    for l, figs in enumerate([direita, esquerda]):
        for i, f in enumerate(figs):
            folha.paste(celula(f), (i * CELL[0], l * CELL[1]))
    folha.save(os.path.join(SRC, "props", "tartaruga.png"))
    print("ok", folha.size)


if __name__ == "__main__":
    main()
