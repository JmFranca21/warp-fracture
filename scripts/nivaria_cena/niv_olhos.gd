@tool
class_name NivOlhos
extends Node2D
## Olhos vermelhos no escuro: acendem, encaram, piscam e somem, cada um no seu ritmo (só desenho).
## A posição é o meio do par. Arte de tools/import_gigante.py.

const FOLHA := preload("res://assets/nivaria/props/olhos.png")
const QUADRO := Vector2(500, 220)
const LARGURA := {"pequeno": 55.0, "medio": 110.0, "grande": 210.0}

@export_enum("pequeno", "medio", "grande") var tamanho := "medio":
	set(v):
		tamanho = v
		queue_redraw()
## Atrás do elevador e da coluna do poço; desligado, fica na frente da arte da arena.
@export var ao_fundo := false

var glow: Sprite2D
var t := 0.0
var fica := 4.0          # segundos olhando
var some := 2.0          # segundos no escuro
var pisca := 2.0         # momento da piscada
var quadro := 3
var abre := 1.0          # 1 aberto, 0 fechado
var rng := RandomNumberGenerator.new()


func _ready() -> void:
	z_index = -12 if ao_fundo else 0
	if Engine.is_editor_hint():
		set_process(false)
		return
	rng.seed = int(position.x * 31.0 + position.y)
	glow = Art.glow(Color(1.0, 0.1, 0.12, 0.5), LARGURA[tamanho] * 0.8)
	add_child(glow)
	_sorteia()
	t = rng.randf_range(0.0, fica + some)


func _sorteia() -> void:
	t = 0.0
	fica = rng.randf_range(3.0, 6.0)
	some = rng.randf_range(0.8, 2.6)
	pisca = rng.randf_range(1.0, fica - 1.2)


func _process(dt: float) -> void:
	t += dt
	if t > fica + some:
		_sorteia()
	visible = t < fica
	if not visible:
		return
	# acende em meio segundo, encara e apaga
	var q := 3 + int(t * 5.0) % 2
	if t < 0.5:
		q = int(t * 8.0)
	elif t > fica - 0.5:
		q = mini(7, 5 + int((t - fica + 0.5) * 6.0))
	var a := minf(clampf(t / 0.15, 0.0, 1.0), clampf((fica - t) / 0.15, 0.0, 1.0))
	a = minf(a, clampf(absf(t - pisca) / 0.11, 0.06, 1.0))
	glow.modulate.a = 0.5 * a * [0.25, 0.5, 0.8, 1.0, 1.0, 0.7, 0.4, 0.2][q]
	if q != quadro or a != abre:
		quadro = q
		abre = a
		queue_redraw()


func _draw() -> void:
	var w: float = LARGURA[tamanho] * QUADRO.x / 420.0
	var h := w * QUADRO.y / QUADRO.x * abre
	draw_texture_rect_region(FOLHA, Rect2(-w / 2.0, -h / 2.0, w, h), Rect2(Vector2(quadro % 4, quadro / 4) * QUADRO, QUADRO))
