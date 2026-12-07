"""Importa a arte aprovada de Umbra (lote 2: UM10–UM90), do Eco final (lote 3: EC100–EC107) e da Câmara
(CC50 em diante; os quadros de história CC70–CC72 vão inteiros para assets/camara/historia) para o jogo,
sem tocar nos originais em colaboracao/entregas/.

uso: python3 tools/import_umbra.py

- Cada folha de produção vira um webp sem perdas em meia resolução (0,5), com o mesmo nome do PNG:
  assets/umbra/UM10_idle.webp, assets/camara/EC100_idle.webp... As pranchas de revisão (_cena, _comparacao,
  _quadros) ficam de fora.
- Escala de jogo: as folhas foram desenhadas com D = 400 px e projetam a 0,2275 (Daymon com 91 px). Com a textura
  em 0,5, o nó usa 0,455 (UmArt.NODE). Os fundos e o terreno (UM50–UM59) foram pintados a 2×: em 0,5 já ficam na
  escala do jogo (nó a 1,0). O glifo e os ícones da UM90 ficam em resolução cheia.
- O SHA-256 de cada PNG é conferido contra o ENTREGA.md da entrega; se não bater, o script para.
"""
import hashlib
import re
import sys
from pathlib import Path

from PIL import Image

ROOT = Path(__file__).resolve().parents[1]
SRC = ROOT / "colaboracao/entregas"
REVISAO = ("_cena", "_comparacao", "_quadros")


def sha(p: Path) -> str:
    return hashlib.sha256(p.read_bytes()).hexdigest()


def main() -> int:
    ids = sorted([d.name for d in SRC.iterdir() if d.is_dir() and re.fullmatch(r"UM[1-9]\d|EC10[0-9]|CC[5-7]\d", d.name)])
    total = 0
    for i in ids:
        pasta = SRC / i
        doc = (pasta / "ENTREGA.md").read_text(encoding="utf-8")
        hashes = set(re.findall(r"[0-9a-f]{64}", doc))
        out = ROOT / ("assets/camara" if i[:2] in ("EC", "CC") else "assets/umbra")
        out.mkdir(parents=True, exist_ok=True)
        for js in pasta.glob("*_ancoras.json"):     # âncoras dos quadros, lidas pelo jogo
            (out / js.name).write_bytes(js.read_bytes())
        for png in sorted(pasta.glob("*.png")):
            if any(png.stem.endswith(s) for s in REVISAO):
                continue
            dest = (out / "historia" if i[:3] == "CC7" else out) / (png.stem + ".webp")
            if dest.exists() and dest.stat().st_mtime > png.stat().st_mtime:
                continue                       # já importada
            h = sha(png)
            if h not in hashes:
                print(f"SHA-256 de {png.relative_to(ROOT)} não confere com o ENTREGA.md")
                return 1
            im = Image.open(png)
            im = im.convert("RGBA") if im.mode in ("RGBA", "LA", "P") else im.convert("RGB")
            # o glifo do portal e os ícones do HUD (UM90) ficam em resolução cheia: são pequenos e desenhados na tela
            if i[:3] == "CC7":
                # quadros de história (CC70–CC72): telas inteiras de 1.920 × 1.080, em resolução cheia e com perdas leves
                meia = im
                dest.parent.mkdir(parents=True, exist_ok=True)
                meia.save(dest, "WEBP", quality=92, method=6)
            else:
                meia = im if i == "UM90" else im.resize((im.width // 2, im.height // 2), Image.LANCZOS)
                meia.save(dest, "WEBP", lossless=True, quality=100, method=6)
            total += 1
            print(f"{png.name:32s} {im.width}×{im.height} -> {dest.relative_to(ROOT)} {meia.width}×{meia.height}")
    print(f"{total} folhas importadas")
    return 0


if __name__ == "__main__":
    sys.exit(main())
