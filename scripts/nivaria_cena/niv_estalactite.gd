@tool
class_name NivEstalactite
extends Node2D
## Estalactite solta no teto da caverna. A posição do nó é o ponto em que ela se prende ao teto.
##  normal       – a bola de neve a derruba; ela finca no chão e vira um degrau
##  cai_sozinha  – treme e cai quando o Yeti passa embaixo; fere e se estilhaça

@export var comprimento := 110.0:
	set(v):
		comprimento = v
		queue_redraw()
@export var largura := 72.0:
	set(v):
		largura = v
		queue_redraw()
@export var cai_sozinha := false:
	set(v):
		cai_sozinha = v
		queue_redraw()

const AVISO := 0.5           # segundos tremendo antes de cair
## GL35 (tools/import_gl_nivaria.py gelo_estalactite): recorte, raiz de rocha (fração da altura), altura/largura do gelo
const ARTE := preload("res://assets/nivaria/gl/estalactites_gl.png")
const MODELOS := [[Rect2(0, 0, 110, 300), 0.2, 3.6], [Rect2(114, 0, 174, 300), 0.27, 1.6],
	[Rect2(292, 0, 162, 300), 0.3, 2.3], [Rect2(458, 0, 221, 300), 0.42, 1.1]]
const FINCA := 10.0          # quanto da ponta entra no chão

var level                    # Level (o Nivaria preenche)
var broken := false          # lido pela bola de neve e pelo chute
var state := 0               # 0 presa · 1 tremendo · 2 caindo · 3 fincada
var t := 0.0
var vy := 0.0
var stop_y := 0.0
var hurt_done := false
var body: StaticBody2D


func _ready() -> void:
	if Engine.is_editor_hint():
		return
	z_index = -1      # presa: a rocha cobre a raiz
	body = StaticBody2D.new()
	body.collision_layer = 1
	body.collision_mask = 0
	body.set_meta("breakable", self)
	var cp := CollisionPolygon2D.new()
	cp.polygon = PackedVector2Array([Vector2(-largura / 2.0, 0), Vector2(largura / 2.0, 0), Vector2(0, comprimento)])
	body.add_child(cp)
	add_child(body)


func take_hit(_dmg: int, _from: Vector2) -> void:
	if state == 0:
		_soltar(0.18)


func _soltar(aviso: float) -> void:
	state = 1
	t = aviso
	broken = true
	AudioMgr.sfx("caixa_quebra", global_position, -8.0, 0.2)


func _physics_process(dt: float) -> void:
	if Engine.is_editor_hint() or level == null:
		return
	var p = level.player
	var ok: bool = is_instance_valid(p) and not p.dead
	match state:
		0:
			if cai_sozinha and ok:
				var d: Vector2 = p.global_position - global_position
				if absf(d.x) < 95.0 and d.y > 0.0 and d.y < 700.0:
					_soltar(AVISO)
		1:
			t -= dt
			queue_redraw()
			if t <= 0.0:
				_cair()
		2:
			vy = minf(vy + 1500.0 * dt, 1000.0)
			global_position.y = minf(global_position.y + vy * dt, stop_y)
			if ok and not hurt_done:
				var d: Vector2 = p.global_position + Vector2(0, -38) - global_position
				if absf(d.x) < largura * 0.3 + 16.0 and d.y > 0.0 and d.y < comprimento + 30.0:
					hurt_done = true
					p.hurt(global_position)
			if global_position.y >= stop_y:
				_bater()


func _cair() -> void:
	body.queue_free()
	var q := PhysicsRayQueryParameters2D.create(global_position + Vector2(0, comprimento + 2.0),
		global_position + Vector2(0, comprimento + 2000.0), 1, [body.get_rid()])
	var hit := get_world_2d().direct_space_state.intersect_ray(q)
	stop_y = (hit["position"].y if not hit.is_empty() else global_position.y + 2000.0) - comprimento + FINCA
	state = 2
	z_index = 1
	queue_redraw()


func _bater() -> void:
	var tip := global_position + Vector2(0, comprimento - FINCA)
	AudioMgr.sfx("caixa_quebra", tip, -1.0, 0.1)
	Fx.burst(level.fx, tip, Color(0.75, 0.92, 1.0, 0.95), 10, 280, 0.5, 0.07, 420)
	level.main.add_shake(4.0)
	if cai_sozinha:
		# estilhaço do GL35: a célula de 192×256 tem a ponta embaixo
		var k := comprimento / 150.0
		FxAnim.tira(level.fx, "res://assets/nivaria/gl/fx_estalactite.png", 4, tip + Vector2(0, -105.0 * k), k, 14.0)
		queue_free()
		return
	# fincada: a base larga vira um degrau atravessável por baixo
	state = 3
	var step := StaticBody2D.new()
	step.collision_layer = 256
	step.collision_mask = 0
	var cs := CollisionShape2D.new()
	var r := RectangleShape2D.new()
	r.size = Vector2(largura, 14)
	cs.shape = r
	cs.position = Vector2(0, 7)
	cs.one_way_collision = true
	cs.one_way_collision_margin = 8.0
	step.add_child(cs)
	add_child(step)
	queue_redraw()


func _draw() -> void:
	var w := largura / 2.0
	var L := comprimento
	var ox := sin(t * 80.0) * 2.5 if state == 1 else 0.0
	var a := Vector2(-w + ox, -6 if state == 0 else 0)
	var b := Vector2(w + ox, a.y)
	# o modelo do GL35 com a proporção mais parecida; o gelo vai de 0 até a ponta, a rocha fica acima (no teto)
	var m: Array = MODELOS[0]
	for mm: Array in MODELOS:
		if absf(float(mm[2]) - L / largura) < absf(float(m[2]) - L / largura):
			m = mm
	var r: Rect2 = m[0]
	var alto := L / (1.0 - float(m[1]))
	var larg := alto * r.size.x / r.size.y
	draw_texture_rect_region(ARTE, Rect2(Vector2(ox - larg / 2.0, L - alto), Vector2(larg, alto)), r)
	# rachaduras na raiz: sinal de que esta cai (as do cenário não têm)
	if state < 2:
		var c := Color(1, 1, 1, 0.95)
		draw_polyline(PackedVector2Array([Vector2(-w * 0.8, 7), Vector2(-w * 0.3, 15), Vector2(w * 0.05, 8), Vector2(w * 0.4, 18), Vector2(w * 0.75, 9)]), c, 2.0)
		draw_line(Vector2(-w * 0.3, 15), Vector2(-w * 0.2, 28), c, 1.5)
		draw_line(Vector2(w * 0.4, 18), Vector2(w * 0.25, 30), c, 1.5)
	elif state == 3:
		draw_line(a, b, Color(1, 1, 1, 0.95), 4.0)
	if Engine.is_editor_hint() and cai_sozinha:
		draw_string(ThemeDB.fallback_font, Vector2(-30, -12), "cai sozinha", HORIZONTAL_ALIGNMENT_LEFT, -1, 14, Color(1, 0.6, 0.5))
