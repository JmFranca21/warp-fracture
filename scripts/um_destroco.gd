class_name UmDestroco
extends AnimatableBody2D
## Destroço do Instante (Umbra): pedaço do Hélix parado no ar que anda pela trajetória da explosão quando o
## tempo da sala muda (p0 com t = 0, perto da máquina; p1 com t = 1, lançado). É plataforma (camada 1, também
## faz sombra no clarão) e leva quem está em cima. Arte provisória até a UM61.

var tipo := "laje"            # bancada, parede, monitor, tubo, porta, laje
var p0 := Vector2.ZERO        # canto de cima à esquerda com t = 0
var p1 := Vector2.ZERO        # com t = 1
var rect_size := Vector2(120, 26)
var giro := 0.0               # quanto gira (rad) entre t = 0 e t = 1 (só no desenho)
var t := 1.0
var _vel := 0.0


func _ready() -> void:
	collision_layer = 1
	collision_mask = 0
	sync_to_physics = true
	var cs := CollisionShape2D.new()
	var r := RectangleShape2D.new()
	r.size = rect_size
	cs.shape = r
	cs.position = rect_size / 2.0
	add_child(cs)
	position = p0.lerp(p1, t)
	z_index = 1


func set_t(v: float) -> void:
	_vel = absf(v - t)
	t = v
	position = p0.lerp(p1, t)
	queue_redraw()


func _draw() -> void:
	var w := rect_size.x
	var h := rect_size.y
	var andando := _vel > 0.0001
	var aco := [Color("2a3648"), Color("3a4a5e"), Color("5b6b80")]
	draw_rect(Rect2(Vector2.ZERO, rect_size), aco[0])
	draw_rect(Rect2(Vector2.ZERO, Vector2(w, minf(8.0, h * 0.4))), aco[1])
	match tipo:
		"bancada":
			draw_rect(Rect2(6, h * 0.45, w - 12, 3), aco[2])
			draw_line(Vector2(12, h), Vector2(12, h + 12), aco[1], 4.0)
			draw_line(Vector2(w - 12, h), Vector2(w - 12, h + 12), aco[1], 4.0)
		"monitor":
			draw_rect(Rect2(8, 4, w - 16, h - 8), Color("101923"))
			draw_rect(Rect2(12, 8, w - 24, h - 16), Color(0.18, 0.78, 0.9, 0.35))
		"tubo":
			draw_circle(Vector2(8, h / 2.0), h / 2.0, aco[1])
			draw_circle(Vector2(w - 8, h / 2.0), h / 2.0, aco[1])
		"porta":
			draw_rect(Rect2(4, 4, w - 8, h - 8), Color("1e2a3a"))
			for i in 4:
				draw_line(Vector2(8 + i * (w - 16) / 3.0, 6), Vector2(8 + i * (w - 16) / 3.0 - 6, h - 6), Color(1.0, 0.75, 0.2, 0.6), 3.0)
		"parede":
			for i in int(w / 30.0):
				draw_rect(Rect2(6 + i * 30, h * 0.35, 18, h * 0.3), Color("1e2a3a"))
	# borda de luz parada (topo plano: dá para pisar) e, andando, mais forte
	draw_line(Vector2(0, 0), Vector2(w, 0), Color(0.62, 0.85, 1.0, 0.95 if andando else 0.6), 2.5)
	draw_rect(Rect2(Vector2.ZERO, rect_size), Color(0.62, 0.85, 1.0, 0.25), false, 1.0)
	# rastro de movimento congelado, apontando para onde ela iria
	var d := (p1 - p0).normalized()
	if d != Vector2.ZERO:
		for i in 3:
			var o := -d * (14.0 + i * 12.0)
			draw_line(Vector2(w / 2.0, h / 2.0) + o + Vector2(0, -6), Vector2(w / 2.0, h / 2.0) + o + Vector2(0, 6), Color(0.62, 0.85, 1.0, 0.25 - i * 0.07), 3.0)
