"""Prepara a plataforma do elevador, a corda e o escudo da tartaruga (Nivária) em assets/nivaria/props.

  elevador.png  plataforma com os postes (o jogo desenha pela metade)
  corda.png     pedaço da corda que se repete na vertical
  estaca.png    estaca que prende a corda no teto
  laco.png      laço que prende a corda no poste da plataforma
  escudo.png    esfera de gelo da tartaruga
Rodar:  python tools/import_elevador.py
"""
import os

import numpy as np
from PIL import Image

BASE = os.path.join(os.path.dirname(__file__), "..", "assets", "nivaria")


def reduz(img, tam):
    """Reduz com alfa pré-multiplicado, para não criar contorno escuro."""
    a = img[..., 3:] / 255
    p = np.concatenate([img[..., :3] * a, img[..., 3:]], -1)
    q = np.stack([np.array(Image.fromarray(p[..., c].astype(np.float32)).resize(tam, Image.LANCZOS)) for c in range(4)], -1)
    return np.concatenate([q[..., :3] / np.maximum(q[..., 3:] / 255, 1 / 255), q[..., 3:]], -1).clip(0, 255)


def abre(nome, caixa, corte):
    x0, y0, x1, y1 = caixa
    img = np.array(Image.open(os.path.join(BASE, nome)).convert("RGBA")).astype(float)[y0:y1, x0:x1]
    img[..., 3] = np.clip((img[..., 3] - corte) * 255 / (255 - corte), 0, 255)
    return img


def salva(img, nome):
    Image.fromarray(img.astype(np.uint8)).save(os.path.join(BASE, "props", nome))


def corda():
    """Trecho liso da corda da direita, endireitado e com as pontas emendadas para repetir sem degrau."""
    c = abre("piso/Snowy Twisted Rope Posts.png", (660, 790, 770, 1160), 40)
    y = np.arange(len(c))
    meio = (c[..., 3] * np.arange(c.shape[1])).sum(1) / c[..., 3].sum(1)
    meio = np.polyval(np.polyfit(y, meio, 6), y)
    c = np.stack([linha[int(round(m)) - 22:int(round(m)) + 23] for linha, m in zip(c, meio)])
    # altura em que a torção volta a ser igual ao começo
    n = min(range(280, 340), key=lambda k: np.abs(c[:24] - c[k:k + 24]).mean())
    t = np.linspace(0, 1, 24)[:, None, None]
    c[:24] = c[:24] * t + c[n:n + 24] * (1 - t)
    return c[:n]


def main():
    p = abre("piso/Snowy Ice Ledge with Rope Posts.png", (170, 152, 1607, 789), 40)
    salva(reduz(p, (510, 226)), "elevador.png")
    c = corda()
    salva(reduz(c, (24, round(len(c) * 24 / c.shape[1]))), "corda.png")
    cordas = "piso/Snowy Twisted Rope Posts.png"
    salva(reduz(abre(cordas, (190, 59, 392, 479), 40), (109, 227)), "estaca.png")
    salva(reduz(abre(cordas, (212, 1166, 328, 1210), 40), (63, 24)), "laco.png")
    e = abre("tartaruga/Esfera de Escudo de Gelo Luminoso.png", (385, 141, 1134, 877), 12)
    salva(reduz(e, (280, 275)), "escudo.png")


if __name__ == "__main__":
    main()
