"""Esboços de level design da Fase 4 (Umbra) e da final (Câmara Central), em px de jogo.

Gera:
  docs/fases/umbra_final/esboco_umbra.png           percurso das 4 zonas (2 faixas: x 0–5.400 e 5.400–11.000)
  docs/fases/umbra_final/esboco_camara_central.png  arena do Eco (1.600 × 900) e Poço da Máquina (900 × 3.200)

Referência de física: Daymon ~91 px; Espectro ~77 px flutuando; pulo do Espectro ≈170 px; planar
limita a queda a 200 px/s; Atravessar 300 px. Os números do roteiro mandam; este desenho só posiciona.
uso: python3 tools/esboco_umbra_final.py
"""
from pathlib import Path

from PIL import Image, ImageDraw, ImageFont

ROOT = Path(__file__).resolve().parents[1]
OUT = ROOT / "docs/fases/umbra_final"
FONTE = "/usr/share/fonts/truetype/dejavu/DejaVuSans.ttf"
FONTE_B = "/usr/share/fonts/truetype/dejavu/DejaVuSans-Bold.ttf"

VAZIO = (12, 9, 24)
ILHA = (34, 30, 58)
BORDA = (150, 110, 255)
LUZ = (255, 226, 140)
PERIGO = (224, 48, 58)
CIANO = (57, 230, 255)
LILAS = (190, 160, 255)
TEXTO = (215, 210, 235)
CINZA = (120, 115, 150)
VERDE = (150, 230, 120)


def fonte(t, negrito=False):
    try:
        return ImageFont.truetype(FONTE_B if negrito else FONTE, t)
    except OSError:
        return ImageFont.load_default()


class Faixa:
    """Uma faixa do esboço: converte coordenadas do jogo (x, y) para a imagem."""

    def __init__(self, img, x0, x1, y_top, y_bot, ox, oy, k):
        self.d = ImageDraw.Draw(img, "RGBA")
        self.x0, self.x1, self.yt, self.yb = x0, x1, y_top, y_bot
        self.ox, self.oy, self.k = ox, oy, k

    def p(self, x, y):
        return (self.ox + (x - self.x0) * self.k, self.oy + (y - self.yt) * self.k)

    def r(self, x0, y0, x1, y1):
        a, b = self.p(x0, y0), self.p(x1, y1)
        return [a[0], a[1], b[0], b[1]]

    def ilha(self, x0, y0, x1, y1, teto=False):
        self.d.rectangle(self.r(x0, y0, x1, y1), fill=ILHA)
        if teto:
            self.d.line([self.p(x0, y1), self.p(x1, y1)], fill=BORDA, width=2)
        else:
            self.d.line([self.p(x0, y0), self.p(x1, y0)], fill=BORDA, width=2)

    def membrana(self, x, y0, y1):
        a, b = self.p(x, y0), self.p(x, y1)
        for i in range(int(a[1]), int(b[1]), 6):
            self.d.line([(a[0] - 3, i), (a[0] + 3, i + 3)], fill=(170, 120, 255, 220), width=2)

    def lampada(self, x, y, r=240):
        c = self.p(x, y)
        rr = r * self.k
        self.d.ellipse([c[0] - rr, c[1] - rr, c[0] + rr, c[1] + rr], fill=LUZ + (40,), outline=LUZ + (120,))
        self.d.ellipse([c[0] - 4, c[1] - 4, c[0] + 4, c[1] + 4], fill=LUZ)

    def farol(self, x, y, ang0, ang1, alcance=900):
        import math
        c = self.p(x, y)
        pts = [c]
        for i in range(9):
            a = math.radians(ang0 + (ang1 - ang0) * i / 8)
            pts.append((c[0] + math.cos(a) * alcance * self.k, c[1] + math.sin(a) * alcance * self.k))
        self.d.polygon(pts, fill=LUZ + (45,))
        self.d.rectangle([c[0] - 6, c[1] - 4, c[0] + 6, c[1] + 40], fill=(70, 64, 100))
        self.d.ellipse([c[0] - 7, c[1] - 7, c[0] + 7, c[1] + 7], fill=LUZ)

    def inimigo(self, x, y, letra):
        c = self.p(x, y)
        self.d.ellipse([c[0] - 9, c[1] - 9, c[0] + 9, c[1] + 9], fill=PERIGO)
        self.d.text(c, letra, fill=(255, 255, 255), font=fonte(11, True), anchor="mm")

    def item(self, x, y, txt, cor):
        c = self.p(x, y)
        self.d.rounded_rectangle([c[0] - 13, c[1] - 9, c[0] + 13, c[1] + 9], 4, fill=cor)
        self.d.text(c, txt, fill=(10, 8, 20), font=fonte(10, True), anchor="mm")

    def rotulo(self, x, y, txt, cor=TEXTO, t=12, ancora="la"):
        self.d.text(self.p(x, y), txt, fill=cor, font=fonte(t), anchor=ancora)

    def seta(self, x0, y0, x1, y1, cor=LILAS):
        a, b = self.p(x0, y0), self.p(x1, y1)
        self.d.line([a, b], fill=cor, width=2)
        import math
        ang = math.atan2(b[1] - a[1], b[0] - a[0])
        for s in (2.6, -2.6):
            self.d.line([b, (b[0] - 9 * math.cos(ang + s * 0.2), b[1] - 9 * math.sin(ang + s * 0.2))], fill=cor, width=2)

    def zona(self, x0, x1, nome):
        a, b = self.p(x0, self.yt), self.p(x1, self.yb)
        self.d.rectangle([a[0], a[1], b[0], b[1]], outline=(80, 70, 120), width=1)
        self.d.text((a[0] + 6, a[1] + 4), nome, fill=LILAS, font=fonte(15, True))
        self.d.text((a[0] + 6, a[1] + 22), f"x {x0:,}–{x1:,}".replace(",", "."), fill=CINZA, font=fonte(11))


