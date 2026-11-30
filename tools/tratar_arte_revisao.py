"""Tratamentos de arte sem desenho novo (revisão geral, 26/11/2026). Os originais em colaboracao/entregas/
nunca são alterados: estas funções recebem a imagem já carregada e devolvem uma cópia tratada, que o
tools/import_deserto_v2_folhas.py grava em assets/deserto/ (meia resolução).

- DF91 (Autômato andando) e DF96 (derrota): apaga os fragmentos soltos, componentes opacos com menos
  de 0,4 % do maior componente da célula (as lascas laranja que apareciam abaixo dos pés).
- DF91: desce os quadros 1, 2, 3 e 7, desenhados 35–36 px acima da linha dos pés.

- DF66 (6 quadros), DF68 q3 e DF69 q2 (Drone): a lente vermelha e a base do casco vinham cortadas retas
  na última linha do desenho (342 ou 344). Fecha a lente como círculo (a parte de baixo sombreada a
  partir da linha do centro, com o contorno escuro dela) e fecha a base do casco com o contorno que o
  casco tem dos lados (30/11/2026; substitui o pedido REV-02).

uso direto (relatório, sem gravar nada): python tools/tratar_arte_revisao.py
"""
from pathlib import Path

import numpy as np
from PIL import Image
from scipy import ndimage

ROOT = Path(__file__).resolve().parents[1]
SRC = ROOT / "colaboracao/entregas"
CELL = (384, 512)


def _cells(arr, n, cols=4):
    w, h = CELL
    for k in range(n):
        r, c = divmod(k, cols)
        yield k, (slice(r * h, (r + 1) * h), slice(c * w, (c + 1) * w))


def limpar_soltos(img: Image.Image, n: int, limiar=0.004) -> tuple[Image.Image, list]:
    """Apaga componentes opacos (alfa > 40) pequenos (≥ 4 px e < limiar do maior), com a borda suave
    deles (2 px em volta), sem encostar em nenhum outro componente."""
    arr = np.array(img.convert("RGBA"))
    log = []
    for k, sl in _cells(arr, n):
        cell = arr[sl].copy()
        a = cell[:, :, 3]
        lab, nn = ndimage.label(a > 40)
        if nn <= 1:
            continue
        sizes = ndimage.sum(np.ones_like(lab), lab, range(1, nn + 1))
        big = sizes.max()
        small = [i + 1 for i, s in enumerate(sizes) if 4 <= s < big * limiar]
        if not small:
            continue
        keep = np.isin(lab, [i + 1 for i, s in enumerate(sizes) if s >= big * limiar])
        protect = ndimage.binary_dilation(keep, iterations=2)
        for i in small:
            m = ndimage.binary_dilation(lab == i, iterations=2) & ~protect
            cy, cx = ndimage.center_of_mass(lab == i)
            cell[m] = 0
            log.append("q%d: fragmento de %d px em (%d, %d)" % (k + 1, int(sizes[i - 1]), cx, cy))
        arr[sl] = cell
    return Image.fromarray(arr), log


# DF91 v2: os quadros 1, 2, 3 e 7 vieram desenhados 35–36 px acima da linha dos pés (y 470 nos outros
# quadros, âncora em 472): no jogo o Autômato flutuava 7,7 px a cada passo. Desce o desenho inteiro do
# quadro até os pés tocarem y 470. Os ombros desses quadros em Player.SHOULDER_AUT_PX descem junto.
DF91_DESCE = {1: 36, 2: 36, 3: 35, 7: 35}


def descer_quadros(img: Image.Image, desce: dict) -> tuple[Image.Image, list]:
    arr = np.array(img.convert("RGBA"))
    log = []
    for k, sl in _cells(arr, 8):
        d = desce.get(k + 1, 0)
        if d == 0:
            continue
        cell = arr[sl].copy()
        resto = int((cell[-d:, :, 3] > 40).sum())
        if resto > 400:
            log.append("q%d: não desce, há %d px nas últimas %d linhas" % (k + 1, resto, d))
            continue
        if resto:
            # só lascas soltas abaixo dos pés (o desenho termina 36 px acima): saem antes de descer
            cell[-d:] = 0
            log.append("q%d: apaga %d px de lascas abaixo dos pés" % (k + 1, resto))
        moved = np.zeros_like(cell)
        moved[d:] = cell[:-d]
        arr[sl] = moved
        log.append("q%d: desce %d px (pés em y 470)" % (k + 1, d))
    return Image.fromarray(arr), log


def df91(img):
    a, l1 = limpar_soltos(img, 8)
    b, l2 = descer_quadros(a, DF91_DESCE)
    return b, l1 + l2


