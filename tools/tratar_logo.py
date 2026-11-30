"""Logo do Warp Fracture (feita no ChatGPT; está na capa do Caderno de 10 páginas desde 30/09/2026, imagem
1124 × 425 com fundo azul-marinho estrelado). Separa a logo do fundo, sem redesenhar nada:
- fundo azul-marinho (11, 16, 38) vira transparente;
- estrelas (pontos cinza-claros neutros) saem; as que interrompiam um anel são preenchidas com a cor do
  anel em volta, e as que encostavam numa letra viram transparência;
- bordas suaves: o alfa de cada pixel de borda vem da projeção da cor dele entre o fundo e a cor
  cheia do elemento mais próximo (anel, orbe, letra), e a cor vira a cor cheia (sem halo azul-marinho);
- recorta a margem vazia (8 px de folga).
Entrada: arte_original/logo/logo_warp_fracture_original.png  ·  saída: assets/ui/logo_warp_fracture.png
uso: python -I tools/tratar_logo.py
"""
from pathlib import Path

import numpy as np
from PIL import Image
from scipy import ndimage

ROOT = Path(__file__).resolve().parents[1]
src = np.array(Image.open(ROOT / "arte_original/logo/logo_warp_fracture_original.png").convert("RGB")).astype(float)
bg = np.array([11.0, 16.0, 38.0])
dist = np.sqrt(((src - bg) ** 2).sum(axis=2))

# estrelas: pontos cinza-claros neutros (R ≈ G ≈ B), com o halo; letras e anéis são saturados
r, g, b = src[:, :, 0], src[:, :, 1], src[:, :, 2]
neutro = (np.abs(r - b) < 34) & (np.abs(r - g) < 26) & (src.max(axis=2) > 55)
estrela = ndimage.binary_dilation(neutro, iterations=2)

# elementos da logo: o que se afasta do fundo, sem as estrelas, em componentes grandes
forte = (dist > 45) & ~estrela
lab, n = ndimage.label(forte)
area = ndimage.sum(np.ones_like(lab), lab, range(1, n + 1))
keep = np.isin(lab, [i + 1 for i, a in enumerate(area) if a >= 220])

# núcleo de cada elemento (cor cheia): o elemento sem a borda de 1 px
nucleo = ndimage.binary_erosion(keep, iterations=1)
_, (iy, ix) = ndimage.distance_transform_edt(~nucleo, return_indices=True)
cor = src[iy, ix]                                    # cor cheia mais próxima, para todo pixel

# alfa nas bordas: projeção da cor entre o fundo e a cor cheia (só até 2 px em volta dos elementos)
regiao = ndimage.binary_dilation(keep, iterations=2)
v = cor - bg
den = (v ** 2).sum(axis=2) + 1e-6
alfa = np.clip(((src - bg) * v).sum(axis=2) / den, 0.0, 1.0)
alfa[~regiao] = 0.0
alfa[nucleo] = 1.0

# onde havia estrela: se ela interrompia um anel (vão que um fechamento de 8 px fecha), copia o alfa e
# a cor do pixel mais próximo que não é estrela; se estava do lado de fora (encostada numa letra), some
vao = estrela & ndimage.binary_closing(keep, iterations=8) & ~keep
_, (sy, sx) = ndimage.distance_transform_edt(estrela, return_indices=True)
alfa = np.where(vao, alfa[sy, sx], np.where(estrela, 0.0, alfa))
cor = np.where(vao[:, :, None], cor[sy, sx], cor)

out = np.zeros((src.shape[0], src.shape[1], 4), np.uint8)
out[:, :, :3] = np.clip(cor, 0, 255).astype(np.uint8)
out[:, :, 3] = (alfa * 255).round().astype(np.uint8)
ys, xs = np.nonzero(out[:, :, 3] > 8)
m = 8
out = out[max(0, ys.min() - m):ys.max() + m + 1, max(0, xs.min() - m):xs.max() + m + 1]
dst = ROOT / "assets/ui/logo_warp_fracture.png"
Image.fromarray(out).save(dst)
print("logo:", dst.relative_to(ROOT), out.shape[1], "×", out.shape[0], "| elementos mantidos:", int(sum(a >= 220 for a in area)), "de", n)

# ícone da janela: o emblema (anéis + orbe) recortado da logo, quadrado, 256 px, escala uniforme
emb = Image.open(dst).crop((0, 0, 352, out.shape[0]))
caixa = emb.getbbox()
emb = emb.crop(caixa)
lado = max(emb.size) + 12
quad = Image.new("RGBA", (lado, lado), (0, 0, 0, 0))
quad.paste(emb, ((lado - emb.size[0]) // 2, (lado - emb.size[1]) // 2))
quad.resize((256, 256), Image.LANCZOS).save(ROOT / "assets/ui/icone_warp_fracture.png")
print("ícone: assets/ui/icone_warp_fracture.png 256 × 256")
