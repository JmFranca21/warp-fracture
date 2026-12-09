class_name UmPonteiro
extends Interactable
## Ponteiro do Relógio (Umbra, M9): com ele, segurar E nas salas do Instante volta o tempo (0,6×); soltar
## deixa o tempo andar para a frente (0,5×). Fica guardado em events["um_ponteiro"].


func _setup() -> void:
	prompt = "[E] Pegar o Ponteiro do Relógio"
	size = Vector2(70, 80)
	z_index = 3
	var sf := SpriteFrames.new()
	sf.remove_animation("default")
	UmArt.add_anim(sf, "pulso", "UM71_ponteiro", 6, 512, 512, 6, 9.0, true)
	var spr := UmArt.anim_sprite(sf, Vector2(256, 256))
	spr.position = Vector2(0, -34)
	add_child(spr)
	spr.play("pulso")
	if main.events.has("um_ponteiro"):
		queue_free.call_deferred()


func interact() -> void:
	main.events["um_ponteiro"] = true
	AudioMgr.sfx("modulo", Vector2.INF, 0.0, 0.0)
	main.hud.show_banner("PONTEIRO DO RELÓGIO", "No Instante, segure E para voltar o tempo  ·  solte e ele anda para a frente")
	main.hud.say(["IRIS: \"Com isso você mexe no tempo da sala. Os destroços voltam para dentro da máquina... e levam você junto.\""])
	main.save_now()
	Fx.ring(main.level.fx, global_position + Vector2(0, -30), Color(1.0, 0.8, 0.5), 120, 0.5, 5)
	main.interact_target = null
	main.hud.set_prompt("")
	queue_free()


func _draw() -> void:
	pass


func _draw_provisorio() -> void:
	var c := Vector2(0, -34 + 4.0 * sin(t * 2.5))
	draw_circle(c, 16.0, Color(1.0, 0.8, 0.5, 0.18))
	var ang := t * 1.5
	draw_line(c - Vector2(cos(ang), sin(ang)) * 6.0, c + Vector2(cos(ang), sin(ang)) * 16.0, Color(1.0, 0.88, 0.6), 4.0, true)
	draw_circle(c, 3.5, Color(1.0, 0.95, 0.85))
