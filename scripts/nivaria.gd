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
const FUNDO := "res://assets/nivaria/gl/fundo.png"            # GL7: céu, cordilheira e colinas
const FUNDO_CAVERNA := "res://assets/nivaria/gl/caverna.png"  # GL7_fundo_caverna
## Largura (px de câmera) da troca gradual entre o fundo de fora e o da caverna, em cada boca.
const TROCA := 500.0
const ZOOM := 1.1                # o mesmo do main.gd
const ZOOM_VISTA := 0.74
const PISOS := [preload("res://assets/nivaria/gl/chao_neve.png"), preload("res://assets/nivaria/gl/chao_gelo.png")]   # GL6 (tools/import_gl_nivaria.py)
enum { NEVE, GELO }              # piso comum · gelo escorregadio
const TERRA_FUNDO := 420.0       # profundidade em que a terra chega ao tom mais escuro
const PONTAS := preload("res://assets/nivaria/gl/pontas.png")
const ESTACA := preload("res://assets/nivaria/props/estaca.png")
const CORDA := preload("res://assets/nivaria/props/corda.png")
const LACO := preload("res://assets/nivaria/props/laco.png")
const PINGENTES := preload("res://assets/nivaria/props/estalactites.png")
const PINGENTE := [Rect2(0, 0, 375, 245), Rect2(379, 0, 225, 211), Rect2(608, 0, 199, 203), Rect2(1149, 0, 179, 151), Rect2(811, 0, 135, 194),
	Rect2(950, 0, 114, 154), Rect2(1068, 0, 77, 121), Rect2(1332, 0, 116, 132), Rect2(1452, 0, 118, 128)]
const CABECA_X := 9480.0          # até aqui o gigante é só a arte da cabeça, sem neve no dorso
const CORPO_X := 9880.0           # a pedra do corpo começa aqui, por trás da nuca da cabeça
const NEVASCA := preload("res://assets/nivaria/gl/nevasca.png")      # riscos de neve do vento (GL40)
const BRACO_X := 11560.0          # dali em diante (poço e arena, dentro do braço e da mão) a rocha é pedra do gigante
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
var cordas: Node2D               # cordas do elevador, atrás da rocha
var back: NivBack
var tetos: Node2D                # estalactites de enfeite, atrás da terra
var gigante: Node2D
var soil: Node2D                 # miolo do terreno, com sombreador próprio
var cave_bg: VerdBg
var hills: Array = []            # morros do código: somem dentro da caverna
var cave_x := Vector2.ZERO       # trecho [x0, x1] da Caverna (fundo com boca), onde o fundo da caverna aparece
var snow: CPUParticles2D
var far_bg: VerdBg
var front: Node2D                # silhuetas escuras em primeiro plano, só na caverna
var front_shapes: Array = []     # [x, em cima?, polígono]
var front_out: Node2D            # neve e pinheiros escuros em primeiro plano, só ao ar livre (GL7_fg_neve)
const NEVE_FRENTE := preload("res://assets/nivaria/gl/neve_frente.png")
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
	d.merge({"spawn": g["spawn"], "solids": [], "hazards": [], "hooks": hooks, "enemies": [], "terminals": [],
		"checkpoints": g["checkpoints"], "signs": g["signs"], "pickups": pickups, "rooms": g["rooms"]})
	return d


