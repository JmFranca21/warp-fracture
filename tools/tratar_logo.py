"""Logo do Warp Fracture para o jogo.

Original (não alterar): arte_original/logo/logo_stencil_branco_original.png
(1774 × 887, RGBA, stencil branco escolhido por João Marcelo em 30/11/2026).

Gera, sempre com escala uniforme:
  assets/ui/logo_warp_fracture.png       logo recortada, 480 px de altura (menu)
  assets/ui/logo_warp_fracture_brilho.png halo ciano desfocado, mesmo tamanho (desenhado atrás)
  assets/ui/icone_warp_fracture.png      emblema (portal sem o letreiro), 256 × 256 (ícone da janela)

uso: python3 tools/tratar_logo.py
"""
from pathlib import Path

import numpy as np
from PIL import Image, ImageDraw, ImageFilter

ROOT = Path(__file__).resolve().parents[1]
SRC = ROOT / "arte_original/logo/logo_stencil_branco_original.png"
UI = ROOT / "assets/ui"
ALTURA_MENU = 480
LIMITE_EMBLEMA = 522      # linha do original onde o portal termina e começa o "WARP"
MARGEM = 24               # px do original, espaço para o halo

src = Image.open(SRC).convert("RGBA")
# o original tem um véu de alfa 1–4 espalhado pela tela (invisível, mas atrapalha recorte e halo): zera
px = np.asarray(src).copy()
px[px[..., 3] <= 6] = 0
src = Image.fromarray(px)
a = px[..., 3]
ys, xs = np.where(a > 0)
caixa = (max(0, xs.min() - MARGEM), max(0, ys.min() - MARGEM),
         min(src.width, xs.max() + 1 + MARGEM), min(src.height, ys.max() + 1 + MARGEM))
# a margem pode ser cortada pela borda do original: completa com transparente
recorte = Image.new("RGBA", (xs.max() + 1 - xs.min() + 2 * MARGEM, ys.max() + 1 - ys.min() + 2 * MARGEM))
recorte.paste(src.crop(caixa), (caixa[0] - (xs.min() - MARGEM), caixa[1] - (ys.min() - MARGEM)))

k = ALTURA_MENU / recorte.height
tam = (round(recorte.width * k), ALTURA_MENU)
logo = recorte.resize(tam, Image.LANCZOS)
UI.mkdir(parents=True, exist_ok=True)
logo.save(UI / "logo_warp_fracture.png")

# halo: alfa da logo desfocado, em ciano (#2EC7E6), com o miolo mais forte
alfa = logo.split()[3]
halo_a = alfa.filter(ImageFilter.GaussianBlur(10))
halo_a = Image.fromarray(np.clip(np.asarray(halo_a, np.float32) * 1.6, 0, 255).astype(np.uint8))
halo = Image.new("RGBA", tam, (46, 199, 230, 0))
halo.putalpha(halo_a)
halo.save(UI / "logo_warp_fracture_brilho.png")

# ícone: só o portal (acima do letreiro), quadrado, centralizado
emb = src.crop((0, 0, src.width, LIMITE_EMBLEMA))
emb = emb.crop(emb.getbbox())
lado = int(max(emb.size) * 1.06)
quad = Image.new("RGBA", (lado, lado), (0, 0, 0, 0))
quad.paste(emb, ((lado - emb.width) // 2, (lado - emb.height) // 2))
# fundo escuro arredondado para o ícone ler na barra de tarefas clara
fundo = Image.new("RGBA", (lado, lado), (0, 0, 0, 0))
mascara = Image.new("L", (lado, lado), 0)
ImageDraw.Draw(mascara).rounded_rectangle((0, 0, lado - 1, lado - 1), radius=lado // 6, fill=255)
fundo.paste(Image.new("RGBA", (lado, lado), (10, 18, 32, 255)), (0, 0), mascara)
fundo.alpha_composite(quad)
fundo.resize((256, 256), Image.LANCZOS).save(UI / "icone_warp_fracture.png")

print(f"logo: {tam[0]} × {tam[1]} | halo | ícone 256 × 256 (emblema {emb.width} × {emb.height})")
