@tool
class_name Nivaria
extends Node2D
## Nivária (Fase 3, universo de gelo): layout navegável das quatro zonas do esboço do João
## (docs/fases/nivaria/esboco_level_design.png), com a paleta da GL00.
## Ainda NÃO tem perigos, inimigos, Geada nem chefe: só terreno, plataformas, ganchos e checkpoints.
## A arte é provisória, desenhada por código, até as folhas GL50–GL89 serem entregues.
##
## O LAYOUT FICA NA CENA res://fases/nivaria.tscn (este script é a raiz dela). Abra a cena no editor
## e mova os nós: Blocos (rocha sólida), Caverna (polígonos, abaixo), Nevoa, Fundos, Plataformas, Ganchos,
## Pontos (início, checkpoints, placas), Itens, Decoracao, Zonas e Notas (recados ao Claude).
## O jogo lê tudo da cena ao carregar a fase; o terreno é desenhado também no editor.
## Caverna de Cristal: CavernaMassa é o morro inteiro de rocha; CavernaVazio é o espaço oco por onde se anda
## (mexa nos pontos dele para mudar chão, teto e paredes); cada polígono "Ilha..." é uma rocha solta no ar.
## Cume e colina: polígonos "Monte..." são rocha sólida; "FundoMonte..." é a face da montanha ao fundo, sem colisão
## ("FundoMonteEscuro..." no poço do elevador e na arena).
## Gigante de gelo: polígonos "Gigante..." são o corpo sólido; as partes desenhadas são nós NivGigante.
## Física do Daymon: pulo ≈144 px de altura; corrida+pulo ≈240 px; +esquiva ≈360 px; gancho 380 px.

const SCENE_PATH := "res://fases/nivaria.tscn"

# Paleta GL00
const C_ROCHA := [Color("1E2338"), Color("2E3550"), Color("535D78")]
const C_NEVE := [Color("4F6386"), Color("9FB3CF"), Color("E6EEF7")]
const C_GELO := [Color("38536B"), Color("628499"), Color("A4BDCC")]
const C_CRISTAL := [Color("483D65"), Color("7A6FC9"), Color("AA9ACF")]
const C_NEVOA := [Color("422952"), Color("6B2FA8"), Color("B26CEB")]
const C_MADEIRA := [Color("3A3440"), Color("61505A"), Color("89717A")]
const C_PELE := Color("4A86BE")          # pele do gigante de gelo
const C_METAL := [Color("263447"), Color("526275"), Color("8999A8")]

const GROUND := 800.0
const FUNDO := "res://assets/nivaria/Cenario 1.png"
const FUNDO_CAVERNA := "res://assets/nivaria/Cenario caverna.png"
## Largura (px de câmera) da troca gradual entre o fundo de fora e o da caverna, em cada boca.
const TROCA := 500.0
const ZOOM := 1.1                # o mesmo do main.gd
const ZOOM_VISTA := 0.74
const PISOS := [preload("res://assets/nivaria/props/chao_neve.png"), preload("res://assets/nivaria/props/chao_caverna.png"), preload("res://assets/nivaria/props/chao_gelo.png")]
enum { TERRA, CAVERNA, GELO }    # piso: neve sobre terra · neve sobre rocha azul · gelo escorregadio
const TERRA_TEX := [preload("res://assets/nivaria/props/terra.png"), preload("res://assets/nivaria/props/terra_azul.png")]
const PONTAS := preload("res://assets/nivaria/props/pontas.png")
const PINGENTES := preload("res://assets/nivaria/props/estalactites.png")
const PINGENTE := [Rect2(0, 0, 375, 245), Rect2(379, 0, 225, 211), Rect2(608, 0, 199, 203), Rect2(1149, 0, 179, 151), Rect2(811, 0, 135, 194),
	Rect2(950, 0, 114, 154), Rect2(1068, 0, 77, 121), Rect2(1332, 0, 116, 132), Rect2(1452, 0, 118, 128)]
const FRANJA := 2600.0           # a franja escura do primeiro plano se repete a cada tantos px

@export var nome := "NIVÁRIA"
@export var subtitulo := "Universo 3: a Noite Polar"
## Limites da câmera (a fase inteira).
@export var limites := Rect2(-200, -850, 13400, 2100):
	set(v):
		limites = v
		queue_redraw()
## Vento ao ar livre, em px/s (negativo = empurra para a esquerda; 0 = sem vento). A corrida do Yeti é 250.
@export var vento := -28.0
## Abaixo desta altura Daymon morre.
@export var kill_y := 1350.0

## true quando a cena foi aberta com F6 no editor: o main.gd entra direto na fase, com o Arpão e sem salvar.
static var direct_play := false