def _fechar_corte(cell: np.ndarray) -> tuple[np.ndarray, str] | tuple[None, None]:
    """Uma célula do Drone com o desenho cortado reto na última linha: fecha a lente e o casco."""
    al = cell[:, :, 3] > 40
    if not al.any():
        return None, None
    b = int(np.nonzero(al.any(axis=1))[0].max())
    cols = np.nonzero(al[b])[0]
    if len(cols) < 40 or b > cell.shape[0] - 24:
        return None, None                       # não termina numa linha reta larga: não é o corte
    out = cell.copy()
    rgb = cell[:, :, :3].astype(int)
    vermelho = (rgb[:, :, 0] > 150) & (rgb[:, :, 0] > rgb[:, :, 1] + 60) & al
    if not vermelho[b, cols.min():cols.max() + 1].any():
        return None, None
    # largura do vermelho da lente linha a linha (de baixo para cima, enquanto houver vermelho):
    # o centro do círculo é a linha mais larga e o raio é metade dessa largura
    larg = {}
    y = b
    while y > 0 and vermelho[y, cols.min():cols.max() + 1].any():
        xs = np.nonzero(vermelho[y, cols.min():cols.max() + 1])[0] + cols.min()
        larg[y] = (int(xs.min()), int(xs.max()))
        y -= 1
    wmax = max(v[1] - v[0] + 1 for v in larg.values())
    largas = [yy for yy, v in larg.items() if v[1] - v[0] + 1 >= wmax - 1]
    cy = float(np.mean(largas))
    x0 = int(np.median([larg[yy][0] for yy in largas]))
    x1 = int(np.median([larg[yy][1] for yy in largas]))
    cx = (x0 + x1) / 2.0
    Rv = (x1 - x0 + 1) / 2.0                    # raio do vermelho
    R = Rv + 2.5                                # mais o contorno escuro
    xe = int(np.floor(cx - R))
    while xe < cx and not (al[b, xe] and rgb[b, xe].sum() < 150):
        xe += 1
    cor_contorno = cell[b, xe].copy() if xe < cx else np.array([40, 30, 36, 255], np.uint8)
    # vermelho médio da lente nas últimas linhas visíveis, sem o reflexo (G alto) nem o contorno
    faixa = cell[max(0, b - 4):b + 1].astype(float)
    puro = vermelho[max(0, b - 4):b + 1] & (faixa[:, :, 1] < 90)
    base_lente = faixa[puro][:, :3].mean(axis=0) if puro.any() else np.array([200.0, 30.0, 40.0])
    for yy in range(b + 1, int(np.ceil(cy + R)) + 1):
        for xx in range(int(np.floor(cx - R)), int(np.ceil(cx + R)) + 1):
            d = np.hypot(xx - cx, yy - cy)
            if d > R:
                continue
            if d > Rv:
                out[yy, xx] = cor_contorno
            else:
                base = base_lente
                f = (1.0 - 0.40 * max(0.0, (yy - cy)) / R) * (1.0 - 0.25 * ((xx - cx) / Rv) ** 2)
                out[yy, xx, :3] = np.clip(base[:3] * f, 0, 255).astype(np.uint8)
                out[yy, xx, 3] = 255
    # casco: fecha a base fora da lente com o contorno do lado esquerdo do casco, 3 px
    cor_casco = cell[b - 4, int(np.nonzero(al[b - 4])[0].min())].copy()
    for xx in cols:
        if cx - R <= xx <= cx + R:
            continue
        out[b - 1:b + 3, xx] = cor_casco
    return out, "lente fechada (centro (%d, %d), raio %.1f) e base do casco em y %d" % (cx, cy, R, b)


def fechar_lente(img: Image.Image, quadros: list) -> tuple[Image.Image, list]:
    arr = np.array(img.convert("RGBA"))
    log = []
    for k, sl in _cells(arr, max(quadros)):
        if k + 1 not in quadros:
            continue
        out, msg = _fechar_corte(arr[sl])
        if out is None:
            log.append("q%d: sem corte reto, fica igual" % (k + 1))
            continue
        arr[sl] = out
        log.append("q%d: %s" % (k + 1, msg))
    return Image.fromarray(arr), log


TRATAMENTOS = {
    "DF91": df91,
    "DF96": lambda im: limpar_soltos(im, 6),
    "DF66": lambda im: fechar_lente(im, [1, 2, 3, 4, 5, 6]),
    "DF68": lambda im: fechar_lente(im, [3]),
    "DF69": lambda im: fechar_lente(im, [2]),
}


def tratar(code: str, img: Image.Image) -> Image.Image:
    fn = TRATAMENTOS.get(code)
    if fn is None:
        return img
    out, log = fn(img)
    for linha in log:
        print("  tratado %s · %s" % (code, linha))
    return out


if __name__ == "__main__":
    for code, nome in [("DF91", "DF91_automato_andar_v2.png"), ("DF96", "DF96_automato_derrota_v2.png"),
                       ("DF66", "DF66_drone_voo_v2.png"), ("DF68", "DF68_drone_tiro_v2.png"),
                       ("DF69", "DF69_drone_dano_v2.png")]:
        tratar(code, Image.open(SRC / code / nome))
