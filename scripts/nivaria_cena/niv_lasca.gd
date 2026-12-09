class_name NivLasca
extends EnemyBullet
## Estalactite que o morcego atira: congela o Yeti por 1 segundo, sem tirar vida. O chute giratório a desfaz.

const CONGELA := 1.0
const FOLHA := preload("res://assets/nivaria/props/estalactite_tiro.png")


func _ready() -> void:
	color = Color(0.6, 0.9, 1.0)
	radius = 9.0
	life = 2.2
	super._ready()
	gl.show_behind_parent = true      # o brilho não lava a arte
	gl.modulate.a = 0.4


func _draw() -> void:
	# gira em torno do próprio eixo, com a ponta para onde vai
	draw_set_transform(Vector2.ZERO, vel.angle() - PI / 2.0)
	draw_line(Vector2(0, -44), Vector2(0, -10), Color(0.7, 0.93, 1.0, 0.3), 7.0, true)
	draw_texture_rect_region(FOLHA, Rect2(-12, -34, 24, 50), Rect2((int(t * 18.0) % 4) * 48, 0, 48, 100))


## Quebra em lascas de gelo (GL8_fx_lasca).
func pop() -> void:
	if is_queued_for_deletion() or delay > 0.0:
		return
	FxAnim.tira(get_parent(), "res://assets/nivaria/gl/fx_lasca.png", 6, global_position + Vector2(0, -10), 0.32, 18.0)
	queue_free()
