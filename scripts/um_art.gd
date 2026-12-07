class_name UmArt
extends RefCounted
## Umbra (Fase 4): paleta e desenhos provisórios por código, até a arte do lote UM chegar
## (colaboracao/pedidos/UM_lote1_fichas.md e UM_lote2_producao.md). Os números de jogo estão no roteiro
## (docs/fases/umbra_final/roteiro_fase4_e_final.md); as cores, na paleta proposta para a UM00.

const VAZIO := [Color("07060f"), Color("120e24"), Color("2a1b4d")]
const ROCHA := [Color("1a1730"), Color("2c2650"), Color("4a3f7a")]
const BORDA := Color("b98cff")           # borda das superfícies onde se pousa (chão e teto)
const MEMBRANA := Color("8b5cf6")
const TECIDO := [Color("1c1538"), Color("3b2b70")]
const LUZ := Color("ffe9a8")             # luz estrangeira: o perigo do universo
const HALO := Color("ffd27a")
const PERIGO := Color("e0303a")
const CIANO := Color("39e6ff")           # marca do Traje Âncora (só no Daymon e no Espectro)
const UNIVERSO := Color("9d6bff")        # cor do destino no Arco

# Espectro (decisão D09: manto com capuz, sem pernas, azul-noite) e Sombra Imitadora (preto-violeta, olhos vermelhos)
const MANTO := [Color("1c2944"), Color("4c658b"), Color("a8b8f0")]   # UM01 aprovada: miolo, plano médio, recorte frio
const FORRO := Color("101923")
const SOMBRA := [Color("0c0814"), Color("1a1226"), Color("2e2140")]

# Arte do lote UM e do EC (tools/import_umbra.py): webp em meia resolução. As folhas foram desenhadas com
# D = 400 px e projetam a K = 0,2275 (Daymon com 91 px); com a textura em 0,5, o nó usa NODE = 0,455.
# Os fundos e o terreno (UM50–UM59) foram pintados a 2×: em 0,5 já estão na escala do jogo.
## Umbra 2.0: os capítulos da fase (até que x vai cada um) e o tom de cada ambiente, para que um não se pareça
## com o outro: terreno (modula a rocha), fundo (modula o vazio e as ilhas), névoa (véu sobre o fundo), "vira"
## (ilhas do fundo de cabeça para baixo, no capítulo da Inversão) e "jardim" (a pintura UM52 no fundo).
const CAPITULOS := [
	{"fim": 2550.0, "nome": "Chegada", "terreno": Color(1, 1, 1), "fundo": Color(1, 1, 1), "nevoa": Color(0.3, 0.3, 0.6, 0.0), "vira": 0.0, "jardim": 0.0},
	{"fim": 5700.0, "nome": "Inversão", "terreno": Color(0.84, 0.86, 1.12), "fundo": Color(0.72, 0.8, 1.2), "nevoa": Color(0.25, 0.35, 0.9, 0.16), "vira": 1.0, "jardim": 0.0},
	{"fim": 8800.0, "nome": "A luz", "terreno": Color(1.14, 1.0, 0.84), "fundo": Color(1.25, 1.0, 0.72), "nevoa": Color(1.0, 0.72, 0.35, 0.16), "vira": 0.0, "jardim": 0.0},
	{"fim": 11450.0, "nome": "A Sombra", "terreno": Color(0.6, 0.62, 0.72), "fundo": Color(0.38, 0.4, 0.52), "nevoa": Color(0.0, 0.0, 0.02, 0.42), "vira": 0.0, "jardim": 0.0},
	{"fim": 14050.0, "nome": "Atravessar", "terreno": Color(1.04, 0.82, 1.1), "fundo": Color(1.1, 0.66, 1.15), "nevoa": Color(0.75, 0.2, 0.75, 0.16), "vira": 0.0, "jardim": 0.0},
	{"fim": 18600.0, "nome": "Os Faróis", "terreno": Color(0.92, 1.0, 1.0), "fundo": Color(0.85, 1.0, 1.0), "nevoa": Color(0.2, 0.5, 0.5, 0.06), "vira": 0.0, "jardim": 1.0},
	{"fim": 24000.0, "nome": "O Instante", "terreno": Color(1.1, 0.94, 0.86), "fundo": Color(1.1, 0.82, 0.66), "nevoa": Color(0.9, 0.45, 0.15, 0.1), "vira": 0.0, "jardim": 0.0},
	{"fim": 1.0e9, "nome": "O Coração", "terreno": Color(1.06, 0.84, 0.9), "fundo": Color(1.0, 0.62, 0.7), "nevoa": Color(0.6, 0.05, 0.15, 0.14), "vira": 0.0, "jardim": 0.0},
]
const CAP_MISTURA := 350.0      # px de cada lado da divisa em que um ambiente se mistura com o seguinte