var level: Level
var geo := {}
var clock := 0.0
var platforms: Array = []
var anim: Node2D
var back: NivBack
var cave_bg: VerdBg
var hills: Array = []            # morros do código: somem dentro da caverna
var cave_x := Vector2.ZERO       # trecho [x0, x1] da Caverna (fundo com boca), onde o fundo da caverna aparece
var snow: CPUParticles2D
var far_bg: VerdBg
var front: Node2D                # silhuetas escuras em primeiro plano, só na caverna
var front_shapes: Array = []     # [x, em cima?, polígono]
var wind_fx: Node2D              # riscos de neve das rajadas, atrás das pedras
var _wind_snd := 2.0
var _sig := 0


# ------------------------------------------------------------------ leitura da cena
## Lê a cena da fase e devolve o dicionário que o Level usa (o mesmo formato das outras fases).
static func layout() -> Dictionary:
	var inst: Nivaria = load(SCENE_PATH).instantiate()
	var g := inst.collect()
	var d := {"theme": "nivaria", "form": "yeti", "name": inst.nome, "sub": inst.subtitulo,
		"bounds": inst.limites, "kill_y": inst.kill_y}
	inst.free()
	var hooks := []
	for h in g["hooks"]:
		hooks.append([h[0], h[1]] if h[1] != null else [h[0]])
	var pickups := []
	for i in g["cells"].size():
		pickups.append(["cell", g["cells"][i], "niv_c%d" % i])
	for i in g["heals"].size():
		pickups.append(["heal", g["heals"][i], "niv_h%d" % (i + 1)])
	d.merge({"spawn": g["spawn"], "solids": g["solids"], "hazards": [], "hooks": hooks, "enemies": [], "terminals": [],
		"checkpoints": g["checkpoints"], "signs": g["signs"], "pickups": pickups, "rooms": g["rooms"]})
	return d


## Junta os nós da cena (em qualquer pasta) num dicionário de geometria, em coordenadas da fase.
func collect() -> Dictionary:
	var g := {"blocks": [], "solids": [], "mist": [], "backs": [], "rooms": [], "hooks": [],
		"checkpoints": [], "cells": [], "heals": [], "signs": [], "crystals": [], "stations": [], "notes": [],
		"spawn": Vector2(80, 790), "elevator": null,
		"falls": [], "far_rocks": [], "frozen": [], "mass": PackedVector2Array(), "hollow": PackedVector2Array(), "isles": [], "rocks": [], "insides": [], "views": [], "ice": []}
	for n in _all(self):
		var o := _off(n)
		if n is NivBloco:
			var r := Rect2(o, n.size)
			g["blocks"].append({"r": r, "ice": n.estalactites, "small": n.estalactites_pequenas, "snow": not n.sem_neve})
			g["solids"].append(r)
		elif n is NivArea:
			var r := Rect2(o, n.size)
			match n.tipo:
				0: g["mist"].append(r)
				1, 2: g["backs"].append({"r": r, "mouth": n.tipo == 2})
				3: g["rooms"].append([n.id, r, n.nome])
				4: g["views"].append(r)
				5: g["ice"].append(r)
		elif n is NivGancho:
			g["hooks"].append([o, n.teto_y if n.preso_no_teto else null])
		elif n is NivPonto:
			match n.tipo:
				0: g["spawn"] = o
				1: g["checkpoints"].append(o)
				2: g["cells"].append(o)
				3: g["heals"].append(o)
				4: g["signs"].append([o, n.texto])
				5: g["crystals"].append([o, n.escala, n.modelo])
				6: g["stations"].append(o)
				7: g["notes"].append([o, n.texto])
		elif n is NivPlatform:
			if n.kind == "elevador" and g["elevator"] == null:
				g["elevator"] = {"top": o, "w": n.largura}
		elif n is NivPreso:
			g["frozen"].append(o)
		elif n is NivCachoeira:
			g["falls"].append(Rect2(o - Vector2(n.largura / 2.0, 0), Vector2(n.largura, n.altura)))
		elif n is Polygon2D:
			var poly := PackedVector2Array()
			for p in n.polygon:
				poly.append(p + o)
			var nm := String(n.name)
			if nm.begins_with("FundoMonte"):
				g["far_rocks"].append({"poly": poly, "cor": Color("0E1D36") if nm.begins_with("FundoMonteEscuro") else Color("234C80")})
			elif nm.begins_with("Monte"):
				g["rocks"].append({"poly": poly, "cor": C_ROCHA[1]})
			elif nm.begins_with("Gigante"):
				g["rocks"].append({"poly": poly, "cor": C_PELE})
				g["insides"].append(_span(poly) + Vector2(40, 0))
			elif nm == "CavernaMassa":
				g["mass"] = poly
			elif nm == "CavernaVazio":
				g["hollow"] = poly
			elif nm.begins_with("Ilha"):
				g["isles"].append(poly)
	# rocha da caverna = morro menos o espaço oco (sobram o teto e o chão), mais as ilhas
	if g["mass"].size() > 2 and g["hollow"].size() > 2:
		for poly: PackedVector2Array in Geometry2D.clip_polygons(g["mass"], g["hollow"]):
			g["rocks"].append({"poly": poly, "cor": C_ROCHA[1]})
		g["insides"].append(_span(g["mass"]))
	for poly: PackedVector2Array in g["isles"]:
		g["rocks"].append({"poly": poly, "cor": C_ROCHA[1]})
	return g


