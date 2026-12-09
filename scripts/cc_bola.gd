class_name CcBola
extends Enemy
## Bola de neve gigante do Eco-Yeti (Ato II, dobra de Nivária). Rola pelo chão da arena e machuca no contato.
## O chute (ou a bola de neve) do Yeti devolve a bola: ela rola de volta e, ao alcançar o Eco, abre a guarda dele.
## Outras formas não a desviam.

const R := 44.0
const VEL := 430.0

var eco
var dir := 1
var volta := false
var giro := 0.0


func _ready() -> void:
	hp = 99
	max_hp = 99
	heavy = true
	drops = 0
	main_color = Color(0.9, 0.95, 1.0)
	collision_layer = 0
	collision_mask = 0
	setup_hurt(Vector2(R * 1.8, R * 1.8), Vector2(0, -R))
	z_index = 5
	AudioMgr.sfx("esteira", global_position, -4.0, 0.05)


func _physics_process(dt: float) -> void:
	t += dt
	flash = maxf(0.0, flash - dt)
	stun = 1.0 if volta else 0.0          # voltando para o Eco, não machuca o jogador
	global_position.x += dir * VEL * (1.35 if volta else 1.0) * dt
	giro += dir * VEL * dt / R
	if volta and eco != null and is_instance_valid(eco) and absf(global_position.x - eco.global_position.x) < 50.0:
		eco.bola_volta()
		_estoura()
		return
	if global_position.x < Camara.ARENA.position.x - 80.0 or global_position.x > Camara.ARENA.end.x + 80.0:
		queue_free()
	queue_redraw()


func take_hit(_dmg: int, _from: Vector2) -> void:
	var p: Player = level.player
	if volta or p == null or not is_instance_valid(p) or p.form != "yeti":
		flash = 0.06
		return
	volta = true
	dir = -dir
	flash = 0.12
	AudioMgr.sfx("acerto", global_position, 0.0, 0.05)
	level.main.add_shake(6.0)


func _estoura() -> void:
	Fx.burst(level.fx, global_position + Vector2(0, -R), Color(0.95, 0.98, 1.0), 26, 360, 0.6, 0.08, 300)
	var sf := SpriteFrames.new()
	sf.remove_animation("default")
	UmArt.add_anim(sf, "quebrar", "EC103_bola", 6, 380, 250, 6, 14.0, false, 1)
	var q := UmArt.anim_sprite(sf, Vector2(190, 125), 0.5 / UmArt.IMPORT)
	q.global_position = global_position + Vector2(0, -R)
	q.z_index = 5
	level.fx.add_child(q)
	q.play("quebrar")
	q.animation_finished.connect(q.queue_free)
	queue_free()


func die() -> void:
	pass


## EC103_bola: fileira 1 rolar (6 quadros, giro em volta do centro (190, 125)), a 0,5×.
func _draw() -> void:
	var c := Vector2(0, -R)
	draw_circle(c + Vector2(0, R - 4), R * 0.9, Color(0, 0, 0, 0.25))
	var q := posmod(int(giro / TAU * 6.0 * 2.0), 6)
	var mod := Color.WHITE if flash <= 0.0 else Color(1.8, 1.8, 1.8)
	UmArt.draw_cell(self, "EC103_bola", q, 380, 250, 6, Rect2(c - Vector2(190, 125) * 0.5, Vector2(380, 250) * 0.5), mod)
	if volta:
		draw_arc(c, R + 6.0, 0, TAU, 32, Color(1.0, 0.55, 0.8, 0.7), 3.0, true)