static func capitulo(x: float) -> int:
	for i in CAPITULOS.size():
		if x < float(CAPITULOS[i]["fim"]):
			return i
	return CAPITULOS.size() - 1


## Valor de uma chave do ambiente no x dado, misturado perto das divisas (Color ou float).
static func ambiente(x: float, chave: String) -> Variant:
	var i := capitulo(x)
	var a: Variant = CAPITULOS[i][chave]
	var fim := float(CAPITULOS[i]["fim"])
	var ini := float(CAPITULOS[i - 1]["fim"]) if i > 0 else -1.0e9
	if i + 1 < CAPITULOS.size() and x > fim - CAP_MISTURA:
		var k := smoothstep(fim - CAP_MISTURA, fim + CAP_MISTURA, x)
		return lerp(a, CAPITULOS[i + 1][chave], k)
	if i > 0 and x < ini + CAP_MISTURA:
		var k2 := smoothstep(ini - CAP_MISTURA, ini + CAP_MISTURA, x)
		return lerp(CAPITULOS[i - 1][chave], a, k2)
	return a


const K := 0.2275
const IMPORT := 0.5
const NODE := K / IMPORT
static var _tex := {}


## Textura importada pelo nome do PNG original ("UM10_idle", "EC100_idle").
static func tex(nome: String) -> Texture2D:
	if not _tex.has(nome):
		var dir := "res://assets/camara/" if nome.begins_with("EC") or nome.begins_with("CC") else "res://assets/umbra/"
		if nome.begins_with("CC7"):
			dir = "res://assets/camara/historia/"      # quadros de história (CC70–CC72), em resolução cheia
		_tex[nome] = load(dir + nome + ".webp")
	return _tex[nome]


## Quadro de história (CC70–CC72, 1.920 × 1.080) cobrindo a tela, com o movimento lento de câmera das entregas:
## de/para = [centro em px da imagem, zoom relativo ao quadro cheio], k de 0 a 1. Um retângulo da imagem (recorte)
## pode substituir a imagem inteira (a UM54 do fecho da Inversão).
## Devolve [canto superior esquerdo em px da imagem, escala]: um ponto da imagem vai para (ponto − canto) × escala.
static func quadro(ci: CanvasItem, nome: String, sz: Vector2, k: float, de: Array, para: Array, alfa := 1.0,
		recorte := Rect2()) -> Array:
	var tx := tex(nome)
	if tx == null:
		return [Vector2.ZERO, 1.0]
	var base := recorte if recorte.size != Vector2.ZERO else Rect2(Vector2.ZERO, Vector2(1920, 1080))
	var s := smoothstep(0.0, 1.0, clampf(k, 0.0, 1.0))
	var c: Vector2 = (de[0] as Vector2).lerp(para[0], s)
	var z: float = lerpf(float(de[1]), float(para[1]), s)
	var esc := maxf(sz.x / base.size.x, sz.y / base.size.y) * z
	# o centro não deixa a borda da imagem aparecer
	var meia := sz / esc / 2.0
	c.x = clampf(c.x, base.position.x + meia.x, base.end.x - meia.x)
	c.y = clampf(c.y, base.position.y + meia.y, base.end.y - meia.y)
	var px := tx.get_size() / (Vector2(1920, 1080) if recorte.size == Vector2.ZERO else Vector2(3200, 1440))
	var src := Rect2((c - meia) * px, meia * 2.0 * px)
	ci.draw_texture_rect_region(tx, Rect2(Vector2.ZERO, sz), src, Color(1, 1, 1, alfa))
	return [c - meia, esc]


