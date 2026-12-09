@tool
class_name UmTerreno
extends Node2D
## Terreno de Umbra (UM55) e decoração das ilhas (UM56). Só desenha: as colisões são os sólidos da fase.
## O atlas foi pintado a 2× e importado a 0,5: um pixel da textura é um pixel do jogo.
## Peças (px do jogo, metade do original; medidas no alfa do atlas):
##   topo     apoio em y 20, repete na horizontal
##   teto     apoio (face de baixo) em y 107,5, repete na horizontal
##   face     repete nos dois eixos (recortada 6 px por lado: as bordas da célula são mais escuras)
##   parede   face lateral em x 56,5, repete na vertical (recortada 6 px em cima e embaixo)
##   cantos   a ponta visível começa em x 13 (esquerdo) e termina em x 242,5 (direito); topo em y 20
## A borda violeta marca onde se pousa, em cima e embaixo (Inversão). Só as superfícies expostas recebem
## borda: onde um sólido encosta ou entra em outro, a emenda fica lisa (sem borda dupla nem canto no meio).

const TOPO := Rect2(0, 0, 256, 128)
const TOPO_APOIO := 20.0
const TETO := Rect2(256, 0, 256, 128)
const TETO_APOIO := 107.5
const FACE := Rect2(518, 6, 244, 244)
const PAREDE := Rect2(768, 6, 256, 244)
const PAREDE_FACE := 56.5
const CANTO_E := Rect2(256, 256, 256, 192)
const CANTO_E_PONTA := 13.0         # x local onde a rocha do canto esquerdo começa
const CANTO_D := Rect2(512, 256, 256, 192)
const CANTO_D_PONTA := 242.5        # x local onde a rocha do canto direito termina
const CANTO_ALTO := 180.0           # o canto termina em y 180 (local)
# UM56: 4 × 4 células de 512, base comum (256, 430), a 0,2275× (célula de 116,5 px no jogo)
const DECO_BASE := Vector2(256, 430)
const DECO_CHAO := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11]      # 12–15 são fios

@export var blocos: Array = []          # Rect2 dos sólidos que recebem o terreno
@export var decorar := true
var evitar: Array = []                  # pontos (objetos da fase) onde a decoração não pousa
var tex: Texture2D
var deco: Texture2D
var _espera := 0.0
var _tom := Color.WHITE                 # tom do capítulo do bloco em desenho (UmArt.CAPITULOS)


func _ready() -> void:
	tex = UmArt.tex("UM55_terreno")
	deco = UmArt.tex("UM56_decoracao")
	set_process(Engine.is_editor_hint())
	_pontos_a_evitar()
	queue_redraw()


## Só no editor: acompanha os Solido_NN da fase enquanto eles são movidos ou redimensionados.
func _process(dt: float) -> void:
	_espera -= dt
	if _espera > 0.0:
		return
	_espera = 0.5
	var lv := get_parent().get_parent() if get_parent() != null else null
	if lv != null:
		var novos := TerrainDraw.solidos(lv)
		if novos != blocos:
			blocos = novos
			_pontos_a_evitar()
			queue_redraw()


func _pontos_a_evitar() -> void:
	evitar.clear()
	var lv := get_parent().get_parent() if get_parent() != null else null
	if lv == null:
		return
	for nome in ["Objetos", "Entidades"]:
		var c := lv.get_node_or_null(nome)
		if c == null:
			continue
		for n in c.get_children():
			if n is Node2D:
				evitar.append(n.position)


