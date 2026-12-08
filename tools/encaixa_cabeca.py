"""Encaixa a cabeça do gigante (GL38) na Colina: escala, corta a arte e refaz o polígono GiganteCorpo.

- o topo do polígono segue o contorno da arte (a cabeça é a rocha sólida);
- a arte some abaixo do chão (não fica na frente da terra) e onde fica a garganta e a sala do cérebro;
- a nuca, na borda direita da arte, some aos poucos sobre a pele de pedra (GL36) do corpo.
Rodar de novo é seguro: troca só a frente e o topo do polígono.
Rodar: python tools/encaixa_cabeca.py   (depois reimportar no Godot)
"""
import os
import re

import numpy as np
from PIL import Image, ImageDraw

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
CENA = os.path.join(RAIZ, "fases", "nivaria.tscn")
S = 0.85                       # escala da arte (1536×1024)
X0, Y0 = 8731, -820            # canto de cima da arte no mundo
BOCA_X = 9340                  # até aqui a boca aberta faz parte da arte; depois, a garganta é vazia
FUNDE = 150                    # nuca: largura da emenda com a pele do corpo
# céu da boca (de trás para a frente) e garganta: a parede da boca desce até o teto da passagem
BOCA = [(9440, -128), (9400, -200), (9370, -290), (9340, -360), (9250, -385), (9150, -395), (9050, -402), (8975, -410)]


def poligono(s, nome):
    m = re.search(r'name="%s".*?polygon = PackedVector2Array\(([^)]*)\)' % nome, s, re.S)
    v = [float(t) for t in m.group(1).split(",")]
    return [(v[i], v[i + 1]) for i in range(0, len(v), 2)], m.span(1)


def main():
    s = open(CENA, encoding="utf-8", newline="").read()
    corpo, span = poligono(s, "GiganteCorpo")
    chao, _ = poligono(s, "MonteColina")
    arte = Image.open(os.path.join(RAIZ, "colaboracao", "entregas", "GL38", "GL38_cabeca_gigante.png")).convert("RGBA")
    w, h = round(1536 * S), round(1024 * S)
    a = np.array(arte.resize((w, h), Image.LANCZOS)).astype(float)
    alfa = a[..., 3] > 128
    # contorno de cima da arte, de 40 em 40 (com o focinho na frente)
    topo = []
    for x in range(8955, X0 + w, 40):
        col = np.where(alfa[:, x - X0])[0]
        topo.append((x, int(Y0 + col[0]) + 6))
    # resto do corpo: da primeira volta depois da nuca até o teto da passagem antes da boca
    i0 = next(i for i, p in enumerate(corpo) if p[0] > X0 + w + 20 and p[1] < -700)
    i1 = next(i for i in range(i0, len(corpo)) if corpo[i][0] < 9500 and corpo[i][1] > -150)
    novo = topo + corpo[i0:i1] + BOCA
    txt = ", ".join("%d, %d" % (round(x), round(y)) for x, y in novo)
    s = s[:span[0]] + txt + s[span[1]:]
    open(CENA, "w", encoding="utf-8", newline="").write(s)
    # máscara: o que fica da arte, em coordenadas do mundo deslocadas para a arte
    m = Image.new("L", (w, h), 0)
    ImageDraw.Draw(m).polygon([(x - X0, y - Y0) for x, y in novo], fill=255)
    # boca aberta: fica a parte escura até a garganta, sumindo aos poucos para dentro
    b = Image.new("L", (w, h), 0)
    fundo_boca = [(X0, Y0), (BOCA_X, Y0)] + BOCA[3::-1] + [(BOCA[0][0], 400), (X0, 400)]
    ImageDraw.Draw(b).polygon([(x - X0, y - Y0) for x, y in fundo_boca], fill=255)
    xs = np.arange(w)
    rampa = np.clip((BOCA[0][0] + 10 - (xs + X0)) / 150.0, 0, 1)[None, :]
    mask = np.maximum(np.array(m) / 255.0, np.array(b) / 255.0 * rampa)
    c = Image.new("L", (w, h), 255)
    chao_px = [(x - X0, y - Y0 + 4) for x, y in chao if 8500 < x < 10500]
    ImageDraw.Draw(c).polygon(chao_px + [(chao_px[-1][0], h + 50), (chao_px[0][0], h + 50)], fill=0)      # nada abaixo do chão
    mask *= np.array(c) / 255.0
    mask *= np.clip((w - 1 - xs) / FUNDE, 0, 1)[None, :]
    a[..., 3] *= mask
    out = os.path.join(RAIZ, "assets", "nivaria", "gl", "gigante_rosto.png")
    Image.fromarray(a.clip(0, 255).astype(np.uint8)).save(out)
    print("arte", w, h, "offset em relação ao nó (8940, -20):", X0 - 8940, Y0 + 20)
    print("pontos", len(novo))


if __name__ == "__main__":
    main()