## Uma célula da folha: tamanho e índice em pixels do original (a região é convertida para a textura importada).
static func cell(nome: String, i: int, cw: float, ch: float, cols: int, row := -1) -> AtlasTexture:
	var t := tex(nome)
	var esc := t.get_width() / float(cols * cw)        # 0,5 nas folhas; 1,0 no que ficou em resolução cheia
	var a := AtlasTexture.new()
	a.atlas = t
	var cx := i % cols if row < 0 else i
	var cy := floori(float(i) / cols) if row < 0 else row
	a.region = Rect2(Vector2(cx * cw, cy * ch) * esc, Vector2(cw, ch) * esc)
	a.filter_clip = true
	return a


## Animação de uma fileira (row) ou de uma sequência em ordem de leitura (row = -1, a partir de first).
static func add_anim(sf: SpriteFrames, anim: String, nome: String, n: int, cw: float, ch: float, cols: int, fps: float,
		loop: bool, row := -1, first := 0) -> void:
	if not sf.has_animation(anim):
		sf.add_animation(anim)
	sf.set_animation_speed(anim, fps)
	sf.set_animation_loop(anim, loop)
	for k in n:
		if row >= 0:
			sf.add_frame(anim, cell(nome, first + k, cw, ch, cols, row))
		else:
			sf.add_frame(anim, cell(nome, first + k, cw, ch, cols))


## Sprite animado com a âncora (pixels do original) na origem do nó, na escala de jogo.
static func anim_sprite(sf: SpriteFrames, ancora: Vector2, esc := NODE) -> AnimatedSprite2D:
	var s := AnimatedSprite2D.new()
	s.sprite_frames = sf
	s.centered = false
	s.offset = -ancora * IMPORT
	s.scale = Vector2.ONE * esc
	return s


## Efeito de uma vez só (folhas EC106 e afins): toca a fileira e some. esc é o fator sobre o original.
static func efeito(pai: Node, nome: String, linha: int, n: int, cw: float, ch: float, cols: int, pivo: Vector2,
		esc: float, fps: float, pos: Vector2, rot := 0.0, z := 20, laco := false) -> AnimatedSprite2D:
	var sf := SpriteFrames.new()
	sf.remove_animation("default")
	add_anim(sf, "fx", nome, n, cw, ch, cols, fps, laco, linha)
	var s := anim_sprite(sf, pivo, esc / IMPORT)
	s.position = pos
	s.rotation = rot
	s.z_index = z
	pai.add_child(s)
	s.play("fx")
	if not laco:
		s.animation_finished.connect(s.queue_free)
	return s


## Sprite de uma célula, com a âncora na origem.
static func sprite(nome: String, i: int, cw: float, ch: float, cols: int, ancora: Vector2, esc := NODE) -> Sprite2D:
	var s := Sprite2D.new()
	s.texture = cell(nome, i, cw, ch, cols)
	s.centered = false
	s.offset = -ancora * IMPORT
	s.scale = Vector2.ONE * esc
	return s


## Glifo do destino Umbra no Arco: uma onda invertida (o pico para baixo), o mesmo sinal da calibração.
## Célula de 192 × 256, como as da PT13 (o seletor desenha com 140 px de altura). Provisório até a UM90.
## Glifo de Umbra no Arco (UM90): célula de 192 × 256, quadro 1 apagado e 2 aceso, pivô (96, 128).
static func glyph(lit: bool) -> Texture2D:
	return cell("UM90_glifo", 1 if lit else 0, 192, 256, 2)


## Desenha a célula i de uma folha em dest (já em pixels do jogo).
static func draw_cell(ci: CanvasItem, nome: String, i: int, cw: float, ch: float, cols: int, dest: Rect2,
		mod := Color.WHITE) -> void:
	var t := tex(nome)
	var esc := t.get_width() / float(cols * cw)
	var src := Rect2(Vector2((i % cols) * cw, floori(float(i) / cols) * ch) * esc, Vector2(cw, ch) * esc)
	ci.draw_texture_rect_region(t, dest, src, mod)


