@tool
class_name NivBack
extends Node2D
## Fundo próximo de Nivária, atrás do terreno: paredes de rocha da Caverna de Cristal e da Arena
## (com cristais apoiados no chão, azuis na caverna) e as ruínas da estação de observação no Cume (GL00).
## Tudo vem dos nós da cena (Fundos e Decoracao), lidos pelo Nivaria.

## Folha de cristais do GL22 (tools/import_gl_nivaria.py, lote3), na ordem de NivPonto.modelo.
const CRISTAIS := preload("res://assets/nivaria/gl/cristais.png")
## Pintura da gruta do início (GL21): monstros presos no gelo.
const GRUTA := preload("res://assets/nivaria/gl/gruta.png")
const GRUTA_ESCALA := 1.2                        # unidades do mundo por pixel da pintura
const GRUTA_CENTRO := Vector2(560, 120)          # ponto do mundo onde fica o meio da pintura
const GRUTA_COR := Color(0.78, 0.84, 0.95, 0.92)  # um pouco escurecida: a fase na frente continua legível
## Paredes do poço do elevador (GL32): repete espelhada para baixo.
const POCO := preload("res://assets/nivaria/gl/fundo_poco.png")
const POCO_ESCALA := 0.62
const POCO_COR := Color(0.8, 0.85, 0.95, 1.0)
## Peças soltas do GL5 (tools/import_gl_nivaria.py).
const RUINA := preload("res://assets/nivaria/gl/props/ruina_estacao.png")
const CRISTAL_GRANDE := preload("res://assets/nivaria/gl/props/cristal_grande.png")
## Objetos (NivPonto.objeto): arquivo, largura no mundo com escala 1, pendurado no teto?
const OBJETOS := [["pinheiro", 150.0, false], ["pedra_neve", 170.0, false], ["arco_gelo", 280.0, false],
	["braseiro", 80.0, false], ["ponte_corda", 260.0, false], ["tronco_plataforma", 230.0, false],
	["barreira_arena", 170.0, false], ["estalactites", 190.0, true]]
static var _obj_tex := {}
## azul claro, roxo, verde-água, rosa, azul escuro, branco, âmbar, roxo e azul (lote3.json)
const CRISTAL := [Rect2(0, 0, 158, 240), Rect2(162, 0, 173, 187), Rect2(339, 0, 177, 195), Rect2(520, 0, 159, 225),
	Rect2(683, 0, 194, 186), Rect2(881, 0, 168, 203), Rect2(1053, 0, 159, 212), Rect2(1216, 0, 178, 210)]
const CRISTAL_BRILHO := [Color(0.4, 0.8, 1.0), Color(0.62, 0.42, 1.0), Color(0.25, 0.95, 0.8), Color(1.0, 0.4, 0.8),
	Color(0.3, 0.5, 1.0), Color(0.85, 0.92, 1.0), Color(1.0, 0.7, 0.3), Color(0.5, 0.6, 1.0)]

var niv: Nivaria
## No jogo, a arte de fundo da caverna faz a parede do fundo: a desenhada não aparece.
var see_through := false


func _ready() -> void:
	queue_redraw()


func _draw() -> void:
	if niv == null or niv.geo.is_empty():
		return
	var g: Dictionary = niv.geo
	if Engine.is_editor_hint():
		# no editor não há céu nem parallax: um fundo escuro ajuda a ler a fase
		draw_rect(niv.limites, Color("0B0F1E"))
	var rng := RandomNumberGenerator.new()
	rng.seed = 1777
	for f in g["far_rocks"]:
		var m := NivRocha.fundo(f["poly"], f["cor"])
		RenderingServer.canvas_item_add_triangle_array(get_canvas_item(), m["idx"], m["pts"], m["cols"])
		match f.get("arte", ""):
			"gruta":
				_gruta(f["poly"])
			"poco":
				_poco(f["poly"])
	for st: Vector2 in g["stations"]:
		_station(st)
	var hollow: PackedVector2Array = g["hollow"]
	if Engine.is_editor_hint() and hollow.size() > 2:
		draw_colored_polygon(hollow, Color("10284A"))
	for bk in g["backs"]:
		if bk["mouth"] and hollow.size() > 2:
			continue      # a caverna irregular não usa a parede retangular
		_cave_wall(bk["r"], bk["mouth"], rng)
	# cristais no chão da caverna e da arena, sempre apoiados no piso
	for c in g["crystals"]:
		_crystal(c[0], c[1], c[2], hollow.size() > 2 and Geometry2D.is_point_in_polygon(c[0] - Vector2(0, 20), hollow))
	for ob in g.get("objects", []):
		_objeto(ob[0], ob[1], ob[2])


