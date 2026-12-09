"""Recorta os olhos vermelhos (Nivária) de assets/nivaria/piso para assets/nivaria/props.

  olhos.png          8 quadros dos olhos vermelhos, do apagado ao aceso e de volta
A arte do gigante (rosto, mão, peito, braço, arena) vem do GL: tools/import_gl_nivaria.py lote3.
Rodar:  python tools/import_gigante.py
"""
import os

import numpy as np
from PIL import Image, ImageDraw
from scipy import ndimage as nd

BASE = os.path.join(os.path.dirname(__file__), "..", "assets", "nivaria")


def abre(nome):
    img = np.array(Image.open(os.path.join(BASE, "piso", nome)).convert("RGBA"))
    img[..., 3] = np.clip((img[..., 3].astype(int) - 40) * 255 // 215, 0, 255)
    return img


def tira(img, pontos):
    m = Image.new("L", (img.shape[1], img.shape[0]), 0)
    ImageDraw.Draw(m).polygon(pontos, fill=255)
    img[..., 3][np.array(m) > 0] = 0


def salva(img, caixa, nome):
    x0, y0, x1, y1 = caixa
    Image.fromarray(img[y0:y1, x0:x1]).save(os.path.join(BASE, "props", nome))


def nitido(img, caixa):
    """Dobra o tamanho e aperta as bordas das facetas, que a ampliação comum deixaria borradas."""
    x0, y0, x1, y1 = caixa
    img = img[y0:y1, x0:x1].astype(np.float32)
    # cor das bordas para fora, para não misturar com o preto do vazio
    vazio = img[..., 3] < 128
    i = nd.distance_transform_edt(vazio, return_distances=False, return_indices=True)
    img[..., :3] = img[..., :3][tuple(i)]
    h, w = img.shape[:2]
    g = np.stack([np.array(Image.fromarray(img[..., c]).resize((w * 2, h * 2), Image.BICUBIC)) for c in range(4)], -1)
    for _ in range(5):
        luz = nd.gaussian_filter(g[..., :3] @ np.float32([0.3, 0.59, 0.11]), 1.5)
        lap = nd.laplace(luz)
        forca = (np.sign(lap) * np.tanh(np.maximum(np.abs(lap) - 0.7, 0) / 2))[..., None]      # nas áreas lisas não mexe
        maior = nd.maximum_filter(g, (3, 3, 1))
        menor = nd.minimum_filter(g, (3, 3, 1))
        alvo = np.where(forca > 0, menor, maior)
        g += (alvo - g) * np.abs(forca) * 0.2
    cor = g[..., :3]
    cor += (cor - nd.gaussian_filter(cor, (1.6, 1.6, 0))) * 0.3      # devolve o grão da pintura
    g[..., 3] = np.clip((g[..., 3] - 127) * 1.8 + 127, 0, 255)
    return g.clip(0, 255).astype(np.uint8)


def grava(img, nome):
    Image.fromarray(img).save(os.path.join(BASE, "props", nome))


def main():
    folha = Image.open(os.path.join(BASE, "piso", "Glowing Red Eye Sprite Sheet.png")).convert("RGBA")
    olhos = Image.new("RGBA", (2000, 440))
    for i in range(8):
        x, y = (292, 823, 1354, 1888)[i % 4], (199, 537)[i // 4]
        olhos.paste(folha.crop((x - 250, y - 110, x + 250, y + 110)), (i % 4 * 500, i // 4 * 220))
    olhos.save(os.path.join(BASE, "props", "olhos.png"))


if __name__ == "__main__":
    main()