static func _line(img: Image, a: Vector2, b: Vector2, c: Color, w: int) -> void:
	var n := int(a.distance_to(b)) + 1
	for i in n + 1:
		var p := a.lerp(b, float(i) / n)
		_dot(img, p, c, w)


static func _ring(img: Image, c: Vector2, r: float, col: Color, w: int) -> void:
	for i in 360:
		var a := TAU * i / 360.0
		if i % 30 < 18:        # anel tracejado
			_dot(img, c + Vector2(cos(a), sin(a)) * r, col, w)


static func _dot(img: Image, p: Vector2, c: Color, w: int) -> void:
	var h := w / 2.0
	for dx in range(int(-h), int(h) + 1):
		for dy in range(int(-h), int(h) + 1):
			var x := int(p.x) + dx
			var y := int(p.y) + dy
			if x >= 0 and y >= 0 and x < img.get_width() and y < img.get_height():
				img.set_pixel(x, y, c)


## Manto do Espectro (e da Sombra Imitadora): desenhado em pé, olhando para a direita, com os "pés" (a ponta
## mais baixa do manto flutua 8 px acima do apoio) em `base`. O chamador põe a transformação (espelho e inversão).
## k: dicionário com mov (0–1, corrida), plan (0–1, planando), alpha, toque (0–1), cols, olhos, costura.
static func draw_manto(ci: CanvasItem, base: Vector2, t: float, k: Dictionary) -> void:
	var cols: Array = k.get("cols", MANTO)
	var a: float = k.get("alpha", 1.0)
	var mov: float = k.get("mov", 0.0)
	var plan: float = k.get("plan", 0.0)
	var lean := -6.0 * mov                         # inclina para a frente correndo
	var hem_w := 15.0 + 9.0 * plan                 # o manto abre quando plana
	var hem_y := base.y - 8.0
	var top := base.y - 56.0
	var shoulder_y := base.y - 40.0
	var body := PackedVector2Array()
	# lado de trás (esquerda), de cima para baixo
	body.append(Vector2(base.x - 3.0 + lean * 0.2, top))
	body.append(Vector2(base.x - 11.0 + lean * 0.4, top + 6.0))
	body.append(Vector2(base.x - 13.0 - plan * 4.0, shoulder_y))
	body.append(Vector2(base.x - hem_w - 3.0 * mov, hem_y - 6.0))
	# três pontas da barra, cada uma balançando numa fase
	for i in 3:
		var s := float(i) / 2.0
		var x := base.x - hem_w + s * hem_w * 2.0 - 4.0 * mov
		var sw := sin(t * (5.0 + i) + i * 1.7) * (2.0 + 3.0 * mov)
		body.append(Vector2(x - 4.0 + sw, hem_y + 1.0))
		body.append(Vector2(x + sw - 6.0 * mov, hem_y + 7.0 + 2.0 * sin(t * 3.0 + i)))
		body.append(Vector2(x + 4.0 + sw, hem_y + 1.0))
	body.append(Vector2(base.x + hem_w - 2.0 * mov, hem_y - 6.0))
	body.append(Vector2(base.x + 12.0 + plan * 4.0 + lean * 0.3, shoulder_y))
	body.append(Vector2(base.x + 12.0 + lean, top + 9.0))
	body.append(Vector2(base.x + 6.0 + lean, top + 1.0))
	if k.get("contorno", false):
		# luz fria em volta do manto: sem ela o azul-noite some no vazio (paliativo até a UM10)
		var ring := body.duplicate()
		ring.append(body[0])
		ci.draw_polyline(ring, Color(0.55, 0.68, 1.0, 0.45 * a), 3.0, true)
	ci.draw_colored_polygon(body, Color(cols[1], a))
	# sombra do volume (lado de trás) e capuz
	var back := PackedVector2Array([body[0], body[1], body[2], body[3], Vector2(base.x - 2.0, hem_y - 4.0), Vector2(base.x - 1.0, top + 10.0)])
	ci.draw_colored_polygon(back, Color(cols[0], a))
	if k.get("contorno", false):
		# recorte azul-gelo (UM00: o manto escuro só tinha 11–28% do contorno legível no vazio; a UM01 traz o definitivo)
		var rim := body.duplicate()
		rim.append(body[0])
		ci.draw_polyline(rim, Color(MANTO[2], 0.9 * a), 1.8, true)
	var hood := PackedVector2Array()
	var hc := Vector2(base.x + 3.0 + lean * 0.8, top + 12.0)
	for i in 14:
		var ang := PI * 0.95 + PI * 1.1 * i / 13.0
		hood.append(hc + Vector2(cos(ang) * 10.0, sin(ang) * 11.0))
	ci.draw_colored_polygon(hood, Color(FORRO if cols == MANTO else cols[0].darkened(0.3), a))
	# luz de recorte num lado só (DA-02 R10)
	ci.draw_line(body[body.size() - 1], body[body.size() - 3], Color(cols[2], a * 0.9), 2.0, true)
	ci.draw_line(body[body.size() - 3], body[body.size() - 4], Color(cols[2], a * 0.7), 2.0, true)
	if k.get("costura", true):
		var cy := Color(CIANO, a * 0.85)
		ci.draw_line(Vector2(base.x + 9.0 + lean, shoulder_y - 4.0), Vector2(base.x - 6.0, hem_y - 3.0), cy, 1.6, true)
		ci.draw_line(Vector2(base.x + 11.0 + lean * 0.5, hem_y - 14.0), Vector2(base.x + hem_w - 4.0, hem_y - 4.0), Color(cy, cy.a * 0.7), 1.3, true)
	var eye: Color = k.get("olhos", CIANO)
	var blink := 1.0 if fmod(t, 4.3) > 0.12 else 0.2
	for ox in [2.0, 8.0]:
		var e := Vector2(hc.x + ox - 2.0, hc.y + 1.0)
		_oval(ci, e, 1.8, 2.6 * blink, Color(eye, a))
	var toque: float = k.get("toque", 0.0)
	if toque > 0.0:
		# mão longa e fina saindo da manga: alcance de 70 px à frente do centro do corpo
		var sh := Vector2(base.x + 10.0, shoulder_y + 4.0)
		var tip := sh + Vector2(10.0 + 52.0 * toque, -2.0)
		ci.draw_line(sh, tip, Color(cols[2], a), 3.0, true)
		for f in 3:
			ci.draw_line(tip, tip + Vector2(6.0, -4.0 + f * 4.0), Color(cols[2].lightened(0.2), a), 1.5, true)