## Trecho [x0, x1] que o polígono ocupa.
static func _span(poly: PackedVector2Array) -> Vector2:
	var x := Vector2(INF, -INF)
	for p in poly:
		x = Vector2(minf(x.x, p.x), maxf(x.y, p.x))
	return x


func _all(n: Node) -> Array:
	var out := []
	for c in n.get_children():
		if c.owner != self:       # só os nós salvos na cena (ignora os criados por código)
			continue
		out.append(c)
		out.append_array(_all(c))
	return out


## Posição do nó em coordenadas da fase (soma as posições das pastas até a raiz).
func _off(n: Node) -> Vector2:
	var p := Vector2.ZERO
	while n != null and n != self:
		if n is Node2D:
			p += n.position
		elif n is Control:
			p += n.position
		n = n.get_parent()
	return p


# ------------------------------------------------------------------ montagem
func _ready() -> void:
	if not Engine.is_editor_hint() and level == null:
		# F6 com a cena aberta: sem Level não há jogador; abre o jogo completo direto nesta fase
		direct_play = true
		get_tree().change_scene_to_file.call_deferred("res://main.tscn")
		return
	z_index = 0
	geo = collect()
	back = NivBack.new()
	back.niv = self
	back.z_index = -14
	add_child(back)
	if Engine.is_editor_hint():
		queue_redraw()
		return
	# fundo distante: arte do Cenário 1 (aurora e cordilheira), cobrindo a tela em qualquer altura da fase
	var far := VerdBg.new()
	far.tex = load(FUNDO)
	far.depth = 0.04
	var view := Vector2(1280, 720) / 1.1 + Vector2(240, 40)
	far.fit(view, Vector2(limites.position.x + 580.0, limites.end.x - 580.0),
		Vector2(limites.position.y + 327.0, limites.end.y - 327.0), 0.9)
	far.z_index = -60
	level.add_child(far)
	level.bg_layers.append(far)
	far_bg = far
	# fundo da caverna: mesma camada, por cima, aparece aos poucos conforme a câmera entra pela boca
	for bk in geo["backs"]:
		if bk["mouth"]:
			cave_x = Vector2(bk["r"].position.x, bk["r"].end.x)
	if cave_x != Vector2.ZERO:
		back.see_through = true
		cave_bg = VerdBg.new()
		cave_bg.tex = load(FUNDO_CAVERNA)
		cave_bg.depth = far.depth
		cave_bg.fit(view, Vector2(limites.position.x + 580.0, limites.end.x - 580.0),
			Vector2(limites.position.y + 327.0, limites.end.y - 327.0), 0.9)
		cave_bg.z_index = -59
		cave_bg.modulate.a = 0.0
		level.add_child(cave_bg)
		level.bg_layers.append(cave_bg)
	# só os morros escuros do código ficam na frente da arte (as cordilheiras desenhadas cobriam o Cenário 1)
	var depths := [0.45]
	for k in depths.size():
		var i: int = k + 3
		var bg := NivBg.new()
		bg.layer = i
		bg.depth = depths[k]
		bg.span_x = limites.end.x
		bg.span_x0 = limites.position.x
		bg.z_index = -60 + i * 10
		level.add_child(bg)
		level.bg_layers.append(bg)
		hills.append(bg)
	_rock_bodies()
	for r: Rect2 in geo["mist"]:
		_mist_area(r)
	for n in _all(self):
		if n is NivPlatform:
			platforms.append(n)
			n.level = level
		elif n is NivPreso or n is NivEstalactite or n is NivBolas:
			n.level = level
		elif n is NivInimigo:
			n.criar(level)
	anim = Node2D.new()
	anim.z_index = 1
	anim.draw.connect(_draw_anim)
	add_child(anim)
	wind_fx = Node2D.new()
	wind_fx.z_index = -1
	wind_fx.draw.connect(_draw_wind)
	add_child(wind_fx)
	_snow()
	_front_build()
	queue_redraw()


