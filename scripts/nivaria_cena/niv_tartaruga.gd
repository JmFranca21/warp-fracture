class_name NivTartaruga
extends NivBicho
## Tartaruga de gelo: o escudo em volta do casco devolve as bolas de neve. Só o chute giratório a vence:
## o primeiro parte o escudo, o segundo a derrota.
## Ao ver o Yeti, ela se recolhe, treme (aviso) e desliza para cima dele.

const RONDA := 110.0
const AVISO := 0.6
const DESLIZE := 350.0
const ESC_C := Vector2(0, -33)     # centro e raios do escudo
const ESC_R := Vector2(68, 56)
const FOLHA := preload("res://assets/nivaria/props/tartaruga.png")

var casa_x := 0.0
var escudo := true           # cai no primeiro chute
var estado := 0              # 0 ronda · 1 recolhida, tremendo · 2 deslizando · 3 descansando
var et := 0.0
var recarga := 0.5
var passo := 0.0
var brilho := 0.0            # clarão do escudo ao devolver uma bola


func _ready() -> void:
	add_to_group("escudos")
	heavy = true
	drops = 3
	main_color = Color(0.65, 0.9, 1.0)
	casa_x = global_position.x
	setup_body(Vector2(52, 40))
	floor_snap_length = 8.0
	setup_hurt(Vector2(74, 48), Vector2(0, -25))
	montar()


## O ponto está dentro do escudo? (a bola de neve pergunta)
func no_escudo(p: Vector2) -> bool:
	return escudo and not dead and ((p - global_position - ESC_C) / (ESC_R + Vector2(8, 8))).length() < 1.0


func escudo_bateu() -> void:
	brilho = 0.3
	AudioMgr.sfx("placas", global_position, -6.0, 0.1)


## O chute é o único golpe de 2 de dano do Yeti; qualquer outro bate no escudo.
func take_hit(dmg: int, from: Vector2) -> void:
	if dead:
		return
	if dmg < SpinKick.DMG:
		if escudo:
			escudo_bateu()
		return
	AudioMgr.sfx("caixa_quebra", global_position, 0.0, 0.05)
	Fx.burst(level.fx, global_position + Vector2(0, -26), Color(0.8, 0.95, 1.0, 0.95), 26, 380, 0.6, 0.08, 500)
	if not escudo:
		die()
		return
	# primeiro chute: perde o escudo, é empurrada e fica tonta
	escudo = false
	flash = 0.15
	level.main.add_shake(4.0)
	estado = 3
	et = 1.3
	velocity = Vector2(signf(global_position.x - from.x) * 330.0, -190.0)


func _physics_process(dt: float) -> void:
	tick(dt)
	antes = global_position
	brilho = maxf(0.0, brilho - dt)
	et -= dt
	recarga -= dt
	if (player() != null and player().kick_t > 0.0) or (estado == 3 and not escudo):
		stun = 0.05              # durante o chute, ou com ela tonta, encostar não fere
	velocity.y = minf(velocity.y + 1600.0 * dt, 900.0)
	match estado:
		0:
			if is_on_wall() or not _tem_chao(face):
				face = -face
			elif absf(global_position.x - casa_x) > RONDA and signf(global_position.x - casa_x) == face:
				face = -face
			velocity.x = face * 46.0
			var p := ve_jogador(300.0)
			if p != null and recarga <= 0.0 and absf(p.global_position.y - global_position.y) < 70.0 and is_on_floor():
				face = signf(p.global_position.x - global_position.x)
				estado = 1
				et = AVISO
				AudioMgr.sfx("rachadura", global_position, -6.0, 0.1)
		1:
			velocity.x = move_toward(velocity.x, 0.0, 600.0 * dt)
			if et <= 0.0:
				estado = 2
				et = 0.95
		2:
			velocity.x = face * DESLIZE
			if int(t * 30.0) % 3 == 0:
				Fx.burst(level.fx, global_position + Vector2(-face * 26.0, -2), Color(0.85, 0.96, 1.0, 0.7), 3, 110, 0.35, 0.05, 160)
			if et <= 0.0 or not _tem_chao(face) or (is_on_wall() and et < 0.85):
				estado = 3
				et = 1.1
		3:
			velocity.x = move_toward(velocity.x, 0.0, (700.0 if _tem_chao(signf(velocity.x)) else 6000.0) * dt)
			if et <= 0.0:
				estado = 0
				recarga = 0.9
	move_and_slide()
	passo += absf(velocity.x) * dt * 0.16
	# acompanha a inclinação da ladeira
	arte.rotation = lerp_angle(arte.rotation, get_floor_normal().angle() + PI / 2.0 if is_on_floor() else 0.0, minf(1.0, 10.0 * dt))


## Há chão logo à frente? (não cai das beiradas; degraus de até 40 px contam como chão)
func _tem_chao(lado: float) -> bool:
	if lado == 0.0 or not is_on_floor():
		return true
	var a := global_position + Vector2(lado * 40.0, -24)
	return not get_world_2d().direct_space_state.intersect_ray(PhysicsRayQueryParameters2D.create(a, a + Vector2(0, 64), 1)).is_empty()


## Coluna da folha para o estado atual (tools/import_tartaruga.py).
func _quadro() -> int:
	match estado:
		1:
			return 7 if et > AVISO - 0.16 else 8
		2:
			return 9 if et > 0.83 else 10 + int(t * 16.0) % 2
		3:
			if escudo:
				return 8 if et > 0.7 else (7 if et > 0.5 else 6)
			return 6
	return int(passo) % 6


func _desenha() -> void:
	arte.draw_set_transform(Vector2(sin(t * 70.0) * 2.0 if estado == 1 else 0.0, 0.0), 0.0, Vector2(face, 1.0))   # cada lado tem arte própria
	arte.draw_texture_rect_region(FOLHA, Rect2(-75, -84, 150, 90),
		Rect2(_quadro() * 300, 0 if face > 0.0 else 180, 300, 180), flash_mod())
	arte.draw_set_transform(Vector2.ZERO)
	if estado == 3 and not escudo:
		draw_tonta()
	if not escudo:
		return
	# escudo de gelo
	var pts := PackedVector2Array()
	for i in 11:
		var q := ESC_C + Vector2.from_angle(TAU * (i + 0.25) / 11.0) * ESC_R
		pts.append(Vector2(q.x, minf(q.y, 1.0 + i * 0.01)))      # apoiado no chão
	var k := 0.16 + 0.05 * sin(t * 3.0) + brilho * 1.8
	arte.draw_colored_polygon(pts, Color(0.62, 0.9, 1.0, k))
	pts.append(pts[0])
	arte.draw_polyline(pts, Color(0.85, 0.97, 1.0, 0.75), 2.0 + brilho * 8.0, true)
	for i in [6, 7, 8]:
		arte.draw_line(pts[i], pts[i].lerp(ESC_C, 0.3), Color(1, 1, 1, 0.5), 1.5, true)


func draw_tonta() -> void:
	for i in 3:
		var a := t * 6.0 + TAU * i / 3.0
		arte.draw_circle(Vector2(40 + cos(a) * 15.0, -44 + sin(a) * 5.0), 2.6, Color(0.95, 1.0, 0.75, 0.95))