## Repete a peça src (região do atlas, px de jogo) cobrindo dest, com a grade presa em origin.
func _tile(src: Rect2, dest: Rect2, origin: Vector2) -> void:
	if dest.size.x <= 0.5 or dest.size.y <= 0.5:
		return
	var w := src.size.x
	var h := src.size.y
	var i := floori((dest.position.x - origin.x) / w)
	while origin.x + i * w < dest.end.x:
		var j := floori((dest.position.y - origin.y) / h)
		while origin.y + j * h < dest.end.y:
			var cel := Rect2(origin + Vector2(i * w, j * h), src.size)
			var r := cel.intersection(dest)
			if r.size.x > 0.0 and r.size.y > 0.0:
				draw_texture_rect_region(tex, r, Rect2(src.position + (r.position - cel.position), r.size), _tom)
			j += 1
		i += 1


## Tira de [a, b] os intervalos cobertos.
static func _subtrai(a: float, b: float, cobertos: Array) -> Array:
	var segs := [Vector2(a, b)]
	for c: Vector2 in cobertos:
		var novos := []
		for s: Vector2 in segs:
			if c.y <= s.x or c.x >= s.y:
				novos.append(s)
				continue
			if c.x > s.x:
				novos.append(Vector2(s.x, c.x))
			if c.y < s.y:
				novos.append(Vector2(c.y, s.y))
		segs = novos
	return segs.filter(func(s): return s.y - s.x > 2.0)


## Trechos expostos de cada lado do bloco: "topo" e "base" em x, "esq" e "dir" em y.
func _expostos(r: Rect2) -> Dictionary:
	var cima := []
	var baixo := []
	var esq := []
	var dir := []
	for b: Rect2 in blocos:
		if b == r:
			continue
		if b.position.y < r.position.y - 1.0 and b.end.y > r.position.y - 2.0:
			cima.append(Vector2(b.position.x, b.end.x))
		if b.position.y < r.end.y + 2.0 and b.end.y > r.end.y + 1.0:
			baixo.append(Vector2(b.position.x, b.end.x))
		if b.position.x < r.position.x - 1.0 and b.end.x > r.position.x - 2.0:
			esq.append(Vector2(b.position.y, b.end.y))
		if b.position.x < r.end.x + 2.0 and b.end.x > r.end.x + 1.0:
			dir.append(Vector2(b.position.y, b.end.y))
	return {
		"topo": _subtrai(r.position.x, r.end.x, cima), "base": _subtrai(r.position.x, r.end.x, baixo),
		"esq": _subtrai(r.position.y, r.end.y, esq), "dir": _subtrai(r.position.y, r.end.y, dir)}


func _draw() -> void:
	if tex == null:
		return
	var ex := []
	for r: Rect2 in blocos:
		ex.append(_expostos(r))
	# 1) rocha  2) paredes  3) borda de baixo  4) borda de cima  5) cantos  6) decoração
	var tons := []
	for r: Rect2 in blocos:
		tons.append(UmArt.ambiente(r.get_center().x, "terreno"))
	for k in blocos.size():
		_tom = tons[k]
		_tile(FACE, blocos[k], blocos[k].position)
	for k in blocos.size():
		_tom = tons[k]
		_paredes(blocos[k], ex[k])
	for k in blocos.size():
		_tom = tons[k]
		_baixo(blocos[k], ex[k])
	for k in blocos.size():
		_tom = tons[k]
		_cima(blocos[k], ex[k])
	if decorar:
		for k in blocos.size():
			_tom = tons[k]
			_deco(blocos[k], ex[k])
	_tom = Color.WHITE


func _paredes(r: Rect2, e: Dictionary) -> void:
	if r.size.y <= 2.0 * TOPO_APOIO + 8.0:
		return
	var larg := PAREDE_FACE + minf(60.0, r.size.x * 0.5)
	for s: Vector2 in e["esq"]:
		var y0 := maxf(s.x, r.position.y + TOPO_APOIO)
		var y1 := minf(s.y, r.end.y - TOPO_APOIO)
		_tile(PAREDE, Rect2(r.position.x - PAREDE_FACE, y0, larg, y1 - y0), Vector2(r.position.x - PAREDE_FACE, r.position.y))
	for s: Vector2 in e["dir"]:
		var y0 := maxf(s.x, r.position.y + TOPO_APOIO)
		var y1 := minf(s.y, r.end.y - TOPO_APOIO)
		draw_set_transform(Vector2(r.end.x, 0), 0.0, Vector2(-1, 1))
		_tile(PAREDE, Rect2(-PAREDE_FACE, y0, larg, y1 - y0), Vector2(-PAREDE_FACE, r.position.y))
		draw_set_transform(Vector2.ZERO)


