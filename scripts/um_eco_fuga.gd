class_name UmEcoFuga
extends Node2D
## Coração de Umbra (zona D): o ponto zero, a sombra que se solta e a perseguição invertida (roteiro, 5.4).
## Ao tocar o fragmento 4, a sombra do Espectro se levanta, vira o Eco, arranca o fragmento e foge pelo
## corredor. Ele fica 300–600 px à frente; se o jogador fica para trás, espera e provoca (a perseguição nunca
## falha por distância). Passando, ele fecha Membranas e acende Lâmpadas. Em três pontos ele para e abre uma
## fenda: o Toque Drenante nele nesse tempo arranca energia do fragmento. No terceiro, o fragmento é do Daymon.
## Usa as folhas do Eco do Hélix (A1–A5); a forma final (UM03, rachadura magenta) é da luta na Câmara.

const VEL_PERTO := 430.0
const VEL := 260.0

var umbra: Umbra
var level: Level
var frag_pos := Vector2.ZERO
var _quadro_c4 := false
var paradas: Array = []           # x onde ele para e abre uma fenda
var fim_x := 0.0
var y_voo := -270.0
var estado := "espera"            # espera, cena, foge, abre, solta, fim
var st := 0.0
var t := 0.0
var alcances := 0
var spr: AnimatedSprite2D
var glow: Sprite2D
var face := 1.0
var dead := false                 # para o Toque Drenante (grupo "enemies")
var _provoca := 0.0
var _rasgo_a := 0.0


func _ready() -> void:
	z_index = 4
	add_to_group("enemies")
	glow = Art.glow(Color(0.55, 0.45, 1.0, 0.35), 90)
	glow.position = Vector2(0, -36)
	add_child(glow)
	spr = AnimatedSprite2D.new()
	spr.sprite_frames = FxAnim.frames(SpriteMetaCells.ECO_FRAMES)
	spr.offset = SpriteMetaCells.ECO_OFFSET
	spr.scale = Vector2.ONE * 0.58
	add_child(spr)
	visible = false
	global_position = frag_pos


func center() -> Vector2:
	return global_position + Vector2(0, -44)


func _p() -> Player:
	var p: Player = umbra.main.player
	return p if is_instance_valid(p) and not p.dead else null


func _physics_process(dt: float) -> void:
	t += dt
	st += dt
	_provoca -= dt
	var p := _p()
	match estado:
		"espera":
			if p != null and p.spec != null and p.spec.center().distance_to(frag_pos) < 48.0:
				_cena(p)
		"cena":
			# a sombra se levanta do chão debaixo do Espectro, sobe até o fragmento e o arranca; no puxão, o quadro C4
			# (CC70, quadro 2) toma a tela e a cena espera ele acabar
			if st >= 1.6 and not _quadro_c4:
				_quadro_c4 = true
				Cena.tocar(umbra.main, [{"quadro": "CC70_painel_2", "t": 5.0, "de": [Vector2(963, 537), 1.04],
					"para": [Vector2(981, 549), 1.08], "fala": "ECO: \"Isso é meu também.\""}])
			if umbra.main.cena != null:
				st = minf(st, 1.7)
			if st < 1.2:
				global_position = global_position.lerp(frag_pos + Vector2(-40, 60), dt * 2.0)
			elif st < 1.6:
				global_position = global_position.lerp(frag_pos + Vector2(0, 44), dt * 6.0)
			elif estado == "cena" and st >= 2.6:
				estado = "foge"
				st = 0.0
				_play("advance")
				if p != null:
					p.controls_locked = false
				umbra.main.hud.say(["IRIS: \"Isso não era a sua sombra.\"", "IRIS: \"Daymon, atrás dele! O fragmento!\""])
		"foge":
			var alvo_x := fim_x
			for px in paradas:
				if px > global_position.x + 2.0:
					alvo_x = px
					break
			var dist := (global_position.x - p.global_position.x) if p != null else 0.0
			var v := VEL_PERTO if dist < 300.0 else (VEL if dist < 600.0 else 0.0)
			if dist > 900.0 and _provoca <= 0.0:
				_provoca = 5.0
				umbra.main.hud.notice("Eco: \"Vem, Daymon.\"" if randf() < 0.5 else "Eco: \"Você também correu, naquele dia.\"")
			global_position.x = move_toward(global_position.x, alvo_x, v * dt)
			global_position.y = lerpf(global_position.y, y_voo + sin(t * 2.2) * 14.0, dt * 3.0)
			face = 1.0
			umbra.eco_passou(global_position.x)
			if absf(global_position.x - alvo_x) < 1.0:
				if alvo_x >= fim_x and alcances >= 3:
					estado = "fim"
				else:
					estado = "abre"
					st = 0.0
					_play("float")
		"abre":
			# para e abre uma fenda; espera o Toque (provoca se o jogador demora)
			_rasgo_a = minf(1.0, _rasgo_a + dt * 2.0)
			# desce até a altura do Espectro no chão: o Toque alcança
			global_position.y = lerpf(global_position.y, -125.0 + sin(t * 3.0) * 6.0, dt * 4.0)
			if p != null:
				face = signf(p.global_position.x - global_position.x)
				if face == 0.0:
					face = 1.0
			if st > 4.0 and _provoca <= 0.0:
				_provoca = 6.0
				umbra.main.hud.notice("Eco: \"Vem, Daymon.\"")
		"solta":
			if st > 1.2:
				estado = "fim"
				_play("vanish")
				AudioMgr.sfx("eco_dobra", global_position, -2.0, 0.0)
				# C5 · "Nos vemos em casa" (CC70, quadro 3)
				Cena.tocar(umbra.main, [{"quadro": "CC70_painel_3", "t": 4.0, "de": [Vector2(937, 545), 1.04],
					"para": [Vector2(900, 557), 1.09], "fala": "ECO: \"Nos vemos em casa.\""}])
	if estado != "abre":
		_rasgo_a = maxf(0.0, _rasgo_a - dt * 3.0)
	spr.flip_h = face < 0.0
	queue_redraw()