## No editor: redesenha o terreno quando algum nó da cena muda.
func _process(_dt: float) -> void:
	if not Engine.is_editor_hint():
		return
	var parts := [limites]
	for n in _all(self):
		if n is Control:
			parts.append([n.position, n.size, n.get("tipo"), n.get("estalactites"), n.get("estalactites_pequenas")])
		elif n is Node2D:
			parts.append([n.position, n.get("tipo"), n.get("escala"), n.get("kind"), n.get("largura"), n.get("teto_y")])
			if n is Polygon2D:
				parts.append(n.polygon)
	var s := hash(parts)
	if s != _sig:
		_sig = s
		geo = collect()
		queue_redraw()
		if is_instance_valid(back):
			back.queue_redraw()


func _rock_bodies() -> void:
	for r in geo["rocks"]:
		var pts: PackedVector2Array = r["poly"]
		if pts.size() < 3:
			continue
		var body := StaticBody2D.new()
		body.collision_layer = 1
		body.collision_mask = 0
		var poly := CollisionPolygon2D.new()
		poly.polygon = pts
		body.add_child(poly)
		add_child(body)


## Névoa da Fratura: 1 de dano e volta ao último chão firme (grupo "hazard", como os fossos do laboratório).
func _mist_area(r: Rect2) -> void:
	var area := Area2D.new()
	area.collision_layer = 32
	area.collision_mask = 0
	area.monitoring = false
	area.add_to_group("hazard")
	var cs := CollisionShape2D.new()
	var box := RectangleShape2D.new()
	box.size = r.size
	cs.shape = box
	area.position = r.get_center()
	area.add_child(cs)
	add_child(area)


func _snow() -> void:
	var b := limites
	var p := CPUParticles2D.new()
	p.position = Vector2(b.get_center().x, b.position.y - 40)
	p.emission_shape = CPUParticles2D.EMISSION_SHAPE_RECTANGLE
	p.emission_rect_extents = Vector2(b.size.x / 2.0, 20)
	p.amount = int(b.size.x / 18.0)      # mesma densidade de neve em qualquer comprimento de fase
	p.lifetime = 16.0
	p.preprocess = 16.0
	p.texture = Art.glow_tex()
	p.direction = Vector2(0.25, 1)
	p.spread = 12.0
	p.gravity = Vector2(6, 18)
	p.initial_velocity_min = 55.0
	p.initial_velocity_max = 95.0
	p.scale_amount_min = 0.03
	p.scale_amount_max = 0.07
	p.color = Color(C_NEVE[2], 0.75)
	p.z_index = 3
	add_child(p)
	snow = p


func _physics_process(dt: float) -> void:
	if Engine.is_editor_hint() or anim == null:
		return   # no F6 a cena só troca para main.tscn e não monta nada
	clock += dt
	anim.queue_redraw()
	_cave_fade()
	_camera_view(dt)
	if is_instance_valid(level.player):
		level.player.on_ice = _in_ice(level.player.global_position)
		level.player.wind = _wind(dt, level.player.global_position.x)
	wind_fx.queue_redraw()


## Vento leve e constante, que cresce e diminui devagar. Dentro da caverna, do gigante e da arena não venta.
func _wind(dt: float, x: float) -> float:
	var k := _open_air(x)
	_wind_snd -= dt
	if _wind_snd <= 0.0 and k > 0.5 and vento != 0.0:
		_wind_snd = randf_range(7.0, 11.0)
		AudioMgr.sfx("vento", Vector2.INF, -17.0, 0.12)
	return vento * k * (0.75 + 0.25 * sin(clock * 0.7))


func _open_air(x: float) -> float:
	return (1.0 - NivRocha.dentro(x, geo["insides"])) * (1.0 - smoothstep(11300.0, 11500.0, x))


## Riscos finos de neve levados pelo vento, em volta da câmera e atrás das pedras.
func _draw_wind() -> void:
	var cam := get_viewport().get_camera_2d()
	if cam == null or vento == 0.0:
		return
	var c := cam.get_screen_center_position()
	var sz := Vector2(1900, 1100)
	var sgn := signf(vento)
	for i in 160:
		var px := fposmod(i * 397.0 + sgn * clock * (260.0 + fmod(i * 173.0, 220.0)) - c.x, sz.x) - sz.x / 2.0
		var py := fposmod(i * 283.7 + clock * 22.0 + sin(clock * 0.8 + i) * 14.0 - c.y, sz.y) - sz.y / 2.0
		var p := c + Vector2(px, py)
		var a := _open_air(p.x) * (0.2 + fmod(i * 0.137, 0.3)) * smoothstep(0.0, 80.0, sz.x / 2.0 - absf(px))
		if a > 0.01:
			var l := 14.0 + fmod(i * 31.0, 34.0)
			wind_fx.draw_line(p, p - Vector2(sgn * l, 2.0), Color(0.92, 0.97, 1.0, a), 1.2 + fmod(i * 0.7, 1.3), true)