func _baixo(r: Rect2, e: Dictionary) -> void:
	var meio := r.position.y + r.size.y * 0.5
	var y_teto := r.end.y - TETO_APOIO
	var y0 := maxf(meio, y_teto)
	for s: Vector2 in e["base"]:
		_tile(TETO, Rect2(s.x, y0, s.y - s.x, r.end.y + TETO.size.y - TETO_APOIO - y0), Vector2(r.position.x, y_teto))


func _cima(r: Rect2, e: Dictionary) -> void:
	var meio := r.position.y + r.size.y * 0.5
	var y_topo := r.position.y - TOPO_APOIO
	var alto := minf(TOPO.size.y, meio - y_topo)
	var lado_e: bool = not e["esq"].is_empty() and e["esq"][0].x <= r.position.y + 1.0
	var lado_d: bool = not e["dir"].is_empty() and e["dir"][0].x <= r.position.y + 1.0
	for s: Vector2 in e["topo"]:
		var x0 := s.x
		var x1 := s.y
		var meia := (x1 - x0) * 0.5
		var canto_e := lado_e and absf(s.x - r.position.x) < 1.0
		var canto_d := lado_d and absf(s.y - r.end.x) < 1.0
		var ce := minf(meia, CANTO_E.size.x - CANTO_E_PONTA) if canto_e else 0.0
		var cd := minf(meia, CANTO_D_PONTA) if canto_d else 0.0
		_tile(TOPO, Rect2(x0 + ce, y_topo, x1 - x0 - ce - cd, alto), Vector2(r.position.x, y_topo))
		var lim := minf(r.size.y * 0.5 + TOPO_APOIO, CANTO_ALTO)
		if canto_e:
			var o := Vector2(x0 - CANTO_E_PONTA, y_topo)
			_tile(CANTO_E, Rect2(x0, y_topo, ce, lim), o)
		if canto_d:
			var o2 := Vector2(x1 - CANTO_D_PONTA, y_topo)
			_tile(CANTO_D, Rect2(x1 - cd, y_topo, cd, lim), o2)


## Peças da UM56 pousadas nos trechos de topo expostos e largos, longe dos objetos (sempre as mesmas).
func _deco(r: Rect2, e: Dictionary) -> void:
	if r.size.y < 30.0:
		return
	var lado := 512.0 * UmArt.K
	for s: Vector2 in e["topo"]:
		var comp := s.y - s.x
		if comp < 300.0:
			continue
		var rng := RandomNumberGenerator.new()
		rng.seed = int(s.x * 13.0 + r.position.y * 7.0)
		var n := int(comp / 420.0)
		for k in n:
			var x := s.x + (k + 0.5) * comp / n + rng.randf_range(-50.0, 50.0)
			var q: int = DECO_CHAO[rng.randi() % DECO_CHAO.size()]
			x = clampf(x, s.x + 70.0, s.y - 70.0)
			var livre := true
			for p: Vector2 in evitar:
				if absf(p.x - x) < 90.0 and p.y > r.position.y - 160.0 and p.y < r.position.y + 40.0:
					livre = false
					break
			if not livre:
				continue
			var src := Rect2(Vector2((q % 4) * 256, floori(q / 4.0) * 256), Vector2(256, 256))
			var dest := Rect2(Vector2(x, r.position.y) - DECO_BASE * UmArt.K, Vector2(lado, lado))
			draw_texture_rect_region(deco, dest, src, Color(0.85, 0.85, 0.92, 0.9) * _tom)
