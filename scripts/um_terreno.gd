@tool
class_name UmTerreno
extends Node2D
## Terreno de Umbra (UM55) e decoração das ilhas (UM56). Só desenha: as colisões são os sólidos da fase.
## O atlas foi pintado a 2× e importado a 0,5: um pixel da textura é um pixel do jogo.
## Peças (em px do jogo, metade do original): topo com apoio em y 20, teto com apoio em y 107,5, face que
## repete, parede com a face em x 56,5 e os cantos superiores com o topo em (255,5, 20) e (0, 20).
## A borda violeta das peças marca onde se pousa, também embaixo (Inversão).

const TOPO := Rect2(0, 0, 256, 128)
const TOPO_APOIO := 20.0
const TETO := Rect2(256, 0, 256, 128)
const TETO_APOIO := 107.5
const FACE := Rect2(512, 0, 256, 256)
const PAREDE := Rect2(768, 0, 256, 256)
const PAREDE_FACE := 56.5
const CANTO_E := Rect2(256, 256, 256, 192)
const CANTO_E_TOPO := Vector2(255.5, 20)
const CANTO_D := Rect2(512, 256, 256, 192)
const CANTO_D_TOPO := Vector2(0, 20)
# UM56: 4 × 4 células de 512, base comum (256, 430), a 0,2275× (célula de 116,5 px no jogo)
const DECO_BASE := Vector2(256, 430)
const DECO_CHAO := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11]      # 12–15 são fios, que ficam para as bordas de baixo

@export var blocos: Array = []          # Rect2 dos sólidos que recebem o terreno
@export var decorar := true
var tex: Texture2D
var deco: Texture2D


var _espera := 0.0


func _ready() -> void:
	tex = UmArt.tex("UM55_terreno")
	deco = UmArt.tex("UM56_decoracao")
	set_process(Engine.is_editor_hint())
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
			queue_redraw()


## Repete a peça src (região do atlas, px de jogo) cobrindo dest, com a grade presa em origin.
func _tile(src: Rect2, dest: Rect2, origin: Vector2) -> void:
	if dest.size.x <= 0.0 or dest.size.y <= 0.0:
		return
	var w := src.size.x
	var h := src.size.y
	var i0 := floori((dest.position.x - origin.x) / w)
	var j0 := floori((dest.position.y - origin.y) / h)
	var i := i0
	while origin.x + i * w < dest.end.x:
		var j := j0
		while origin.y + j * h < dest.end.y:
			var cel := Rect2(origin + Vector2(i * w, j * h), src.size)
			var r := cel.intersection(dest)
			if r.size.x > 0.0 and r.size.y > 0.0:
				draw_texture_rect_region(tex, r, Rect2(src.position + (r.position - cel.position), r.size))
			j += 1
		i += 1


func _draw() -> void:
	if tex == null:
		return
	for b in blocos:
		_bloco(b)
	if decorar:
		for b in blocos:
			_deco(b)


## Outro bloco encostado no lado (dir = −1 esquerda, 1 direita) na mesma altura de topo: a emenda não
## ganha canto nem parede, para o chão seguir contínuo.
func _vizinho(r: Rect2, dir: int) -> bool:
	for b: Rect2 in blocos:
		if b == r:
			continue
		var x_lado := r.position.x if dir < 0 else r.end.x
		var x_b := b.end.x if dir < 0 else b.position.x
		if absf(x_lado - x_b) < 8.0 and b.position.y < r.end.y and b.end.y > r.position.y:
			if absf(b.position.y - r.position.y) < 8.0 or (b.position.y < r.position.y and b.end.y > r.end.y - 4.0):
				return true
	return false


func _bloco(r: Rect2) -> void:
	var meio := r.position.y + r.size.y * 0.5
	var viz_e := _vizinho(r, -1)
	var viz_d := _vizinho(r, 1)
	_tile(FACE, r, r.position)
	# lados (a parede da esquerda; a da direita é a mesma, espelhada)
	if r.size.y > 60.0:
		var lado := Rect2(-PAREDE_FACE, TOPO_APOIO, PAREDE_FACE + minf(60.0, r.size.x * 0.5), r.size.y - TOPO_APOIO * 2.0)
		if not viz_e:
			draw_set_transform(r.position)
			_tile(PAREDE, lado, Vector2(-PAREDE_FACE, 0))
		if not viz_d:
			draw_set_transform(Vector2(r.end.x, r.position.y), 0.0, Vector2(-1, 1))
			_tile(PAREDE, lado, Vector2(-PAREDE_FACE, 0))
		draw_set_transform(Vector2.ZERO)
	# embaixo (teto: apoio na face de baixo) e em cima (topo), cada um até o meio do bloco
	var y_teto := r.end.y - TETO_APOIO
	_tile(TETO, Rect2(r.position.x, maxf(meio, y_teto), r.size.x, r.end.y + TETO.size.y - TETO_APOIO - maxf(meio, y_teto)), Vector2(r.position.x, y_teto))
	var y_topo := r.position.y - TOPO_APOIO
	_tile(TOPO, Rect2(r.position.x, y_topo, r.size.x, minf(TOPO.size.y, meio - y_topo)), Vector2(r.position.x, y_topo))
	# cantos de cima, recortados ao bloco (não passam do meio nem da metade da largura)
	var lim := minf(r.size.y * 0.5 + TOPO_APOIO, CANTO_E.size.y)
	var meia := minf(r.size.x * 0.5, CANTO_E_TOPO.x)
	if not viz_e:
		var ce := Rect2(r.position - CANTO_E_TOPO, CANTO_E.size)
		_tile(CANTO_E, Rect2(ce.position.x, ce.position.y, CANTO_E_TOPO.x + meia, lim), ce.position)
	if not viz_d:
		var cd := Rect2(Vector2(r.end.x, r.position.y) - CANTO_D_TOPO, CANTO_D.size)
		_tile(CANTO_D, Rect2(r.end.x - meia, cd.position.y, meia + CANTO_D.size.x, lim), cd.position)


## Peças da UM56 pousadas no topo dos blocos largos, escolhidas pela posição (sempre as mesmas).
func _deco(r: Rect2) -> void:
	if r.size.x < 260.0 or r.size.y < 30.0:
		return
	var rng := RandomNumberGenerator.new()
	rng.seed = int(r.position.x * 13.0 + r.position.y * 7.0)
	var n := int(r.size.x / 380.0)
	var lado := 512.0 * UmArt.K
	for k in n:
		var x := r.position.x + (k + 0.5) * r.size.x / n + rng.randf_range(-60.0, 60.0)
		var q: int = DECO_CHAO[rng.randi() % DECO_CHAO.size()]
		var src := Rect2(Vector2((q % 4) * 256, floori(q / 4.0) * 256), Vector2(256, 256))
		var dest := Rect2(Vector2(x, r.position.y) - DECO_BASE * UmArt.K, Vector2(lado, lado))
		draw_texture_rect_region(deco, dest, src, Color(1, 1, 1, 0.92))