## A pintura cobre o polígono em coordenadas do mundo; fora dela, repete espelhada.
func _gruta(poly: PackedVector2Array) -> void:
	texture_repeat = CanvasItem.TEXTURE_REPEAT_MIRROR
	var tam := GRUTA.get_size() * GRUTA_ESCALA
	var canto := GRUTA_CENTRO - tam / 2.0
	var uvs := PackedVector2Array()
	for p in poly:
		uvs.append((p - canto) / tam)
	draw_colored_polygon(poly, GRUTA_COR, uvs, GRUTA)


## Poço do elevador: a pintura repete (espelhada) a partir do canto de cima à esquerda do polígono.
func _poco(poly: PackedVector2Array) -> void:
	texture_repeat = CanvasItem.TEXTURE_REPEAT_MIRROR
	var tam := POCO.get_size() * POCO_ESCALA
	var canto := Vector2(INF, INF)
	for p in poly:
		canto = Vector2(minf(canto.x, p.x), minf(canto.y, p.y))
	var uvs := PackedVector2Array()
	for p in poly:
		uvs.append((p - canto) / tam)
	draw_colored_polygon(poly, POCO_COR, uvs, POCO)


func _cave_wall(r: Rect2, mouth: bool, rng: RandomNumberGenerator) -> void:
	if mouth:
		# bocas da caverna: a parede do fundo abre para fora, irregular, até o chão
		var wall := PackedVector2Array([Vector2(r.position.x, r.position.y), Vector2(r.end.x, r.position.y),
			Vector2(r.end.x + 30, r.position.y + 120), Vector2(r.end.x + 5, r.position.y + 260), Vector2(r.end.x + 60, r.position.y + 400), Vector2(r.end.x + 90, r.position.y + 500),
			Vector2(r.end.x + 90, r.end.y), Vector2(r.position.x - 90, r.end.y), Vector2(r.position.x - 90, r.position.y + 500),
			Vector2(r.position.x - 55, r.position.y + 390), Vector2(r.position.x - 10, r.position.y + 260), Vector2(r.position.x - 35, r.position.y + 120)])
		if see_through:
			return      # no jogo, a arte da caverna (que entra aos poucos) faz a parede do fundo
		draw_colored_polygon(wall, Color("161B2E"))
		draw_polyline(PackedVector2Array([wall[0], wall[11], wall[10], wall[9], wall[8]]), Color(Nivaria.C_ROCHA[2], 0.5), 3.0)
		draw_polyline(PackedVector2Array([wall[1], wall[2], wall[3], wall[4], wall[5]]), Color(Nivaria.C_ROCHA[2], 0.5), 3.0)
	else:
		draw_rect(r, Color("161B2E"))
	# blocos de rocha ao fundo, mais claros no meio da sala
	var x := r.position.x
	while x < r.end.x:
		var w := rng.randf_range(90, 200)
		var top := rng.randf_range(r.position.y + 120, maxf(r.position.y + 121, r.end.y - 160))
		var pts := PackedVector2Array([Vector2(x, r.end.y), Vector2(x + w * 0.1, top + 30), Vector2(x + w * 0.45, top),
			Vector2(x + w * 0.85, top + 40), Vector2(x + w, r.end.y)])
		draw_colored_polygon(pts, Color(Nivaria.C_ROCHA[1], 0.45))
		draw_line(pts[1], pts[2], Color(Nivaria.C_ROCHA[2], 0.3), 2.0)
		x += w * rng.randf_range(0.6, 0.9)
	# estalactites ao fundo, presas ao teto
	x = r.position.x + 20
	while x < r.end.x - 20:
		var h := rng.randf_range(30, 110)
		var w2 := rng.randf_range(14, 30)
		draw_colored_polygon(PackedVector2Array([Vector2(x - w2 / 2, r.position.y), Vector2(x + w2 / 2, r.position.y), Vector2(x, r.position.y + h)]), Color(Nivaria.C_GELO[0], 0.55))
		x += rng.randf_range(50, 120)