func _cena(p: Player) -> void:
	estado = "cena"
	st = 0.0
	visible = true
	global_position = p.global_position
	p.controls_locked = true
	p.velocity = Vector2.ZERO
	_play("appear")
	AudioMgr.sfx("eco_dobra", global_position, 0.0, 0.0)
	umbra.main.add_shake(8.0)
	umbra.frag_roubado = true
	umbra.queue_redraw()


## Toque Drenante no Eco parado: arranca um pedaço da energia do fragmento.
func drenar(pl) -> void:
	if estado != "abre":
		return
	alcances += 1
	pl.spec.drain_hit()
	AudioMgr.sfx("eco_agarra", global_position, -2.0, 0.05)
	Fx.ring(level.fx, center(), Color(0.35, 0.92, 1.0, 0.9), 120, 0.4, 6)
	umbra.main.add_shake(6.0)
	if alcances >= 3:
		estado = "solta"
		st = 0.0
		_play("grab")
		umbra.eco_soltou(center())
	else:
		umbra.main.hud.notice("O fragmento enfraquece: %d / 3" % alcances)
		estado = "foge"
		st = 0.0
		_play("advance")


func take_hit(_d: int, _f: Vector2) -> void:
	pass


func _play(an: String) -> void:
	if spr.sprite_frames.has_animation(an):
		spr.play(an)


func _draw() -> void:
	# o fragmento na mão do Eco (até soltar)
	if estado in ["cena", "foge", "abre"] and (estado != "cena" or st > 1.5):
		var c := Vector2(14.0 * face, -40.0)
		draw_circle(c, 12.0, Color(UmArt.UNIVERSO, 0.35))
		var q := int(t * 8.0) % 8
		UmArt.draw_cell(self, "UM72_fragmento", q, 384, 384, 4, Rect2(c - Vector2(192, 192) * UmArt.K * 0.75, Vector2(384, 384) * UmArt.K * 0.75))
	if _rasgo_a > 0.0:
		var r := Vector2(60.0 * face, -40.0)
		var pts := PackedVector2Array()
		for i in 14:
			var a := TAU * i / 14.0
			pts.append(r + Vector2(cos(a) * 12.0 * _rasgo_a, sin(a) * 44.0 * _rasgo_a))
		draw_colored_polygon(pts, Color("07060f"))
		pts.append(pts[0])
		draw_polyline(pts, Color(UmArt.MEMBRANA, 0.9), 2.0, true)
	if estado == "abre":
		draw_arc(Vector2(0, -44), 60.0, 0, TAU, 32, Color(0.35, 0.92, 1.0, 0.3 + 0.2 * sin(t * 6.0)), 2.0, true)