func _in_ice(p: Vector2) -> bool:
	for r: Rect2 in geo["ice"]:
		if r.has_point(p):
			return true
	return false


## Câmera afastada: dentro das áreas "Vista" a tela mostra mais da fase (o gigante não cabe na tela normal).
func _camera_view(dt: float) -> void:
	var cam := get_viewport().get_camera_2d()
	if cam == null or geo["views"].is_empty() or not is_instance_valid(level.player) or level.boss_active:
		return
	var alvo := ZOOM
	for r: Rect2 in geo["views"]:
		if r.has_point(level.player.global_position):
			alvo = ZOOM_VISTA
	var z := lerpf(cam.zoom.x, alvo, 1.0 - exp(-dt * 1.8))
	cam.zoom = Vector2(z, z)
	# o fundo distante acompanha, para continuar cobrindo a tela
	for b in [far_bg, cave_bg]:
		if b != null:
			b.scale = Vector2.ONE * ZOOM / z



## Troca gradual do fundo: 0 fora da caverna, 1 dentro; a transição ocupa TROCA px em volta de cada boca.
func _cave_fade() -> void:
	if cave_bg == null:
		return
	var cam := get_viewport().get_camera_2d()
	if cam == null:
		return
	var cx := cam.get_screen_center_position().x
	var w := clampf((cx - cave_x.x + TROCA * 0.5) / TROCA, 0.0, 1.0) * clampf((cave_x.y - cx + TROCA * 0.5) / TROCA, 0.0, 1.0)
	cave_bg.modulate.a = smoothstep(0.0, 1.0, w)
	for h in hills:
		h.modulate.a = 1.0 - cave_bg.modulate.a
	snow.modulate.a = 1.0 - NivRocha.dentro(cx, geo["insides"])      # não neva dentro da caverna nem do gigante
	front.modulate.a = cave_bg.modulate.a
	front.visible = front.modulate.a > 0.0
	if front.visible:
		front.queue_redraw()


# ------------------------------------------------------------------ desenho do terreno
func _draw() -> void:
	if geo.is_empty():
		return
	texture_repeat = CanvasItem.TEXTURE_REPEAT_ENABLED
	var rng := RandomNumberGenerator.new()
	rng.seed = 3031
	for b in geo["blocks"]:
		var q: Rect2 = b["r"]
		_soil(PackedVector2Array([q.position, Vector2(q.end.x, q.position.y), q.end, Vector2(q.position.x, q.end.y)]))
	_cave_draw(rng)
	for b in geo["blocks"]:
		var r: Rect2 = b["r"]
		if not b["snow"]:
			continue
		for seg: Vector2 in _top_open(r):
			_floor(Vector2(seg.x, r.position.y), Vector2(seg.y, r.position.y),
				CAVERNA if NivRocha.dentro((seg.x + seg.y) / 2.0, geo["insides"]) > 0.5 else TERRA)
		if b["ice"]:
			_hang_icicles(Vector2(r.position.x, r.end.y), r.end, rng)
	if Engine.is_editor_hint():
		# no editor a névoa fica parada e os limites da câmera aparecem tracejados
		for r: Rect2 in geo["mist"]:
			_mist(self, r)
		var L := limites
		for seg in [[L.position, Vector2(L.end.x, L.position.y)], [Vector2(L.end.x, L.position.y), L.end],
				[L.end, Vector2(L.position.x, L.end.y)], [Vector2(L.position.x, L.end.y), L.position]]:
			draw_dashed_line(seg[0], seg[1], Color(1, 1, 1, 0.35), 3.0, 24.0)
		_elevator_cables(self, 0.0)