func _crystal(base: Vector2, s: float, modelo: int, blue := false) -> void:
	var m := modelo - 1
	if m < 0:
		# automático: as oito cores se alternam (na caverna e na arena, mais azuis e roxos)
		var opts: Array = [0, 1, 4, 7, 2, 0, 3, 1, 5, 4, 6, 7] if blue else [0, 2, 5, 1, 7, 3, 4, 6]
		m = opts[absi(int(base.x / 37.0) + int(base.y / 53.0)) % opts.size()]
	if m == 10:
		_cristal_grande(base, s)
		return
	m %= CRISTAL.size()
	var r: Rect2 = CRISTAL[m]
	var chao := niv.ground_at(base)
	# só aparece inteiro: em ladeira forte, na beirada ou encostado numa parede ficaria torto ou cortado
	var meia := r.size.x * s / 5.0
	for l: float in [-1.0, 1.0]:
		if absf(chao[1]) > 0.3 or niv._buried(chao[0] + Vector2(l * meia, -30)) or not niv._buried(chao[0] + Vector2(l * meia, 18)):
			return
	if not Engine.is_editor_hint():
		var cor: Color = CRISTAL_BRILHO[m]
		cor.a = 0.32
		var g := Art.glow(cor, r.size.y * 0.5 * s)
		g.position = chao[0] + Vector2(0, -r.size.y * 0.22 * s)
		add_child(g)
	# a base de neve da arte fica enterrada: o cristal sai do chão, não flutua sobre ele
	draw_set_transform(chao[0], chao[1], Vector2(s, s) / 2.0)
	draw_texture_rect_region(CRISTAIS, Rect2(Vector2(-r.size.x / 2.0, r.size.y * 0.12 - r.size.y), r.size), r)
	draw_set_transform(Vector2.ZERO)


## Ruína de estação de observação (GL5_ruina_estacao), apoiada no degrau de rocha.
func _station(base: Vector2) -> void:
	var tam := RUINA.get_size() * 0.4
	draw_texture_rect(RUINA, Rect2(base + Vector2(-tam.x / 2.0, 8.0 - tam.y), tam), false)


func _cristal_grande(base: Vector2, s: float) -> void:
	var chao := niv.ground_at(base)
	var tam := CRISTAL_GRANDE.get_size() * 0.28 * s
	if not Engine.is_editor_hint():
		var g := Art.glow(Color(0.6, 0.5, 1.0, 0.35), tam.y * 0.6)
		g.position = chao[0] + Vector2(0, -tam.y * 0.4)
		add_child(g)
	draw_texture_rect(CRISTAL_GRANDE, Rect2(chao[0] + Vector2(-tam.x / 2.0, tam.y * 0.07 - tam.y), tam), false)


## Enfeite do GL5 (tools/import_gl_nivaria.py): no chão, com a base um pouco enterrada na neve, ou pendurado no teto.
func _objeto(base: Vector2, s: float, qual: int) -> void:
	var d: Array = OBJETOS[clampi(qual, 0, OBJETOS.size() - 1)]
	var path := "res://assets/nivaria/gl/props/%s.png" % d[0]
	if not _obj_tex.has(path):
		_obj_tex[path] = load(path)
	var tex: Texture2D = _obj_tex[path]
	var k := float(d[1]) * absf(s) / tex.get_size().x
	var tam := tex.get_size() * k
	var p := base
	if d[2]:
		draw_set_transform(p, 0.0, Vector2(signf(s), 1.0))
		draw_texture_rect(tex, Rect2(Vector2(-tam.x / 2.0, -10.0), tam), false)
	else:
		p = niv.ground_at(base)[0]
		draw_set_transform(p, 0.0, Vector2(signf(s), 1.0))
		draw_texture_rect(tex, Rect2(Vector2(-tam.x / 2.0, minf(tam.y * 0.07, 18.0) + 4.0 - tam.y), tam), false)
		if qual == 3 and not Engine.is_editor_hint():
			var g := Art.glow(Color(1.0, 0.6, 0.25, 0.45), 120.0 * absf(s))
			g.position = p + Vector2(0, -tam.y * 0.85)
			add_child(g)
	draw_set_transform(Vector2.ZERO)