static func _oval(ci: CanvasItem, c: Vector2, rx: float, ry: float, col: Color) -> void:
	var pts := PackedVector2Array()
	for i in 10:
		var ang := TAU * i / 10.0
		pts.append(c + Vector2(cos(ang) * rx, sin(ang) * ry))
	ci.draw_colored_polygon(pts, col)


## Fumaça da Exposição (UM12 provisória): nível 0–1 do medidor.
static func draw_exposicao(ci: CanvasItem, base: Vector2, t: float, nivel: float) -> void:
	if nivel <= 0.05:
		return
	var n := int(4 + nivel * 10)
	for i in n:
		var s := fmod(t * (0.9 + 0.1 * i) + i * 0.37, 1.0)
		var x := base.x + sin(i * 2.3) * 13.0 + sin(t * 3.0 + i) * 3.0
		var y := base.y - 10.0 - s * 60.0
		ci.draw_circle(Vector2(x, y), 2.0 + 3.0 * s, Color(1, 1, 1, (1.0 - s) * 0.35 * nivel))
	if nivel > 0.6:
		var pulse := 0.5 + 0.5 * sin(t * 18.0)
		ci.draw_arc(base + Vector2(0, -32), 24.0, 0, TAU, 24, Color(1, 1, 1, 0.25 * pulse * nivel), 2.0, true)