## Junta os nós da cena (em qualquer pasta) num dicionário de geometria, em coordenadas da fase.
func collect() -> Dictionary:
	var g := {"blocks": [], "solids": [], "mist": [], "backs": [], "rooms": [], "hooks": [],
		"checkpoints": [], "cells": [], "heals": [], "signs": [], "crystals": [], "stations": [], "notes": [], "objects": [],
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
				8: g["objects"].append([o, n.escala, n.objeto])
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
				g["far_rocks"].append({"poly": poly, "cor": Color("0E1D36") if nm.begins_with("FundoMonteEscuro") else Color("234C80"),
					"arte": "gruta" if nm == "FundoMonte" else ("poco" if nm == "FundoMonteEscuroPoco" else "")})   # pinturas GL21 e GL32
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
	geo = _shape(collect())
	geo["edges"] = _cave_edges()
	tetos = Node2D.new()
	tetos.show_behind_parent = true
	tetos.draw.connect(_draw_tetos)
	add_child(tetos)
	soil = Node2D.new()
	soil.show_behind_parent = true
	soil.material = _soil_material()
	soil.draw.connect(_draw_soil)
	add_child(soil)
	# rosto e mão do gigante: por cima da terra, atrás da neve do chão e de quem passa
	gigante = Node2D.new()
	gigante.show_behind_parent = true
	gigante.draw.connect(_draw_gigante)
	add_child(gigante)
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
	var depths := []      # os morros escuros do código saíram: a pintura do GL7 já traz colinas (sobrava uma faixa preta)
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
	cordas = Node2D.new()
	cordas.z_index = -2      # atrás da rocha
	cordas.draw.connect(_draw_cordas)
	add_child(cordas)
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
		geo = _shape(collect())
		geo["edges"] = _cave_edges()
		queue_redraw()
		if is_instance_valid(soil):
			soil.queue_redraw()
			tetos.queue_redraw()
			gigante.queue_redraw()
		if is_instance_valid(back):
			back.queue_redraw()


## Troca os blocos e polígonos simples da cena pelo terreno natural (NivRelevo).
func _shape(g: Dictionary) -> Dictionary:
	var terra := []
	var pele := []
	for k in g["rocks"]:
		(pele if k["cor"] == C_PELE else terra).append(k["poly"])
	for b in g["blocks"]:
		var q: Rect2 = b["r"].grow_individual(0.5, 0.0, 0.5, 0.0)
		# blocos baixos viram um montinho, com a base mais larga
		var pe := q.size.y * 0.32 if q.size.y < 200.0 else 0.0
		terra.append(PackedVector2Array([q.position, Vector2(q.end.x, q.position.y), q.end + Vector2(pe, 0), Vector2(q.position.x - pe, q.end.y)]))
	var objetos := [g["spawn"]]
	for k in ["checkpoints", "heals", "stations", "frozen"]:
		objetos.append_array(g[k])
	for k in g["signs"]:
		objetos.append(k[0])
	for n in _all(self):      # as plataformas encostam no chão nas duas pontas do caminho
		if n is NivPlatform:
			for dx: float in [-0.5, 0.0, 0.5]:
				objetos.append_array([_off(n) + Vector2(n.largura * dx, 0), _off(n) + n.travel + Vector2(n.largura * dx, 0)])
	var unidos := NivRelevo.unir(terra)
	g["rocks"] = []
	for i in unidos.size():
		var outros := pele.duplicate()
		for j in unidos.size():
			if j != i:
				outros.append(unidos[j])
		g["rocks"].append({"poly": NivRelevo.natural(unidos[i], outros, objetos), "cor": C_ROCHA[1]})
	for k in pele:
		g["rocks"].append({"poly": k, "cor": C_PELE})
	for f in g["far_rocks"]:
		f["poly"] = NivRelevo.natural(f["poly"], [], [])
	g["solids"] = []
	g["edges"] = []
	g["soltas"] = []
	for n in _all(self):
		if n is NivEstalactite:
			g["soltas"].append(_off(n))
	return g


func _rock_bodies() -> void:
	for r in geo["rocks"]:
		var pts: PackedVector2Array = r["poly"]
		if pts.size() < 3:
			continue
		var body := StaticBody2D.new()
		body.collision_layer = 1
		body.collision_mask = 0
		# em pedaços: o polígono inteiro tem pontos demais para a física dividir de uma vez
		for c: PackedVector2Array in _tiles(pts, _bounds(pts), 600.0):
			if NivRelevo._area(c) >= 4.0:
				var poly := CollisionPolygon2D.new()
				poly.polygon = c
				body.add_child(poly)
		add_child(body)


## Corta o polígono numa grade de quadrados alinhada à fase.
static func _tiles(poly: PackedVector2Array, box: Rect2, l: float) -> Array:
	var out := []
	var y := floorf(box.position.y / l) * l
	while y < box.end.y:
		var x := floorf(box.position.x / l) * l
		while x < box.end.x:
			# o quadrado não passa da caixa (o corte da cabeça do gigante não cai na grade)
			var q := Rect2(x, y, l, l).intersection(box)
			if q.has_area():
				out.append_array(Geometry2D.intersect_polygons(PackedVector2Array([q.position, Vector2(q.end.x, q.position.y), q.end, Vector2(q.position.x, q.end.y)]), poly))
			x += l
		y += l
	return out


static func _bounds(poly: PackedVector2Array) -> Rect2:
	var r := Rect2(poly[0], Vector2.ZERO)
	for p in poly:
		r = r.expand(p)
	return r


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
	cordas.queue_redraw()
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
			# risco do GL40: floco na frente, rastro para trás (espelhado quando o vento vira)
			var l := 46.0 + fmod(i * 31.0, 60.0)
			wind_fx.draw_set_transform(p, 0.0, Vector2(sgn, 1.0))
			wind_fx.draw_texture_rect_region(NEVASCA, Rect2(-l, -l / 8.0, l, l / 4.0), Rect2((i % 6) * 384.0, 0.0, 384.0, 96.0),
				Color(1.0, 1.0, 1.0, minf(1.0, a * 1.8)))
	wind_fx.draw_set_transform(Vector2.ZERO)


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
	if level.main.auto.has("zoom"):      # depuração: zoom=0.4 mostra a fase de longe (capturas)
		z = float(level.main.auto["zoom"])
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
	front_out.modulate.a = (1.0 - cave_bg.modulate.a) * _open_air(cx)
	front_out.visible = front_out.modulate.a > 0.01
	if front_out.visible:
		front_out.queue_redraw()


# ------------------------------------------------------------------ desenho do terreno
func _draw() -> void:
	if geo.is_empty():
		return
	texture_repeat = CanvasItem.TEXTURE_REPEAT_ENABLED
	_cave_draw()
	if Engine.is_editor_hint():
		# no editor a névoa fica parada e os limites da câmera aparecem tracejados
		for r: Rect2 in geo["mist"]:
			_mist(self, r)
		var L := limites
		for seg in [[L.position, Vector2(L.end.x, L.position.y)], [Vector2(L.end.x, L.position.y), L.end],
				[L.end, Vector2(L.position.x, L.end.y)], [Vector2(L.position.x, L.end.y), L.position]]:
			draw_dashed_line(seg[0], seg[1], Color(1, 1, 1, 0.35), 3.0, 24.0)
		_elevator_cables(self, 0.0)


## Superfície do terreno: gigante facetado, neve ou gelo nos chãos, pingentes nos tetos.
func _cave_draw() -> void:
	var paredes := PackedVector2Array()
	var pisos := []
	for e in geo["edges"]:
		if e["n"].y > 0.6:
			# no gigante, neve só no dorso e na palma da mão (a arena): a arte da cabeça já traz a dela
			if e["skin"] and absf(e["a"].y - 800.0) > 4.0 and (e["b"].x < CABECA_X or e["a"].x > 11000.0):
				continue
			_join(pisos, e, GELO if _in_ice((e["a"] + e["b"]) / 2.0) else NEVE)
		elif not e["skin"]:
			paredes.append_array([e["a"], e["b"]])
	if paredes.size() > 1:
		draw_multiline(paredes, Color(0.45, 0.62, 0.85, 0.35), 3.0)
	# o gelo vai primeiro: a neve vizinha termina por cima dele, num beiral
	for tipo in [GELO, NEVE]:
		for c in pisos:
			# pontas de pedra e cantinhos ficam sem neve: ela sobraria para os lados
			if c["tipo"] == tipo and c["pts"][c["pts"].size() - 1].x - c["pts"][0].x > 70.0:
				_floor(_entra_na_neve(c["pts"], pisos) if tipo == GELO else c["pts"], tipo)


## O gelo continua um pouco por baixo da neve vizinha: o beiral da neve cobre a emenda, sem degrau.
func _entra_na_neve(pts: PackedVector2Array, pisos: Array) -> PackedVector2Array:
	const ENTRA := 42.0
	var out := pts.duplicate()
	for c in pisos:
		if c["tipo"] != NEVE:
			continue
		var n: PackedVector2Array = c["pts"]
		if n[0].distance_to(out[out.size() - 1]) < 6.0:
			out.append(n[0].lerp(n[1], minf(1.0, ENTRA / maxf(1.0, n[0].distance_to(n[1])))))
		elif n[n.size() - 1].distance_to(out[0]) < 6.0:
			var m := n.size() - 1
			out.insert(0, n[m].lerp(n[m - 1], minf(1.0, ENTRA / maxf(1.0, n[m].distance_to(n[m - 1])))))
	return out


func _draw_gigante() -> void:
	for n in _all(self):
		if n is NivGigante and n.na_rocha():
			n.pinta(gigante, _off(n))


## Estalactites, atrás da terra: a rocha cobre a raiz delas.
func _draw_tetos() -> void:
	var rng := RandomNumberGenerator.new()
	rng.seed = 3031
	var lista := []
	for e in geo["edges"]:
		if e["n"].y < -0.8 and not e["skin"]:
			_join(lista, e, 0)
	for c in lista:
		_hang_icicles(c["pts"], rng)


## Emenda a aresta e nos trechos que ela continua (pontos sempre da esquerda para a direita).
func _join(lista: Array, e: Dictionary, tipo: int) -> void:
	var novo := PackedVector2Array([e["a"], e["b"]])
	for k in range(lista.size() - 1, -1, -1):
		if lista[k]["tipo"] != tipo:
			continue
		var pts: PackedVector2Array = lista[k]["pts"]
		if pts[pts.size() - 1].distance_to(novo[0]) < 2.5:
			novo = pts + novo.slice(1)
			lista.remove_at(k)
		elif pts[0].distance_to(novo[novo.size() - 1]) < 2.5:
			novo = novo + pts.slice(1)
			lista.remove_at(k)
	lista.append({"tipo": tipo, "pts": novo})


## Bordas visíveis da rocha da caverna: {a, b, n} com a da esquerda para a direita e n apontando para dentro da rocha.
func _cave_edges() -> Array:
	var out := []
	for r in geo["rocks"]:
		var poly: PackedVector2Array = r["poly"]
		for i in poly.size():
			var a := poly[i]
			var b := poly[(i + 1) % poly.size()]
			if a.distance_to(b) < 0.5:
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


## Faixa de neve ou gelo com a arte de assets/nivaria/piso (tools/import_piso.py): acompanha o relevo e se repete
## sem costura. Embaixo dela vai uma sombra curta, que assenta a neve na terra.
func _floor(trecho: PackedVector2Array, tipo: int) -> void:
	# pontos a cada 24 px no máximo: a faixa afina só bem na ponta, mesmo em chão reto
	var linha := PackedVector2Array([trecho[0]])
	for i in range(1, trecho.size()):
		var partes := ceili(trecho[i - 1].distance_to(trecho[i]) / 24.0)
		for k in range(1, partes + 1):
			linha.append(trecho[i - 1].lerp(trecho[i], float(k) / partes))
	var n := linha.size()
	var a := linha[0]
	var b := linha[n - 1]
	if b.x - a.x < 12.0:
		return
	var tex: Texture2D = PISOS[tipo]
	var tam := tex.get_size() / 2.0
	var alto := tam.y - 7.5
	var pts := PackedVector2Array()
	var uvs := PackedVector2Array()
	var cols := PackedColorArray()
	var idx := PackedInt32Array()
	var escuro := PackedVector2Array()
	var encosta_a := _buried(a + Vector2(-10, -12))
	var encosta_b := _buried(b + Vector2(10, -12))
	var tons := PackedColorArray()
	for i in n:
		var p := linha[i]
		# não passa da rocha embaixo dela (lajes finas, beirais)
		var lim := 12.0
		var px := clampf(p.x, a.x + 3.0, b.x - 3.0)
		while lim < 84.0 and _buried(Vector2(px, p.y + lim + 12.0)):
			lim += 12.0
		if (i == 0 and encosta_a) or (i == n - 1 and encosta_b):
			lim = 5.0      # afina ao encostar numa parede
		pts.append_array([p + Vector2(0, -6.5), p + Vector2(0, minf(lim, alto))])
		uvs.append_array([Vector2(p.x / tam.x, 1.0 / tam.y), Vector2(p.x / tam.x, (minf(lim, alto) + 7.5) / tam.y)])
		cols.append_array([Color.WHITE, Color.WHITE])
		escuro.append_array([p, p + Vector2(0, minf(lim, 84.0))])
		var f := minf(1.0, minf(p.x - a.x, b.x - p.x) / 40.0)
		tons.append_array([Color(0.02, 0.03, 0.08, 0.7 * f), Color(0.02, 0.03, 0.08, 0.0 if lim > 80.0 else 0.35 * f)])
		if i > 0:
			var o := (i - 1) * 2
			idx.append_array([o, o + 2, o + 1, o + 1, o + 2, o + 3])
	RenderingServer.canvas_item_add_triangle_array(get_canvas_item(), idx, escuro, tons)
	RenderingServer.canvas_item_add_triangle_array(get_canvas_item(), idx, pts, cols, uvs, PackedInt32Array(), PackedFloat32Array(), tex.get_rid())
	# beiral arredondado onde o chão acaba no ar ou a neve encontra o gelo
	if not _buried(a + Vector2(-14, 24)) or (tipo == NEVE and _in_ice(a + Vector2(30, 0)) != _in_ice(a - Vector2(30, 0))):
		_tip(a, tipo, 0)
	if not _buried(b + Vector2(14, 24)) or (tipo == NEVE and _in_ice(b + Vector2(30, 0)) != _in_ice(b - Vector2(30, 0))):
		_tip(b, tipo, 1)


func _tip(p: Vector2, tipo: int, lado: int) -> void:
	draw_texture_rect_region(PONTAS, Rect2(p.x - (8 if lado == 0 else 31), p.y - 7.5, 39, 51), Rect2(lado * 78, tipo * 102, 78, 102))


## Estalactites no teto, do tamanho que couber no trecho.
func _hang_icicles(linha: PackedVector2Array, rng: RandomNumberGenerator) -> void:
	var fim := linha[linha.size() - 1].x
	var x := linha[0].x + rng.randf_range(10, 40)
	while x < fim - 24.0:
		var r: Rect2 = PINGENTE[rng.randi_range(0, PINGENTE.size() - 1)]
		var t := r.size * rng.randf_range(0.32, 0.55)
		var ys := [_line_y(linha, x), _line_y(linha, x + t.x / 2.0), _line_y(linha, x + t.x)]
		# cabe inteira e a raiz fica toda dentro da rocha (que é desenhada por cima)
		var livre := true      # longe das estalactites que caem
		for q: Vector2 in geo["soltas"]:
			livre = livre and (absf(q.x - x - t.x / 2.0) > t.x / 2.0 + 48.0 or absf(q.y - ys[1]) > 120.0)
		if livre and x + t.x < fim - 6.0 and ys.max() - ys.min() < t.y * 0.16:
			tetos.draw_texture_rect_region(PINGENTES, Rect2(Vector2(x, ys.min() - t.y * 0.4), t), r)
		x += t.x + (rng.randf_range(4, 50) if rng.randf() < 0.6 else rng.randf_range(70, 190))


## Altura da linha do terreno em x.
func _line_y(linha: PackedVector2Array, x: float) -> float:
	for k in range(1, linha.size()):
		if linha[k].x >= x:
			return lerpf(linha[k - 1].y, linha[k].y, (x - linha[k - 1].x) / maxf(0.01, linha[k].x - linha[k - 1].x))
	return linha[linha.size() - 1].y


## Primeiro plano da caverna: uma franja escura de estalactites e cristais presa às bordas da tela.
## Anda mais depressa que o cenário e é baixa: dá profundidade sem cobrir o caminho.
func _front_build() -> void:
	front = Node2D.new()
	front.z_index = 12
	front.modulate.a = 0.0
	front.visible = false
	front.draw.connect(_draw_front)
	add_child(front)
	front_out = Node2D.new()
	front_out.z_index = 12
	front_out.visible = false
	front_out.draw.connect(_draw_front_out)
	add_child(front_out)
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


## Primeiro plano ao ar livre: montes de neve e pinheiros escuros no pé da tela, andando mais depressa
## que o cenário (profundidade, como a franja da caverna). Escuro e baixo: não cobre o caminho.
func _draw_front_out() -> void:
	var cam := get_viewport().get_camera_2d()
	if cam == null:
		return
	var c := cam.get_screen_center_position()
	var half := get_viewport_rect().size / cam.zoom / 2.0
	var tam := NEVE_FRENTE.get_size() * 0.62
	var x0 := c.x - half.x - fposmod(c.x * 1.35, tam.x)
	var k := 0
	while x0 < c.x + half.x:
		front_out.draw_set_transform(Vector2(x0 + (tam.x if k % 2 else 0.0), c.y + half.y - tam.y * 0.5), 0.0, Vector2(-1.0 if k % 2 else 1.0, 1.0))
		front_out.draw_texture_rect(NEVE_FRENTE, Rect2(Vector2.ZERO, tam), false, Color(0.2, 0.25, 0.38, 0.97))
		x0 += tam.x
		k += 1
	front_out.draw_set_transform(Vector2.ZERO)


## Partes que se mexem (névoa e cabos do elevador), redesenhadas a cada quadro num nó próprio,
## para não redesenhar o terreno inteiro.
func _draw_anim() -> void:
	for r: Rect2 in geo["mist"]:
		_mist(anim, r)


func _draw_cordas() -> void:
	for pl in platforms:
		if pl.kind == "elevador":
			_elevator_cables(cordas, 0.0, _off(pl))


## Cordas do elevador: saem dos postes da plataforma e vão até estacas presas no teto, logo acima.
func _elevator_cables(ci: CanvasItem, _t: float, at := Vector2.INF) -> void:
	var e = geo["elevator"]
	if e == null:
		return
	var top: Vector2 = e["top"]
	var pos: Vector2 = top if at == Vector2.INF else at
	for s: float in [-1.0, 1.0]:
		var x: float = pos.x + s * e["w"] / 2.0
		if not e.has(s):
			var c := top.y - 120.0
			while c > top.y - 700.0 and not _buried(Vector2(x, c)):
				c -= 2.0
			e[s] = c
		var teto: float = e[s]
		var fim := pos.y - 62.0
		var y := teto + 70.0      # a ponta de cima fica parada: a corda cresce para baixo
		var passo := CORDA.get_height() / 2.0
		while y < fim:
			var h := minf(passo, fim - y)
			ci.draw_texture_rect_region(CORDA, Rect2(x - 6.0, y, 12.0, h), Rect2(0, 0, 24, h * 2.0))
			y += passo
		# o laço entra atrás da neve do poste, que é desenhada na frente
		ci.draw_texture_rect(LACO, Rect2(x - 18.0, fim - 6.0, 31.5, 12.0), false)
		# o alto da estaca (a neve) fica dentro da rocha, que é desenhada na frente
		ci.draw_texture_rect(ESTACA, Rect2(x - 23.0, teto - 34.0, 54.5, 113.5), false)


func _soil_material() -> ShaderMaterial:
	var m := ShaderMaterial.new()
	m.shader = load("res://assets/nivaria/terra.gdshader")
	m.set_shader_parameter("terra", load("res://assets/nivaria/props/terra.png"))
	m.set_shader_parameter("ruido", load("res://assets/nivaria/props/ruido.png"))
	m.set_shader_parameter("tam", Vector2(load("res://assets/nivaria/props/terra.png").get_size()) * 0.3)      # 3,3 px por unidade
	# rocha azul do GL6_subsolo no lugar da terra marrom (2 px por unidade)
	var rocha: Texture2D = load("res://assets/nivaria/gl/subsolo.png")
	m.set_shader_parameter("rocha", rocha)
	m.set_shader_parameter("tam_rocha", rocha.get_size() * 0.5)
	# pele de pedra do gigante (GL36): 1 px por unidade, facetas do tamanho das da cabeça
	m.set_shader_parameter("pele", load("res://assets/nivaria/gl/pele_gigante.png"))
	m.set_shader_parameter("tam_pele", Vector2(640, 640))
	return m


## Miolo do terreno, em quadrados: cada vértice leva a profundidade, quanto é caverna e quanto está congelado.
func _draw_soil() -> void:
	const L := 80.0
	var g := NivRelevo.grade(geo["edges"], 140.0)
	var pts := PackedVector2Array()
	var cols := PackedColorArray()
	var idx := PackedInt32Array()
	var feito := {}
	for r in geo["rocks"]:
		var poly: PackedVector2Array = r["poly"]
		var area := _bounds(poly).intersection(limites.grow(300.0))
		var pele: bool = r["cor"] == C_PELE
		if pele and area.position.x < CORPO_X:
			area = area.intersection(Rect2(CORPO_X, area.position.y, 9999.0, area.size.y))      # ali a arte da cabeça é a rocha
		for grande: PackedVector2Array in _tiles(poly, area, 640.0):
			for c: PackedVector2Array in _tiles(grande, _bounds(grande), L):
				var base := pts.size()
				for p in c:
					# alfa 0 marca a pele de pedra do gigante (GL36) no shader
					var pv := 1.0 if pele else smoothstep(BRACO_X - 220.0, BRACO_X + 220.0, p.x)
					var k := Vector3(p.x, p.y, pv)
					if not feito.has(k):
						feito[k] = Color(NivRelevo.distancia(p, g, 140.0, TERRA_FUNDO) / TERRA_FUNDO,
							NivRocha.dentro(p.x, geo["insides"]), _frozen_soil(p), 1.0 - pv)
					pts.append(p)
					cols.append(feito[k])
				for i in Geometry2D.triangulate_polygon(c):
					idx.append(base + i)
	if not idx.is_empty():
		RenderingServer.canvas_item_add_triangle_array(soil.get_canvas_item(), idx, pts, cols)


## Quanto a terra está congelada: cheio no meio do piso escorregadio, sumindo devagar para os lados e para baixo.
func _frozen_soil(p: Vector2) -> float:
	var k := 0.0
	for r: Rect2 in geo["ice"]:
		var dx := minf(p.x - r.position.x, r.end.x - p.x)
		var dy := maxf(r.position.y - p.y, 0.0) * 3.0 + maxf(p.y - r.end.y, 0.0)
		k = maxf(k, smoothstep(-330.0, 260.0, dx) * (1.0 - smoothstep(0.0, 330.0, dy)))
	return k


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