## Caverna de Cristal: rocha facetada, neve só perto das bocas, gelo liso nos trechos planos e pingentes no teto.
func _cave_draw(rng: RandomNumberGenerator) -> void:
	if geo["rocks"].is_empty():
		return
	for r in geo["rocks"]:
		if r["cor"] != C_PELE:
			_soil(r["poly"])
			continue
		var m := NivRocha.malha(r["poly"], r["cor"], [], 0.3)
		RenderingServer.canvas_item_add_triangle_array(get_canvas_item(), m["idx"], m["pts"], m["cols"])
	var edges := _cave_edges()
	var pontas := {}      # piso mais forte em cada ponta de trecho (o gelo escorregadio vence os outros)
	for e in edges:
		e["piso"] = -1
		if e["n"].y > 0.7:
			var mid: Vector2 = (e["a"] + e["b"]) / 2.0
			e["piso"] = GELO if _in_ice(mid) else (TERRA if NivRocha.dentro(mid.x, geo["insides"]) < 0.5 else CAVERNA)
			for p: Vector2 in [e["a"], e["b"]]:
				pontas[p] = maxi(pontas.get(p, -1), e["piso"])
	for e in edges:
		var a: Vector2 = e["a"]
		var b: Vector2 = e["b"]
		var n: Vector2 = e["n"]
		var deep := NivRocha.dentro((a.x + b.x) / 2.0, geo["insides"])
		draw_line(a, b, Color(C_ROCHA[2].lerp(Color("5DA9E0"), deep), 0.75), 2.5, true)
		if n.y > 0.7:      # chão
			var fundo := 40.0 if e["skin"] else 170.0
			_floor(a, b, e["piso"], fundo)
			# na troca de piso, um se desfaz aos poucos no outro
			var t := minf(1.0, 110.0 / (b.x - a.x))
			for lado in 2:
				var p := a if lado == 0 else b
				if pontas[p] <= e["piso"]:
					continue
				# no gelo escorregadio não vai neve: ela acaba num beiral e só a terra de baixo se mistura
				var corte := 34.0 if pontas[p] == GELO else -6.5
				if lado == 0:
					_floor(a, a.lerp(b, t), pontas[p], fundo, Vector2(1, 0), corte)
				else:
					_floor(b.lerp(a, t), b, pontas[p], fundo, Vector2(0, 1), corte)
				if pontas[p] == GELO:
					_tip(p, e["piso"], lado)
		elif n.y < -0.45:        # teto
			_hang_icicles(a, b, rng)


## Bordas visíveis da rocha da caverna: {a, b, n} com a da esquerda para a direita e n apontando para dentro da rocha.
func _cave_edges() -> Array:
	var out := []
	for r in geo["rocks"]:
		var poly: PackedVector2Array = r["poly"]
		for i in poly.size():
			var a := poly[i]
			var b := poly[(i + 1) % poly.size()]
			if a.distance_to(b) < 2.0:
				continue
			if b.x < a.x:
				var c := a
				a = b
				b = c
			var n := (b - a).normalized().orthogonal()
			var mid := (a + b) / 2.0
			if not Geometry2D.is_point_in_polygon(mid + n * 3.0, poly):
				n = -n
			if mid.y > limites.end.y or _buried(mid - n * 12.0):
				continue
			out.append({"a": a, "b": b, "n": n, "skin": r["cor"] == C_PELE})
	return out


## Altura e inclinação do chão perto de p: [ponto, ângulo]. Serve para apoiar os enfeites.
func ground_at(p: Vector2) -> Array:
	var ys := []
	for dx: float in [-24.0, 0.0, 24.0]:
		var y := p.y - 70.0
		while y < p.y + 90.0 and not _buried(Vector2(p.x + dx, y)):
			y += 2.0
		ys.append(y if y < p.y + 90.0 and y > p.y - 70.0 else p.y)
	return [Vector2(p.x, ys[1]), clampf(atan2(ys[2] - ys[0], 48.0), -0.6, 0.6)]


func _buried(p: Vector2) -> bool:
	for r: Rect2 in geo["solids"]:
		if r.has_point(p):
			return true
	for k in geo["rocks"]:
		if Geometry2D.is_point_in_polygon(p, k["poly"]):
			return true
	return false


## Piso com a arte de assets/nivaria/piso (tools/import_piso.py): a faixa acompanha a inclinação do chão,
## se repete sem costura e some aos poucos para dentro da rocha.
## fundo = até onde a terra desce; some = opacidade em cada ponta;
## topo = de que altura para baixo desenhar (34 = só a terra, sem a neve ou o gelo).
func _floor(a: Vector2, b: Vector2, tipo: int, fundo := 170.0, some := Vector2.ONE, topo := -6.5) -> void:
	var tex: Texture2D = PISOS[tipo]
	var w := b.x - a.x
	if w < 2.0:
		return
	var solto_a := not _buried(a + Vector2(-14, 24))
	var solto_b := not _buried(b + Vector2(14, 24))
	var tam := tex.get_size() / 2.0
	var pts := PackedVector2Array()
	var uvs := PackedVector2Array()
	var cols := PackedColorArray()
	var idx := PackedInt32Array()
	var n := maxi(1, ceili(w / 32.0))
	for i in n + 1:
		var p := a.lerp(b, float(i) / n)
		# a terra não passa da rocha embaixo dela (lajes finas, beirais)
		var lim := 10.0
		var px := clampf(p.x, a.x + minf(2.0, w / 3.0), b.x - minf(2.0, w / 3.0))
		while lim < fundo and _buried(Vector2(px, p.y + lim + 10.0)):
			lim += 10.0
		lim = minf(lim, fundo)
		var ponta := (solto_a and i == 0) or (solto_b and i == n)
		var k := 0
		for d: float in [minf(lim, topo), minf(lim, 34.0), minf(lim, fundo * 0.55), lim]:
			pts.append(p + Vector2(0, d))
			uvs.append(Vector2(p.x / tam.x, (d + 7.5) / tam.y))
			var alfa := 1.0 - clampf((d - fundo * 0.55) / (fundo * 0.45), 0.0, 1.0)
			cols.append(Color(1, 1, 1, 0.0 if ponta and k > 1 and lim > 60.0 else alfa * lerpf(some.x, some.y, float(i) / n)))
			k += 1
		if i > 0:
			for r in 3:
				var o := (i - 1) * 4 + r
				idx.append_array([o, o + 4, o + 1, o + 1, o + 4, o + 5])
	RenderingServer.canvas_item_add_triangle_array(get_canvas_item(), idx, pts, cols, uvs, PackedInt32Array(), PackedFloat32Array(), tex.get_rid())
	# beiral arredondado onde o chão acaba no ar
	if solto_a:
		_tip(a, tipo, 0)
	if solto_b:
		_tip(b, tipo, 1)


