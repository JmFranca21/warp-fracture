"""Funções comuns para ler as entregas GL de Nivária (colaboracao/entregas/GL*).

As folhas de animação vêm em 1536×1024, com 4×2 células de 384×512 (da esquerda para a direita, linha de
cima primeiro). Várias chegaram com o fundo sujo: cinza ou branco meio transparente, ou um halo de brilho
que cobre a folha toda. `limpa` tira isso e deixa só o desenho.
"""
import glob
import os

import numpy as np
from PIL import Image
from scipy import ndimage as nd

RAIZ = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..")
ENTREGAS = os.path.join(RAIZ, "colaboracao", "entregas")


def abre(nome):
    """Abre a entrega pelo nome (ex.: 'GL2_yeti_run') como RGBA em float."""
    f = glob.glob(os.path.join(ENTREGAS, "GL*", nome + ".png"))
    if not f:
        raise FileNotFoundError(nome)
    return np.array(Image.open(f[0]).convert("RGBA")).astype(float)


def _fundo_opaco(img):
    """Fundo liso pintado (cinza/branco com alfa) ligado à borda: some."""
    borda = np.concatenate([img[0], img[-1], img[:, 0], img[:, -1]])
    if np.median(borda[:, 3]) < 12:
        return img
    cor = np.median(borda[:, :3], 0)
    perto = (np.abs(img[..., :3] - cor).sum(-1) < 60) & (img[..., 3] < 235)
    rot, _ = nd.label(perto)
    ids = np.unique(np.concatenate([rot[0], rot[-1], rot[:, 0], rot[:, -1]]))
    fora = np.isin(rot, ids[ids > 0])
    img = img.copy()
    img[..., 3][fora] = 0
    return img


def limpa(img, corte=40, cheio=200, minimo=0.015, fx=False, halo=(45, 70)):
    """Tira fundo e halo. Para efeitos (fx=True) só zera o alfa muito baixo e mantém o brilho."""
    img = _fundo_opaco(img)
    a = img[..., 3]
    if fx:
        img = img.copy()
        img[..., 3] = np.clip((a - 10) * 255 / 245, 0, 255)
        return img
    if halo:
        # halo escuro e meio transparente em volta do desenho (o contorno de verdade é opaco)
        lum = img[..., :3] @ np.array([0.3, 0.5, 0.2])
        a = np.where(a < 235, a * np.clip((lum - halo[0]) / halo[1], 0, 1), a)
    m = a > corte
    rot, n = nd.label(m, structure=np.ones((3, 3)))
    if n == 0:
        return img * 0
    area = np.bincount(rot.ravel())
    area[0] = 0
    fica = np.isin(rot, np.nonzero(area >= max(150, area.max() * minimo))[0])
    fica = nd.binary_fill_holes(fica)
    out = img.copy()
    out[..., 3] = np.where(fica, np.clip((a - corte) * 255 / (cheio - corte), 0, 255), 0)
    return out


def celulas(nome, n=8, colunas=4, linhas=2, fumaca=False, **kw):
    """As n primeiras células da folha, já limpas (fumaca=True tira também a nuvem escura pintada em volta)."""
    img = abre(nome)
    h, w = img.shape[0] // linhas, img.shape[1] // colunas
    cs = [img[(i // colunas) * h:(i // colunas + 1) * h, (i % colunas) * w:(i % colunas + 1) * w] for i in range(n)]
    lm = 150 if fumaca is True else fumaca      # fumaca também pode ser o limite de claridade da nuvem
    return [limpa(tira_fumaca(c, lum_max=lm) if fumaca else c, **kw) for c in cs]


def caixa(img, limiar=8):
    """(x0, y0, x1, y1) do que tem alfa."""
    ys, xs = np.nonzero(img[..., 3] > limiar)
    if len(xs) == 0:
        return 0, 0, 1, 1
    return xs.min(), ys.min(), xs.max() + 1, ys.max() + 1


def reduz(img, tam):
    """Redimensiona com alfa pré-multiplicado (sem contorno escuro). tam = (largura, altura)."""
    tam = (max(1, int(round(tam[0]))), max(1, int(round(tam[1]))))
    a = img[..., 3:] / 255
    p = np.concatenate([img[..., :3] * a, img[..., 3:]], -1).clip(0, 255)
    q = np.stack([np.array(Image.fromarray(p[..., c].astype(np.float32)).resize(tam, Image.LANCZOS)) for c in range(4)], -1)
    al = np.maximum(q[..., 3:] / 255, 1 / 255)
    return np.concatenate([q[..., :3] / al, q[..., 3:]], -1).clip(0, 255)


def cola(dest, img, x, y):
    """Cola img (RGBA float) em dest na posição (x, y) do canto, cortando o que sair."""
    h, w = img.shape[:2]
    H, W = dest.shape[:2]
    x0, y0 = max(0, x), max(0, y)
    x1, y1 = min(W, x + w), min(H, y + h)
    if x1 <= x0 or y1 <= y0:
        return
    s = img[y0 - y:y1 - y, x0 - x:x1 - x]
    d = dest[y0:y1, x0:x1]
    a = s[..., 3:] / 255
    d[..., :3] = s[..., :3] * a + d[..., :3] * (1 - a)
    d[..., 3:] = s[..., 3:] + d[..., 3:] * (1 - a)


def salva(img, caminho):
    os.makedirs(os.path.dirname(caminho), exist_ok=True)
    Image.fromarray(img.clip(0, 255).astype(np.uint8)).save(caminho)
    print("salvo", os.path.relpath(caminho, RAIZ), img.shape[1], "x", img.shape[0])


def tira_fumaca(img, desvio=9.0, lum_max=150, borda=2):
    """Tira a nuvem escura pintada (opaca) em volta do desenho: área lisa, sem contorno, ligada ao lado de fora.

    O desenho tem contorno escuro fechado; o miolo liso de cada peça fica protegido por ele. A fumaça é lisa e
    encosta no fundo transparente, então some a partir de lá.
    """
    a = img[..., 3]
    lum = img[..., :3] @ np.array([0.3, 0.5, 0.2])
    m = nd.uniform_filter(lum, 7)
    sd = np.sqrt(np.maximum(nd.uniform_filter(lum * lum, 7) - m * m, 0))
    liso = (sd < desvio) & (lum < lum_max)
    fora = a < 40
    cand = liso | fora
    rot, _ = nd.label(cand)
    ids = np.unique(rot[fora & (rot > 0)])
    some = np.isin(rot, ids) & ~fora
    # devolve uma borda fina em volta do desenho, para o contorno não ficar serrilhado
    fica = nd.binary_dilation(~some & ~fora, iterations=borda)
    out = img.copy()
    out[..., 3] = np.where(some & ~fica, 0, a)
    return out
