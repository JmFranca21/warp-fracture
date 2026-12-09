class_name UmEspelho
extends Interactable
## Espelho de Fase (Umbra, M7): placa no chão. E grava 5 s do movimento do Espectro; depois, uma Sombra
## Gravada (lilás, não fere) repete o percurso em loop. Ela aperta Placas (UmPlaca) e segura Portas.
## Gravar de novo apaga a gravação anterior. Arte: folha UM71_espelho (1 parado, 2–7 contagem, 8–13 reproduzir).

const DURACAO := 5.0

var umbra: Umbra
var gravando := 0.0
var quadros: Array = []        # [posição, down, facing], um por quadro de física
var eco: UmEco = null
var spr: AnimatedSprite2D
static var _sf: SpriteFrames


static func frames() -> SpriteFrames:
	if _sf == null:
		_sf = SpriteFrames.new()
		_sf.remove_animation("default")
		UmArt.add_anim(_sf, "parado", "UM71_espelho", 1, 512, 512, 13, 1.0, false)
		UmArt.add_anim(_sf, "gravar", "UM71_espelho", 6, 512, 512, 13, 1.0, false, -1, 1)
		UmArt.add_anim(_sf, "tocar", "UM71_espelho", 6, 512, 512, 13, 9.0, true, -1, 7)
	return _sf


func _setup() -> void:
	prompt = "[E] Gravar 5 s no Espelho de Fase"
	size = Vector2(110, 90)
	z_index = 1
	spr = UmArt.anim_sprite(frames(), Vector2(256, 472))
	add_child(spr)
	spr.play("parado")


func _process(dt: float) -> void:
	super._process(dt)
	if gravando > 0.0:
		# uma marca se apaga por segundo: a célula é escolhida pelos segundos que faltam
		spr.animation = "gravar"
		spr.stop()
		spr.frame = clampi(5 - ceili(gravando), 0, 5)
	elif is_instance_valid(eco):
		if spr.animation != "tocar":
			spr.play("tocar")
	elif spr.animation != "parado":
		spr.play("parado")


func interact() -> void:
	if gravando > 0.0:
		return
	gravando = DURACAO
	quadros.clear()
	if is_instance_valid(eco):
		eco.queue_free()
		eco = null
	prompt = ""
	refresh_prompt()
	AudioMgr.sfx("espelho_grava", global_position, -2.0, 0.0)
	main.hud.notice("Gravando: 5 s")


func _physics_process(dt: float) -> void:
	if gravando <= 0.0:
		return
	var p: Player = main.player
	if is_instance_valid(p) and p.spec != null:
		quadros.append([p.global_position, p.spec.down, p.facing])
	gravando -= dt
	if gravando <= 0.0:
		eco = UmEco.new()
		eco.quadros = quadros.duplicate()
		eco.umbra = umbra
		main.level.entities.add_child(eco)
		prompt = "[E] Gravar de novo"
		refresh_prompt()
		AudioMgr.sfx("espelho_toca", global_position, -2.0, 0.0)


func _draw() -> void:
	pass


func _draw_provisorio() -> void:
	var rec := gravando > 0.0
	var tocando := is_instance_valid(eco)
	draw_rect(Rect2(-52, -6, 104, 6), Color("2c2650"))
	draw_rect(Rect2(-46, -10, 92, 4), Color(UmArt.MEMBRANA, 0.9 if rec or tocando else 0.4))
	draw_arc(Vector2(0, -8), 44.0, PI * 1.05, PI * 1.95, 24, Color(UmArt.BORDA, 0.5), 2.0, true)
	if rec:
		# contagem: 5 marcas que se apagam
		for i in 5:
			var on := gravando > i
			draw_circle(Vector2(-24 + i * 12, -24), 3.5, Color(UmArt.PERIGO if on else Color("3a3550"), 0.95))
	elif tocando:
		draw_circle(Vector2(0, -24), 4.0 + sin(t * 6.0), Color(UmArt.MEMBRANA.lightened(0.3), 0.9))


## Sombra Gravada: repete os quadros em loop. Não fere; conta como corpo para as Placas.
class UmEco extends Node2D:
	var quadros: Array = []
	var umbra: Umbra
	var i := 0
	var t := 0.0
	var down := Vector2.DOWN
	var facing := 1

	func _ready() -> void:
		z_index = 1
		add_to_group("um_corpo")

	func _physics_process(_dt: float) -> void:
		if quadros.is_empty():
			return
		var q: Array = quadros[i]
		global_position = q[0]
		down = q[1]
		facing = q[2]
		i = (i + 1) % quadros.size()

	func _process(dt: float) -> void:
		t += dt
		queue_redraw()

	func _draw() -> void:
		var z := down if absf(down.x) > 0.5 else Vector2.DOWN
		var gsv := 1.0 if absf(down.x) > 0.5 else down.y
		var rot := z.angle() - PI / 2.0
		draw_set_transform(Vector2.ZERO, rot, Vector2(facing, gsv))
		UmArt.draw_manto(self, Vector2.ZERO, t, {"cols": [UmArt.MEMBRANA.darkened(0.55), UmArt.MEMBRANA.darkened(0.3), UmArt.MEMBRANA.lightened(0.1)],
			"olhos": Color(1, 1, 1), "costura": false, "alpha": 0.55})
		draw_set_transform(Vector2.ZERO, 0.0, Vector2.ONE)
