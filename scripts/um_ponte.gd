class_name UmPonte
extends StaticBody2D
## Ponte de Sombra (Umbra, M4): faixa de tecido do vazio sólida só onde a luz não bate, em células de 24 px.
## Cada célula olha a luz no seu topo: iluminada = some; 0,25 s antes de a luz chegar, pisca (aviso).
## Camada de plataforma de mão única (256): sustenta por cima e não bloqueia a luz.

const CEL := 24.0

var umbra: Umbra
var rect: Rect2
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
			if s:
				formar[i] = 0.0
		formar[i] = minf(1.0, formar[i] + dt * 6.0)
	queue_redraw()


func _draw() -> void:
	var h := rect.size.y
	for i in shapes.size():
		var x := i * CEL
		var r := Rect2(x + 0.5, 0, CEL - 1.0, h)
		if solid[i]:
			var a: float = 1.0 if not warn[i] else (0.35 if fmod(t, 0.12) < 0.06 else 1.0)
			var k: float = formar[i]
			var rr := Rect2(r.position + Vector2(0, h * (1.0 - k) * 0.5), Vector2(r.size.x, h * k))
			draw_rect(rr, Color(UmArt.TECIDO[0], a))
			for j in 3:
				var y := rr.position.y + 4.0 + j * 6.0
				if y < rr.end.y - 2.0:
					draw_line(Vector2(x + 2, y), Vector2(x + CEL - 2, y + 3), Color(UmArt.TECIDO[1], a), 1.5)
			draw_line(Vector2(x, rr.position.y), Vector2(x + CEL, rr.position.y), Color(UmArt.BORDA, 0.85 * a), 2.0)
		else:
			draw_rect(r, Color(UmArt.LUZ, 0.08))
			draw_rect(r, Color(UmArt.TECIDO[1], 0.35), false, 1.0)
