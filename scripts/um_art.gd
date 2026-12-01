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

static var _cache := {}


## Glifo do destino Umbra no Arco: uma onda invertida (o pico para baixo), o mesmo sinal da calibração.
## Célula de 192 × 256, como as da PT13 (o seletor desenha com 140 px de altura). Provisório até a UM90.
static func glyph(lit: bool) -> Texture2D:
	var key := "glifo_%s" % lit
	if _cache.has(key):
		return _cache[key]
	var img := Image.create(192, 256, false, Image.FORMAT_RGBA8)
	var c := UNIVERSO.lightened(0.25) if lit else Color("4b5a72")
	var dark := Color("1d2a3c")
	for pass_i in 2:
		var col := dark if pass_i == 0 else c
		var w := 6 if pass_i == 0 else 3
		var prev := Vector2.INF
		for i in 121:
			var s := float(i) / 120.0
			# meia onda para cima, uma descida funda no meio (o pico invertido) e outra meia onda
			var y := 128.0 - 34.0 * sin(s * TAU * 1.5) * (1.0 if absf(s - 0.5) > 0.17 else -2.2)
			var p := Vector2(22.0 + s * 148.0, y)
			if prev != Vector2.INF:
				_line(img, prev, p, col, w)
			prev = p
		_ring(img, Vector2(96, 128), 70.0, col, w - 1)
	var tex := ImageTexture.create_from_image(img)
	_cache[key] = tex
	return tex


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