def esboco_umbra():
    k = 0.3
    w = int(5600 * k) + 40
    img = Image.new("RGB", (w, 1040), VAZIO)
    d = ImageDraw.Draw(img)
    d.text((20, 12), "Umbra: percurso (px de jogo; escala 0,3)", fill=TEXTO, font=fonte(20, True))
    d.text((20, 40), "Ilha = superfície (borda violeta onde se pousa) · Membrana = trama violeta · círculo dourado = luz · "
           "S Sombra Imitadora · O Olho Farol · R Rasga-Vão · N Núcleo · Rg Registro · L Lanterna Negra",
           fill=CINZA, font=fonte(12))

    # ---------------- faixa 1: Zonas A e B
    f = Faixa(img, 0, 5600, -300, 900, 20, 70, k)
    f.zona(0, 2600, "A · Margem do Vazio")
    f.zona(2600, 5400, "B · Jardim de Faróis")
    # A
    f.ilha(0, 600, 520, 760)
    f.rotulo(40, 420, "portal", CIANO)
    f.d.ellipse(f.r(40, 470, 140, 600), outline=CIANO, width=2)
    f.ilha(620, 600, 1020, 720)
    f.lampada(820, 520)
    f.rotulo(620, 760, "A1 Lâmpada sobre o caminho", TEXTO, 11)
    f.ilha(1050, 200, 1750, 260, teto=True)
    f.seta(1120, 560, 1120, 290)
    f.rotulo(1150, 420, "A2 vão de 600 px: só invertendo", TEXTO, 11)
    f.ilha(1780, 600, 2600, 720)
    f.membrana(1880, 470, 600)
    f.item(1940, 560, "cél", (240, 220, 120))
    f.ilha(2000, 300, 2160, 340)
    f.membrana(2000, 200, 300)
    f.item(2080, 270, "N1", VERDE)
    f.rotulo(1790, 760, "A3 Membranas; N1 atrás da 2ª", TEXTO, 11)
    f.lampada(2260, 520, 160)
    f.inimigo(2150, 560, "S")
    f.inimigo(1800, 560, "S")
    f.rotulo(1790, 810, "A4 Sombra atraída para a luz", TEXTO, 11)
    f.item(2440, 560, "Rg31", LILAS)
    f.item(2560, 560, "L1", CIANO)
    f.inimigo(2400, 300, "O")
    # B
    f.farol(2950, 250, 15, 55, 560)
    f.ilha(2800, 300, 3100, 360)
    for x in range(2700, 3300, 150):
        f.ilha(x, 650 + (x % 300) // 3, x + 90, 690 + (x % 300) // 3)
    f.rotulo(2700, 800, "B1 Farol: sombras das rochas giram", TEXTO, 11)
    f.d.rectangle(f.r(3300, 600, 4000, 622), fill=(60, 40, 110), outline=LILAS)
    for x in range(3300, 4000, 24):
        f.d.line([f.p(x, 600), f.p(x, 622)], fill=(90, 70, 150))
    f.farol(3650, 120, 75, 105, 520)
    f.rotulo(3300, 700, "B2 Ponte de Sombra (700 px)", TEXTO, 11)
    f.rotulo(3300, 745, "o feixe abre um buraco que anda", TEXTO, 11)
    f.ilha(4000, 600, 4600, 680)
    f.ilha(4000, 330, 4600, 370, teto=True)
    f.inimigo(4150, 480, "O")
    f.inimigo(4400, 470, "O")
    f.rotulo(4010, 700, "B3 Olhos Farol: chegar pelo teto", TEXTO, 11)
    f.item(4480, 590, "esp", LILAS)
    f.d.rectangle(f.r(4580, 470, 4600, 600), fill=(90, 90, 130))
    f.rotulo(4010, 745, "B4 Espelho de Fase + porta", TEXTO, 11)
    f.d.rectangle(f.r(4650, -150, 5350, 750), outline=BORDA, width=2)
    f.seta(4720, 0, 4900, 0)
    f.seta(5280, 300, 5100, 300)
    f.seta(4720, 600, 4900, 600)
    f.inimigo(4700, 200, "R")
    f.inimigo(5300, 450, "R")
    f.inimigo(5000, 680, "S")
    f.item(5000, 300, "N2", VERDE)
    f.rotulo(4665, -135, "B5 Salão Torto", TEXTO, 11)
    f.rotulo(4665, -90, "Correntes laterais; câmera gira", TEXTO, 11)
    f.item(5380, 560, "L2", CIANO)

    # ---------------- faixa 2: Zonas C e D
    g = Faixa(img, 5400, 11000, -850, 950, 20, 470, k)
    g.zona(5400, 8200, "C · O Instante")
    g.zona(8200, 11000, "D · Coração de Umbra")
    c = g.p(6800, 150)
    for rr, a in ((260, 60), (190, 90), (120, 130)):
        g.d.ellipse([c[0] - rr * k * 2, c[1] - rr * k * 2, c[0] + rr * k * 2, c[1] + rr * k * 2], outline=(120, 200, 255, a), width=3)
    g.rotulo(6800, -330, "fundo: a Câmara do Hélix no segundo da explosão (parada)", CINZA, 11, "ma")
    g.ilha(5400, 650, 5900, 720)
    g.item(5500, 610, "rel", (255, 200, 120))
    for i, (x, y) in enumerate(((5600, 520), (5700, 420), (5800, 320), (5880, 220))):
        g.d.rectangle(g.r(x, y, x + 80, y + 24), fill=(70, 80, 110), outline=CINZA)
        g.d.line([g.p(x + 40, y + 12), g.p(6800, 150)], fill=(255, 200, 120, 70), width=1)
    g.rotulo(5410, 760, "C1 Relógio: destroços em escada", TEXTO, 11)
    g.ilha(5950, 300, 6050, 340)
    g.item(6000, 270, "pont", (255, 200, 120))
    g.d.rectangle(g.r(6080, 420, 6380, 450), fill=(70, 80, 110), outline=CINZA)
    g.seta(6350, 470, 6120, 470, (255, 200, 120))
    g.rotulo(5960, 490, "C2 Ponteiro: voltar no tempo", TEXTO, 11)
    g.ilha(6420, 600, 6780, 680)
    g.item(6600, 560, "Rg32", LILAS)
    g.rotulo(6420, 700, "C3 memória jogável", TEXTO, 11)
    g.ilha(6850, 600, 7300, 680)
    g.lampada(7000, 450, 180)
    g.inimigo(6950, 560, "S")
    g.inimigo(7150, 560, "S")
    g.item(7250, 380, "N3", VERDE)
    g.rotulo(6860, 700, "C4 luz em certo t; Espelho; N3", TEXTO, 11)
    for x, y in ((7350, 520), (7500, 400), (7650, 470), (7800, 330), (7950, 420)):
        g.d.rectangle(g.r(x, y, x + 90, y + 24), fill=(70, 80, 110), outline=CINZA)
        g.seta(x + 45, y + 40, x + 85, y + 80, (255, 200, 120))
    g.d.line([g.p(7320, -200), g.p(7320, 700)], fill=(255, 140, 120), width=3)
    g.rotulo(7330, -180, "onda de choque (loop 10 s)", (255, 160, 140), 11)
    g.inimigo(7700, 200, "O")
    g.ilha(8000, 600, 8200, 680)
    g.item(8050, 560, "Rg33", LILAS)
    g.item(8150, 560, "L3", CIANO)
    g.rotulo(7340, 760, "C5 A Contagem: 1.200 px sobre destroços que voam", TEXTO, 11)
    # D
    g.ilha(8250, 600, 8800, 680)
    g.item(8280, 560, "L4", CIANO)
    cc = g.p(8550, 380)
    g.d.ellipse([cc[0] - 40, cc[1] - 40, cc[0] + 40, cc[1] + 40], outline=(200, 200, 220), width=2)
    g.d.polygon([(cc[0], cc[1] - 12), (cc[0] + 9, cc[1]), (cc[0], cc[1] + 12), (cc[0] - 9, cc[1])], fill=(157, 107, 255))
    g.rotulo(8260, 190, "D1 ponto zero: fragmento 4", TEXTO, 11)
    g.ilha(8800, 600, 10300, 660)
    g.ilha(8800, 260, 10300, 300, teto=True)
    for x in (9000, 9500, 10000):
        g.seta(x, 560, x, 330)
    for x in (9250, 9750):
        g.membrana(x, 300, 600)
    g.lampada(9600, 450, 150)
    g.inimigo(9350, 640, "R")
    g.inimigo(10150, 640, "R")
    for i, x in enumerate((9150, 9900, 10500)):
        g.item(x, 220 if x < 10300 else -350, f"×{i + 1}", (255, 120, 200))
    g.d.rectangle(g.r(10300, -700, 10650, 660), outline=BORDA, width=2)
    g.seta(10470, 500, 10470, -500)
    g.rotulo(8810, 700, "D2 perseguição invertida: o Eco inverte trechos, fecha Membranas, acende luzes", TEXTO, 11)
    g.rotulo(8810, 745, "D3 três alcances (×1, ×2, ×3): drenar o Eco enquanto ele abre a fenda", TEXTO, 11)
    g.ilha(10650, -700, 11000, -640)
    g.d.ellipse(g.r(10850, -820, 10950, -700), outline=CIANO, width=2)
    g.rotulo(10660, -600, "D4 fenda ao Hélix", CIANO, 11)
    OUT.mkdir(parents=True, exist_ok=True)
    img.save(OUT / "esboco_umbra.png")


def esboco_camara():
    img = Image.new("RGB", (1360, 1000), VAZIO)
    d = ImageDraw.Draw(img, "RGBA")
    d.text((20, 12), "Câmara Central: arena do Eco e Poço da Máquina (px de jogo)", fill=TEXTO, font=fonte(20, True))
    # arena 1600 × 900, escala 0,55
    k = 0.55
    ox, oy = 20, 80

    def p(x, y):
        return (ox + x * k, oy + y * k)

    d.rectangle([p(0, 0), p(1600, 900)], outline=BORDA, width=2)
    d.rectangle([p(0, 840), p(1600, 900)], fill=(60, 70, 96))
    for x0 in (300, 1100):
        d.rectangle([p(x0, 560), p(x0 + 200, 590)], fill=(80, 90, 120))
    c = p(800, 420)
    for rr in (300, 250):
        d.ellipse([c[0] - rr * k, c[1] - rr * k, c[0] + rr * k, c[1] + rr * k], outline=(120, 200, 255, 140), width=4)
    cores = [(150, 230, 120), (240, 170, 70), (255, 143, 208), (157, 107, 255)]
    import math
    for i, col in enumerate(cores):
        a = math.radians(-90 + 90 * i)
        s = (c[0] + math.cos(a) * 300 * k, c[1] + math.sin(a) * 300 * k)
        d.ellipse([s[0] - 10, s[1] - 10, s[0] + 10, s[1] + 10], fill=col)
    d.text(p(800, 450), "Máquina de Dobra\n(4 soquetes: Verdâmia, Ferrumgrado,\nNivária, Umbra)", fill=CINZA, font=fonte(12), anchor="mm", align="center")
    d.line([p(800, 0), p(800, 900)], fill=(255, 255, 255, 50), width=1)
    d.text(p(810, 20), "eixo do espelho (Ato I)", fill=CINZA, font=fonte(11))
    d.ellipse([p(360, 790), p(400, 840)], fill=CIANO)
    d.ellipse([p(1200, 790), p(1240, 840)], fill=(192, 75, 255))
    d.text(p(330, 760), "Daymon", fill=CIANO, font=fonte(12))
    d.text(p(1180, 760), "Eco (espelhado, 0,8 s)", fill=(220, 150, 255), font=fonte(12))
    d.text(p(20, 920), "Arena 1.600 × 900 · chão em y 840 · plataformas suspensas 200 px em y 560 · câmera fixa", fill=TEXTO, font=fonte(12))
    linhas = [
        "Ato I · Espelho: ciclo Lince > Espectro > Autômato > Yeti > Lince; humano não é copiado",
        "Ato II · Quatro Mundos: dobras de 14 s (Verdâmia, Ferrumgrado, Nivária, Umbra); núcleo exposto 2,5 s",
        "          Dobras Duplas nos últimos 30%: metade da arena em cada mundo, costura andando",
        "Ato III · Colapso: Poço da Máquina, vazio subindo a 90 px/s; golpe final humano (6 tiros carregados)",
        "Final · A Inversão: tela dividida, segurar E, estender a mão (sem derrota)",
    ]
    for i, t in enumerate(linhas):
        d.text((20, 625 + i * 22), t, fill=TEXTO, font=fonte(13))
    # poço 900 × 3.200, escala 0,26
    k2 = 0.26
    px, py = 960, 80

    def q(x, y):
        return (px + x * k2, py + y * k2)

    d.rectangle([q(0, 0), q(900, 3200)], outline=BORDA, width=2)
    trechos = [("Umbra · Espectro", (157, 107, 255)), ("Nivária · Yeti", (255, 143, 208)),
               ("Ferrumgrado · Autômato", (240, 170, 70)), ("Verdâmia · Lince", (150, 230, 120))]
    for i, (nome, col) in enumerate(trechos):
        y0 = i * 800
        d.rectangle([q(0, y0), q(900, y0 + 800)], fill=col + (28,))
        d.text(q(20, y0 + 20), nome, fill=col, font=fonte(12, True))
    for y in range(2450, 3150, 140):
        d.rectangle([q(60 if (y // 140) % 2 else 780, y), q(120 if (y // 140) % 2 else 840, y + 100)], fill=(90, 130, 80))
    for x in range(120, 800, 170):
        d.rectangle([q(x, 1680), q(x + 60, 1700)], fill=(200, 140, 60))
        d.ellipse([q(x + 20, 1700), q(x + 40, 1720)], fill=(240, 170, 70))
    for x, y in ((200, 1000), (600, 1150), (300, 1350), (700, 1500)):
        d.ellipse([q(x - 15, y - 15), q(x + 15, y + 15)], outline=(255, 143, 208), width=2)
    for y in range(80, 800, 160):
        d.rectangle([q(100, y), q(800, y + 16)], fill=(60, 50, 110), outline=(157, 107, 255))
    d.rectangle([q(0, 3120), q(900, 3200)], fill=(12, 9, 24), outline=(192, 75, 255))
    d.text(q(450, 3150), "vazio subindo", fill=(220, 150, 255), font=fonte(11), anchor="mm")
    d.ellipse([q(400, -20), q(500, 60)], fill=(192, 75, 255))
    d.text(q(560, 10), "Eco (núcleo)", fill=(220, 150, 255), font=fonte(11))
    d.text((px, py + 3200 * k2 + 10), "Poço da Máquina 900 × 3.200", fill=TEXTO, font=fonte(12))
    img.save(OUT / "esboco_camara_central.png")


if __name__ == "__main__":
    esboco_umbra()
    esboco_camara()
    print("esboços em", OUT.relative_to(ROOT))
