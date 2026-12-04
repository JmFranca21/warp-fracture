class_name NivMorcego
extends NivBicho
## Morcego de gelo: paira perto do Yeti, junta gelo na boca (aviso) e atira uma estalactite que o congela por 1 segundo.
## Uma bola de neve ou o chute o derruba.

const ALCANCE := 470.0
const COLEIRA := 360.0       # distância máxima do lugar onde vive
const CARGA := 0.6
const FOLHA := preload("res://assets/nivaria/props/morcego.png")
const VOO := [0, 1, 2, 3, 4, 3, 2, 5]      # bater de asas de lado: desce e sobe

var casa := Vector2.ZERO
var recarga := 1.2
var carga := 0.0
var atento := false          # vendo o Yeti: voa de lado; à toa, paira de frente


func _ready() -> void:
	hp = 1
	max_hp = 1
	drops = 2
	main_color = Color(0.6, 0.88, 1.0)
	casa = global_position
	collision_layer = 0
	collision_mask = 1
	motion_mode = CharacterBody2D.MOTION_MODE_FLOATING
	var cs := CollisionShape2D.new()
	var c := CircleShape2D.new()
	c.radius = 13
	cs.shape = c
	add_child(cs)
	setup_hurt(Vector2(48, 34), Vector2.ZERO)
	montar()
	t = randf() * 5.0


func _physics_process(dt: float) -> void:
	tick(dt)
	antes = global_position
	var p := ve_jogador(ALCANCE)
	atento = p != null
	var quer := Vector2.ZERO
	if stun > 0.0:
		quer = Vector2(0, 60)
		carga = 0.0
	elif p != null:
		face = signf(p.global_position.x - global_position.x) if absf(p.global_position.x - global_position.x) > 6.0 else face
		if carga > 0.0:
			carga -= dt
			if carga <= 0.0:
				_atira(p)
		else:
			recarga -= dt
			var alvo := p.global_position + Vector2(-face * 230.0, -175.0 + sin(t * 2.1) * 22.0)
			alvo = casa + (alvo - casa).limit_length(COLEIRA)
			quer = ((alvo - global_position) * 1.6).limit_length(150.0)
			if recarga <= 0.0:
				carga = CARGA
				AudioMgr.sfx("drone_carrega", global_position, -8.0, 0.1)
	else:
		carga = 0.0
		quer = ((casa + Vector2(cos(t * 0.8) * 80.0, sin(t * 1.6) * 24.0) - global_position) * 1.5).limit_length(110.0)
		if absf(quer.x) > 15.0:
			face = signf(quer.x)
	velocity = velocity.lerp(quer, minf(1.0, 4.0 * dt))
	move_and_slide()


func _atira(p: Player) -> void:
	recarga = 2.4
	var b := NivLasca.new()
	var boca := global_position + Vector2(face * 24.0, 1.0)
	b.position = boca
	b.vel = (p.global_position + Vector2(0, -42) - boca).normalized() * 340.0
	level.add_fx(b)
	velocity = -b.vel * 0.35          # recuo do tiro
	AudioMgr.sfx("drone_tiro", global_position, -7.0, 0.12)


func _desenha() -> void:
	# folha (tools/import_morcego.py): linha 0 de frente, 1 para a direita, 2 para a esquerda
	arte.draw_set_transform(Vector2.ZERO, 0.0, Vector2(face, 1.0))      # cada lado tem arte própria: desfaz o espelho da base
	var linha := 0
	var q := int(t * 12.0) % 6
	if atento:
		linha = 1 if face > 0.0 else 2
		q = VOO[int(t * (24.0 if carga > 0.0 else 17.0)) % VOO.size()]
	arte.draw_texture_rect_region(FOLHA, Rect2(-95, -65, 190, 130), Rect2(q * 380, linha * 260, 380, 260), flash_mod())
	if carga > 0.0:
		# a estalactite se forma na boca, vista de ponta
		var k := 1.0 - carga / CARGA
		var boca := Vector2(face * 24.0, 1.0)
		var lado := Vector2(48, 100) * (0.12 + 0.38 * k)
		arte.draw_circle(boca, 5.0 + 12.0 * k, Color(0.55, 0.9, 1.0, 0.3))
		arte.draw_texture_rect_region(NivLasca.FOLHA, Rect2(boca - lado / 2.0, lado), Rect2(4 * 48, 0, 48, 100))