func _tip(p: Vector2, tipo: int, lado: int) -> void:
	draw_texture_rect_region(PONTAS, Rect2(p.x - (8 if lado == 0 else 31), p.y - 7.5, 39, 51), Rect2(lado * 78, tipo * 102, 78, 102))


## Estalactites no teto, do tamanho que couber no trecho.
func _hang_icicles(a: Vector2, b: Vector2, rng: RandomNumberGenerator) -> void:
	var plano := absf(b.y - a.y) < 0.25 * (b.x - a.x)
	var x := a.x + rng.randf_range(4, 40)
	while x < b.x - 16.0:
		var r: Rect2 = PINGENTE[rng.randi_range(0 if plano else 4, PINGENTE.size() - 1)]
		var s := rng.randf_range(0.32, 0.55)
		var t := r.size * s
		if x + t.x > b.x:
			r = PINGENTE[6]
			t = r.size * 0.3
			if x + t.x > b.x:
				return
		var y := lerpf(a.y, b.y, (x + t.x / 2.0 - a.x) / (b.x - a.x))
		draw_texture_rect_region(PINGENTES, Rect2(Vector2(x, y - t.y * 0.34), t), r)
		x += t.x + (rng.randf_range(4, 50) if rng.randf() < 0.6 else rng.randf_range(70, 190))


## Primeiro plano da caverna: uma franja escura de estalactites e cristais presa às bordas da tela.
## Anda mais depressa que o cenário e é baixa: dá profundidade sem cobrir o caminho.
func _front_build() -> void:
	front = Node2D.new()
	front.z_index = 12
	front.modulate.a = 0.0
	front.visible = false
	front.draw.connect(_draw_front)
	add_child(front)
	var rng := RandomNumberGenerator.new()
	rng.seed = 91
	for top: bool in [true, false]:
		var x := 0.0
		while x < FRANJA - 120.0:
			var w := rng.randf_range(16, 44)
			var h := rng.randf_range(22, 62)
			var lean := rng.randf_range(-12, 12)
			var poly: PackedVector2Array
			if top:
				poly = PackedVector2Array([Vector2(-w, -60), Vector2(w, -60), Vector2(w * 0.4, h * 0.4), Vector2(lean * 0.3, h), Vector2(-w * 0.5, h * 0.3)])
			else:
				poly = PackedVector2Array([Vector2(-w, 60), Vector2(-w * 0.5 + lean, -h * 0.6), Vector2(lean, -h * 0.8), Vector2(w * 0.5 + lean, -h * 0.2), Vector2(w, 60)])
			front_shapes.append([x, top, poly])
			x += rng.randf_range(30, 80) if rng.randf() < 0.6 else rng.randf_range(160, 420)


func _draw_front() -> void:
	var cam := get_viewport().get_camera_2d()
	if cam == null:
		return
	var c := cam.get_screen_center_position()
	var half := get_viewport_rect().size / cam.zoom / 2.0
	for s in front_shapes:
		var dx := fposmod(s[0] - c.x * 1.35, FRANJA) - FRANJA / 2.0
		if absf(dx) > half.x + 60.0:
			continue
		front.draw_set_transform(c + Vector2(dx, -half.y if s[1] else half.y))
		front.draw_colored_polygon(s[2], Color("040A18", 0.9))


## Partes que se mexem (névoa e cabos do elevador), redesenhadas a cada quadro num nó próprio,
## para não redesenhar o terreno inteiro.
func _draw_anim() -> void:
	for r: Rect2 in geo["mist"]:
		_mist(anim, r)
	for pl in platforms:
		if pl.kind == "elevador":
			_elevator_cables(anim, 0.0, _off(pl))


