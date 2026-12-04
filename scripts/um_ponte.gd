class_name UmPonte
extends StaticBody2D
## Ponte de Sombra (Umbra, M4): faixa de tecido do vazio sólida só onde a luz não bate, em células de 24 px.
## Cada célula olha a luz no seu topo: iluminada = some; 0,25 s antes de a luz chegar, pisca (aviso).
## Camada de plataforma de mão única (256): sustenta por cima e não bloqueia a luz.

const CEL := 24.0

var umbra: Umbra
@export var rect: Rect2
var shapes: Array = []
var solid: Array = []
var warn: Array = []
var formar: Array = []        # 0→1: a célula se recompõe ao sair da luz
var t := 0.0


func _ready() -> void:
	collision_layer = Player.ONEWAY_LAYER
	collision_mask = 0
	position = rect.position
	z_index = 2
	var n := int(ceil(rect.size.x / CEL))
	for i in n:
		var cs := CollisionShape2D.new()
		var r := RectangleShape2D.new()
		r.size = Vector2(CEL, rect.size.y)
		cs.shape = r
		cs.position = Vector2(i * CEL + CEL / 2.0, rect.size.y / 2.0)
		cs.one_way_collision = true
		add_child(cs)
		shapes.append(cs)
		solid.append(true)
		warn.append(false)
		formar.append(1.0)


func cell_top(i: int) -> Vector2:
	return global_position + Vector2(i * CEL + CEL / 2.0, 3.0)


func _physics_process(dt: float) -> void:
	t += dt
	for i in shapes.size():
		var pt := cell_top(i)
		var s := umbra.lit_at(pt) <= 0.0
		warn[i] = s and umbra.lit_soon(pt)
		if s != solid[i]:
			solid[i] = s
			(shapes[i] as CollisionShape2D).set_deferred("disabled", not s)
			formar[i] = 0.0             # sólida: forma; iluminada: abre (quatro quadros cada)
		formar[i] = minf(1.0, formar[i] + dt * 6.0)
	queue_redraw()


## UM60 em ordem de leitura: 0–1 sólida, 2–3 aviso, 4–5 iluminada, 6–9 formar, 10–13 abrir, 14–15 pontas.
func _draw() -> void:
	var n := shapes.size()
	for i in n:
		var q := 4 + (int(t * 6.0 + i) % 2)
		var k: float = formar[i]
		if solid[i]:
			if warn[i]:
				q = 2 if fmod(t, 0.12) < 0.06 else 3
			elif k < 1.0:
				q = 6 + mini(3, int(k * 4.0))
			elif i == 0:
				q = 14
			elif i == n - 1:
				q = 15
			else:
				q = i % 2
		elif k < 1.0:
			q = 10 + mini(3, int(k * 4.0))
		UmArt.draw_cell(self, "UM60_ponte", q, 96, 88, 8, Rect2(i * CEL, 0, CEL, 22))
