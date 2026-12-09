class_name UmPorta
extends StaticBody2D
## Porta de Umbra (uma laje do Hélix caída que o tecido segura): sólida (camada 1, bloqueia a luz) e aberta
## enquanto a Placa de mesmo id estiver apertada, mais 0,4 s. Desliza para cima ao abrir.

const FOLGA := 0.4

var umbra: Umbra
@export var pid := ""
@export var rect: Rect2
var aberta := false
var k := 0.0                  # 0 = fechada, 1 = aberta
var folga := 0.0
var cs: CollisionShape2D


func _ready() -> void:
	collision_layer = 1
	collision_mask = 0
	position = rect.position
	cs = CollisionShape2D.new()
	var r := RectangleShape2D.new()
	r.size = rect.size
	cs.shape = r
	cs.position = rect.size / 2.0
	add_child(cs)
	z_index = 3


func _physics_process(dt: float) -> void:
	var on := false
	for pl in get_tree().get_nodes_in_group("um_placa"):
		if pl.pid == pid and pl.apertada:
			on = true
	if on:
		folga = FOLGA
	else:
		folga -= dt
	var quer := folga > 0.0
	if quer != aberta:
		aberta = quer
		cs.set_deferred("disabled", aberta)
		AudioMgr.sfx("porta_abre" if aberta else "porta_fecha", global_position, -4.0, 0.05)
	k = move_toward(k, 1.0 if aberta else 0.0, dt * 6.0)
	queue_redraw()


func _draw() -> void:
	var off := -rect.size.y * 0.92 * k
	var r := Rect2(Vector2(0, off), rect.size)
	draw_rect(r, Color("1e2a3a"))
	draw_rect(Rect2(r.position + Vector2(4, 6), Vector2(rect.size.x - 8, rect.size.y - 12)), Color("2a3a50"))
	draw_line(r.position + Vector2(rect.size.x / 2.0, 10), r.position + Vector2(rect.size.x / 2.0, rect.size.y - 10), Color(UmArt.MEMBRANA, 0.8 if aberta else 0.4), 2.0)
	draw_rect(r, Color(UmArt.BORDA, 0.5), false, 1.5)