## Correntes do elevador: sobem até a rocha acima do poço.
func _elevator_cables(ci: CanvasItem, _t: float, at := Vector2.INF) -> void:
	var e = geo["elevator"]
	if e == null:
		return
	var top: Vector2 = e["top"]
	var pos: Vector2 = top if at == Vector2.INF else at
	for s: float in [-1.0, 1.0]:
		var x: float = pos.x + s * (e["w"] / 2.0 - 16.0)
		var y := pos.y
		while y > top.y - 330.0:
			ci.draw_line(Vector2(x, y), Vector2(x, y - 11), C_METAL[2], 5.0)
			ci.draw_line(Vector2(x, y - 9), Vector2(x, y - 19), C_METAL[1], 2.5)
			y -= 18.0


## Miolo do terreno: a terra da arte de piso, mais escura longe da superfície e azul dentro da caverna.
## Desenhado em quadrados, para a cor poder mudar ao longo do polígono.
func _soil(poly: PackedVector2Array) -> void:
	const L := 100.0
	var r := Rect2(poly[0], Vector2.ZERO)
	for p in poly:
		r = r.expand(p)
	var fim := r.end.min(limites.end + Vector2(300, 100))
	var pts := PackedVector2Array()
	var sombras := PackedFloat32Array()
	var idx := PackedInt32Array()
	var y := floorf(r.position.y / L) * L
	while y < fim.y:
		var x := floorf(r.position.x / L) * L
		while x < fim.x:
			var q := PackedVector2Array([Vector2(x, y), Vector2(x + L, y), Vector2(x + L, y + L), Vector2(x, y + L)])
			for c: PackedVector2Array in Geometry2D.intersect_polygons(q, poly):
				var base := pts.size()
				for p in c:
					pts.append(p)
					sombras.append(lerpf(1.0, 0.5, clampf(NivRocha._dist(p, poly) / 420.0, 0.0, 1.0)))
				for i in Geometry2D.triangulate_polygon(c):
					idx.append(base + i)
			x += L
		y += L
	if idx.is_empty():
		return
	var tam := TERRA_TEX[0].get_size() / 2.0
	var uvs := PackedVector2Array()
	for p in pts:
		uvs.append(p / tam)
	for k in 2:
		var cols := PackedColorArray()
		for i in pts.size():
			var s := sombras[i]
			cols.append(Color(s, s, s, 1.0 if k == 0 else NivRocha.dentro(pts[i].x, geo["insides"])))
		RenderingServer.canvas_item_add_triangle_array(get_canvas_item(), idx, pts, cols, uvs, PackedInt32Array(), PackedFloat32Array(), TERRA_TEX[k].get_rid())


func _mist(ci: CanvasItem, r: Rect2) -> void:
	var x0 := r.position.x
	var x1 := r.end.x
	var y := r.position.y
	var y1 := r.end.y
	ci.draw_rect(Rect2(x0, y + 10, x1 - x0, y1 - y - 10), C_NEVOA[0])
	for k in 3:
		var pts := PackedVector2Array()
		var amp := 8.0 - k * 2.0
		var off := float(k) * 9.0
		pts.append(Vector2(x0, y1))
		var x := x0
		while x <= x1:
			pts.append(Vector2(x, y + off + sin(x * 0.03 + clock * (1.2 + k * 0.4)) * amp - 10.0 + k * 6.0))
			x += 12.0
		pts.append(Vector2(x1, y + off))
		pts.append(Vector2(x1, y1))
		ci.draw_colored_polygon(pts, Color(C_NEVOA[1 if k < 2 else 2], 0.45 - k * 0.1))
	# brilho subindo das bordas do poço
	for i in int((x1 - x0) / 40.0):
		var px := x0 + 20.0 + i * 40.0
		var ph := fmod(clock * 0.6 + i * 0.37, 1.0)
		ci.draw_circle(Vector2(px + sin(i + clock) * 6.0, y - ph * 90.0), 3.0 * (1.0 - ph), Color(C_NEVOA[2], 0.6 * (1.0 - ph)))


## Trechos [x0, x1] do topo de r sem outro bloco apoiado em cima (fundos de poço ficam sob a névoa, sem neve).
func _top_open(r: Rect2) -> Array:
	if r.position.y >= 1000.0:      # fundos de poço, sob a névoa
		return []
	var segs: Array = [Vector2(r.position.x, r.end.x)]
	for o: Rect2 in geo["solids"]:
		if o == r or not (o.end.y >= r.position.y - 1 and o.position.y < r.position.y):
			continue
		var next: Array = []
		for s: Vector2 in segs:
			if o.end.x <= s.x or o.position.x >= s.y:
				next.append(s)
				continue
			if o.position.x > s.x:
				next.append(Vector2(s.x, o.position.x))
			if o.end.x < s.y:
				next.append(Vector2(o.end.x, s.y))
		segs = next
	return segs.filter(func(s: Vector2) -> bool: return s.y - s.x > 20.0)
