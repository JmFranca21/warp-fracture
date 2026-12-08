class_name NivBola
extends Area2D
## Uma bola de neve rolando colina abaixo. Para o jogador e os golpes ela se comporta como um inimigo:
## encostar fere; a pequena quebra com um golpe e a grande não.

const VEL := 330.0
const ARTE_P := preload("res://assets/nivaria/gl/bola_p.png")   # GL24 (tools/import_gl_nivaria.py lote3)
const ARTE_G := preload("res://assets/nivaria/gl/bola_g.png")
const GRAV := 1250.0

var level
var grande := false
var fim_x := 0.0
var dead := false            # lidos por quem trata o "enemy"
var stun := 0.0
var r := 24.0
var vel := Vector2(-200, 0)
var no_chao := false
var antes := Vector2.ZERO
var arte: Node2D


func _ready() -> void:
	r = 58.0 if grande else 24.0
	z_index = 2
	collision_layer = 4
	collision_mask = 0
	monitoring = false
	set_meta("enemy", self)
	var cs := CollisionShape2D.new()
	var c := CircleShape2D.new()
	c.radius = r * 0.84
	cs.shape = c
	add_child(cs)
	arte = Node2D.new()
	arte.draw.connect(_desenha)
	add_child(arte)
	var po := CPUParticles2D.new()
	po.amount = 22 if grande else 10
	po.lifetime = 0.7
	po.texture = Art.glow_tex()
	po.position = Vector2(r * 0.3, r * 0.8)
	po.direction = Vector2(1, -1)
	po.spread = 35.0
	po.initial_velocity_min = 40.0
	po.initial_velocity_max = 150.0
	po.gravity = Vector2(0, 260)
	po.scale_amount_min = 0.04
	po.scale_amount_max = 0.1 if grande else 0.07
	po.color = Color(0.94, 0.97, 1.0, 0.7)
	po.z_index = -1
	add_child(po)
	antes = global_position


func take_hit(_dmg: int, from: Vector2) -> void:
	if dead:
		return
	if grande:
		Fx.burst(level.fx, global_position + (from - global_position).normalized() * r, Color(0.95, 0.98, 1.0, 0.9), 8, 160, 0.35, 0.05, 260)
		return
	_quebra()


func _quebra() -> void:
	dead = true
	AudioMgr.sfx("caixa_quebra", global_position, -5.0, 0.2)
	Fx.burst(level.fx, global_position, Color(0.95, 0.98, 1.0, 0.95), 14 if grande else 8, 300, 0.6, 0.09, 420)
	# estouro do GL24: a bola ocupa ~80 px da célula de 192
	FxAnim.tira(level.fx, "res://assets/nivaria/gl/fx_bola.png", 4, global_position, r * 2.4 / 80.0, 14.0)
	queue_free()


func _physics_process(dt: float) -> void:
	antes = global_position
	vel.x = move_toward(vel.x, -VEL, 400.0 * dt)
	vel.y += GRAV * dt
	var p := global_position + vel * dt
	var q := PhysicsRayQueryParameters2D.create(Vector2(p.x, p.y - r * 0.5), Vector2(p.x, p.y + r * 1.6 + 12.0), 1)
	var hit := get_world_2d().direct_space_state.intersect_ray(q)
	var chao: float = INF if hit.is_empty() else hit["position"].y - r / maxf(-hit["normal"].y, 0.75)
	if no_chao and chao - p.y < 9.0:
		p.y = chao                          # acompanha a ladeira
		vel.y = 0.0
	elif no_chao:
		no_chao = false                     # beirada do degrau: salta por cima de quem está encostado nele
		vel.y = -140.0
		p.y = global_position.y
	elif p.y >= chao:
		p.y = chao
		if vel.y > 220.0:
			Fx.burst(level.fx, p + Vector2(0, r), Color(0.95, 0.98, 1.0, 0.8), 16 if grande else 8, 170, 0.4, 0.07, 200)
			AudioMgr.sfx("pouso", p, 0.0 if grande else -8.0, 0.1)
			_treme(5.0)
		vel.y = 0.0
		no_chao = true
	global_position = p
	if no_chao:
		_treme(1.6)
	if p.x < fim_x or p.y > level.data["kill_y"]:
		_quebra()


func _treme(v: float) -> void:
	if grande and is_instance_valid(level.player) and level.player.global_position.distance_to(global_position) < 520.0:
		level.main.add_shake(v)


func _process(_dt: float) -> void:
	# liso em telas acima de 60 Hz, como o Yeti
	arte.position = (antes - global_position) * (1.0 - Engine.get_physics_interpolation_fraction())
	arte.rotation = (global_position.x + arte.position.x) / r
	arte.queue_redraw()


func _desenha() -> void:
	var tex: Texture2D = ARTE_G if grande else ARTE_P
	var d := r * 2.12            # a arte tem um pouco de neve solta em volta da bola
	var tam := Vector2(d, d * tex.get_height() / tex.get_width())
	arte.draw_texture_rect(tex, Rect2(-tam / 2.0, tam), false)
