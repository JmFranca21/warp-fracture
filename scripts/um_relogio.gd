class_name UmRelogio
extends Interactable
## Relógio do Instante (Umbra, M8): terminal do Hélix com um mostrador de ponteiro único. E entra no modo de
## tempo: A / D voltam e avançam o tempo da sala (o Espectro fica parado); E, pulo ou ESC saem.
## Na primeira sala, pegar o Ponteiro (UmPonteiro) libera voltar o tempo segurando E nas salas seguintes.

const VEL := 0.45

var umbra: Umbra
var sala: UmInstante
var ativo := false
var entrou := 0.0
@export var sala_id := ""
var spr: AnimatedSprite2D
static var _sf: SpriteFrames


static func frames() -> SpriteFrames:
	if _sf == null:
		_sf = SpriteFrames.new()
		_sf.remove_animation("default")
		UmArt.add_anim(_sf, "relogio", "UM71_relogio", 7, 512, 512, 7, 1.0, false)
	return _sf


func _setup() -> void:
	prompt = "[E] Mexer no Relógio do Instante"
	size = Vector2(80, 110)
	z_index = 2
	spr = UmArt.anim_sprite(frames(), Vector2(256, 472))
	add_child(spr)
	spr.animation = "relogio"
	spr.stop()


func _process(dt: float) -> void:
	super._process(dt)
	# parado: quadro 1; em uso: os seis quadros acompanham o tempo da sala (o ponteiro gira com ele)
	var tt: float = sala.t if sala != null else 0.0
	spr.frame = 1 + (int(tt * 6.0) % 6) if (ativo or (sala != null and sala.t > 0.001 and sala.t < 0.999)) else 0


func interact() -> void:
	if ativo:
		return
	ativo = true
	entrou = 0.0
	main.player.controls_locked = true
	main.player.velocity = Vector2.ZERO
	main.hud.set_prompt("A / D  voltar e avançar o tempo      E ou pulo  sair")
	AudioMgr.sfx("espelho_grava", global_position, -6.0, 0.0)


func _sair() -> void:
	ativo = false
	main.player.controls_locked = false
	refresh_prompt()


func _physics_process(dt: float) -> void:
	if not ativo:
		return
	entrou += dt
	var a := Input.get_axis("left", "right")
	sala.t = clampf(sala.t + a * VEL * dt, 0.0, 1.0)
	if Input.is_action_just_pressed("jump") or Input.is_action_just_pressed("pause") or \
			(Input.is_action_just_pressed("interact") and entrou > 0.2):
		_sair()


func _draw() -> void:
	pass


func _draw_provisorio() -> void:
	draw_rect(Rect2(-22, -96, 44, 96), Color("1e2a3a"))
	draw_rect(Rect2(-18, -92, 36, 30), Color("101923"))
	var c := Vector2(0, -60)
	draw_circle(c, 22.0, Color("0c0f18"))
	draw_arc(c, 22.0, 0, TAU, 32, Color(1.0, 0.8, 0.5, 0.9 if ativo else 0.5), 2.5, true)
	var tt: float = sala.t if sala != null else 1.0
	draw_arc(c, 16.0, -PI / 2.0, -PI / 2.0 + TAU * tt, 24, Color(1.0, 0.8, 0.5, 0.6), 4.0, true)
	var ang := -PI / 2.0 + TAU * tt
	draw_line(c, c + Vector2(cos(ang), sin(ang)) * 18.0, Color(1.0, 0.9, 0.7), 2.5, true)
	draw_rect(Rect2(-26, -4, 52, 4), Color("2c2650"))
