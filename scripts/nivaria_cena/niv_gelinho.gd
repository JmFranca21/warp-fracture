class_name NivGelinho
extends NivBicho
## Gelinho (GL3): bichinho de neve que fica parado no chão. Ao ver o Yeti por perto, enche as bochechas
## (aviso) e sopra uma nuvem gelada curta que o congela por um instante. Uma bola de neve o desfaz.

const FOLHA := preload("res://assets/nivaria/gl/gelinho.png")    # parado, sopro, morte (tools/import_gl_nivaria.py)
const ALCANCE := 260.0
const SOPRO := 150.0          # alcance da nuvem
const AVISO := 0.5
const SOPRANDO := 0.4
const K := 0.38               # unidades do mundo por pixel da folha

var at := 0.0                 # > 0: atacando (conta para baixo)
var recarga := 0.8
var acertou := false


func _ready() -> void:
	hp = 1
	max_hp = 1
	drops = 1
	main_color = Color(0.85, 0.95, 1.0)
	setup_body(Vector2(34, 34))
	floor_snap_length = 8.0
	setup_hurt(Vector2(44, 38), Vector2(0, -20))
	montar()
	morte = "res://assets/nivaria/gl/gelinho_morte.png"
	morte_sc = K
	morte_off = Vector2(0, -(228.0 - 120.0) * K)
	t = randf() * 3.0


func _physics_process(dt: float) -> void:
	tick(dt)
	antes = global_position
	velocity.y = minf(velocity.y + 1600.0 * dt, 900.0)
	velocity.x = move_toward(velocity.x, 0.0, 900.0 * dt)
	recarga -= dt
	var p := ve_jogador(ALCANCE)
	if at > 0.0:
		var antes_at := at
		at -= dt
		if antes_at > SOPRANDO and at <= SOPRANDO:
			FxAnim.tira(level.fx, "res://assets/nivaria/gl/fx_sopro.png", 6, global_position + Vector2(face * 70.0, -22.0), 0.5, 16.0).scale.x *= face
			AudioMgr.sfx("vento", global_position, -8.0, 0.1)
		if at <= SOPRANDO and not acertou and p != null and stun <= 0.0:
			var d := p.global_position - global_position
			if signf(d.x) == face and absf(d.x) < SOPRO and absf(d.y) < 60.0:
				acertou = true
				p.freeze(0.8)
	elif p != null and stun <= 0.0:
		face = signf(p.global_position.x - global_position.x) if absf(p.global_position.x - global_position.x) > 4.0 else face
		if recarga <= 0.0 and absf(p.global_position.x - global_position.x) < SOPRO + 40.0 and is_on_floor():
			at = AVISO + SOPRANDO
			acertou = false
			recarga = 2.2
	move_and_slide()


func _desenha() -> void:
	var linha := 0
	var q := int(t * 8.0) % 6
	if at > 0.0:
		linha = 1
		q = clampi(int((AVISO + SOPRANDO - at) / AVISO * 3.0), 0, 2) if at > SOPRANDO else (3 if at > SOPRANDO * 0.5 else 4)
	arte.draw_texture_rect_region(FOLHA, Rect2(-150.0 * K, -228.0 * K, 300.0 * K, 240.0 * K),
		Rect2(q * 300, linha * 240, 300, 240), flash_mod())
