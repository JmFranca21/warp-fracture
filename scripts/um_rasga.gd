class_name UmRasga
extends Enemy
## Rasga-Vão (Umbra): enguia de vazio que mora num Rasgo (M10). Quando o Espectro passa na linha do bote, o rasgo
## brilha 0,6 s e ela dá um bote reto de 260 px; depois fica presa 1,8 s no fim. Drenada enquanto presa: 3 toques.
## O Atravessar passa pelo bote sem dano (roteiro, seção 6). Arte provisória até a UM32.

const BOTE := 260.0
const AVISO := 0.6
const PRESA := 1.8

var umbra: Umbra
@export var dir := Vector2.UP          # para onde o bote sai do rasgo
var estado := "dentro"         # dentro, aviso, bote, presa, recolhe
var et := 0.0
var ext := 0.0                 # 0–1: quanto do corpo está fora
var cd := 0.0
var rocha: AnimatedSprite2D
var corpo: AnimatedSprite2D
var arte: Node2D
var _morre_t := -1.0
static var _sf_rocha: SpriteFrames
static var _sf_corpo: SpriteFrames


static func frames_rocha() -> SpriteFrames:
	if _sf_rocha == null:
		_sf_rocha = SpriteFrames.new()
		_sf_rocha.remove_animation("default")
		UmArt.add_anim(_sf_rocha, "parado", "UM32_rasgo", 4, 256, 384, 4, 6.0, true, 0)
		UmArt.add_anim(_sf_rocha, "aviso", "UM32_rasgo", 4, 256, 384, 4, 4.0 / AVISO, false, 1)
	return _sf_rocha


static func frames_corpo() -> SpriteFrames:
	if _sf_corpo == null:
		_sf_corpo = SpriteFrames.new()
		_sf_corpo.remove_animation("default")
		UmArt.add_anim(_sf_corpo, "dentro", "UM32_rasgavao", 4, 1280, 384, 6, 6.0, true, 0)
		UmArt.add_anim(_sf_corpo, "aviso", "UM32_rasgavao", 4, 1280, 384, 6, 4.0 / AVISO, false, 1)
		UmArt.add_anim(_sf_corpo, "bote", "UM32_rasgavao", 4, 1280, 384, 6, 4.0 / 0.3, false, 2)
		UmArt.add_anim(_sf_corpo, "presa", "UM32_rasgavao", 4, 1280, 384, 6, 6.0, true, 3)
		UmArt.add_anim(_sf_corpo, "recolhe", "UM32_rasgavao", 4, 1280, 384, 6, 10.0, false, 4)
		UmArt.add_anim(_sf_corpo, "morte", "UM32_rasgavao", 6, 1280, 384, 6, 12.0, false, 5)
	return _sf_corpo


func _ready() -> void:
	hp = 3
	max_hp = 3
	heavy = true
	drops = 3
	main_color = UmArt.MEMBRANA
	setup_hurt(Vector2(34, 34), Vector2.ZERO)
	hurt_area.monitorable = false
	z_index = 3
	# a arte é desenhada saindo para a direita: gira para dir (e espelha quando sai para a esquerda)
	arte = Node2D.new()
	arte.rotation = dir.angle()
	if dir.x < -0.5:
		arte.rotation = 0.0
		arte.scale = Vector2(-1, 1)
	add_child(arte)
	corpo = UmArt.anim_sprite(frames_corpo(), Vector2(64, 192))
	corpo.position = Vector2(29, 0) * UmArt.K
	arte.add_child(corpo)
	rocha = UmArt.anim_sprite(frames_rocha(), Vector2(128, 192))
	arte.add_child(rocha)
	rocha.play("parado")
	corpo.play("dentro")


func head() -> Vector2:
	return global_position + dir * BOTE * ext


## Ponto do corpo mais perto do Espectro (o Toque pega em qualquer parte do corpo esticado).
func center() -> Vector2:
	var p := player()
	if p == null or p.spec == null or ext <= 0.0:
		return head()
	var along := clampf((p.spec.center() - global_position).dot(dir), 0.0, BOTE * ext)
	return global_position + dir * along


func _na_linha(p: Player) -> bool:
	var c := p.spec.center() if p.spec != null else p.global_position
	var d := c - global_position
	var along := d.dot(dir)
	return along > 0.0 and along < BOTE + 20.0 and absf(d.dot(Vector2(-dir.y, dir.x))) < 46.0


func _physics_process(dt: float) -> void:
	tick(dt)
	cd -= dt
	et += dt
	var p := player()
	match estado:
		"dentro":
			ext = 0.0
			if cd <= 0.0 and p != null and _na_linha(p):
				estado = "aviso"
				et = 0.0
				AudioMgr.sfx("rasgo_aviso", global_position, -4.0, 0.05)
		"aviso":
			if et >= AVISO:
				estado = "bote"
				et = 0.0
				AudioMgr.sfx("rasgo_bote", global_position, -2.0, 0.05)
		"bote":
			ext = minf(1.0, et / 0.15)
			if ext >= 1.0:
				estado = "presa"
				et = 0.0
		"presa":
			ext = 1.0
			if et >= PRESA:
				estado = "recolhe"
				et = 0.0
		"recolhe":
			ext = maxf(0.0, 1.0 - et / 0.4)
			if ext <= 0.0:
				estado = "dentro"
				cd = 1.2
	hurt_area.monitorable = estado == "bote" or (estado == "presa" and et < 0.15)
	hurt_area.position = dir * BOTE * ext
	queue_redraw()


func drenar(pl) -> void:
	if estado != "presa":
		flash = 0.08
		AudioMgr.sfx("negado", global_position, -6.0, 0.0)
		return
	take_hit(1, pl.spec.center())
	pl.spec.drain_hit()


func take_hit(dmg: int, from: Vector2) -> void:
	if estado == "presa":
		super.take_hit(dmg, from)


func die() -> void:
	if dead:
		return
	dead = true
	_morre_t = 0.5
	corpo.play("morte")
	hurt_area.monitorable = false
	AudioMgr.sfx("inimigo_morre", global_position, -2.0, 0.1)
	for i in drops:
		level.drop_cell(head() + Vector2(0, -12))
	level.main.add_shake(6.0)


func _process(dt: float) -> void:
	if _morre_t > 0.0:
		_morre_t -= dt
		if _morre_t <= 0.0:
			queue_free()
		return
	var an := estado if estado != "recolhe" else "recolhe"
	if corpo.animation != an:
		corpo.play(an)
	var ra := "aviso" if estado == "aviso" else "parado"
	if rocha.animation != ra:
		rocha.play(ra)
	corpo.modulate = Color(1, 1, 1) if flash <= 0.0 else Color(2, 2, 2)
	queue_redraw()


func _draw() -> void:
	if _morre_t <= 0.0 and stun > 0.0:
		draw_stun(head() - global_position + Vector2(0, -20))


func _draw_provisorio() -> void:
	var perp := Vector2(-dir.y, dir.x)
	# o rasgo: fenda com bordas violeta, brilha vermelho no aviso
	var aviso := estado == "aviso"
	var rasgo := PackedVector2Array()
	for i in 12:
		var a := TAU * i / 12.0
		rasgo.append(perp * cos(a) * 34.0 + dir * sin(a) * 9.0)
	draw_colored_polygon(rasgo, Color("07060f"))
	var borda := UmArt.PERIGO if aviso and fmod(t, 0.16) < 0.1 else UmArt.MEMBRANA
	var fecha := rasgo.duplicate()
	fecha.append(rasgo[0])
	draw_polyline(fecha, Color(borda, 0.9), 2.5, true)
	if ext > 0.01:
		var hd := dir * BOTE * ext
		var n := 10
		for i in n:
			var s := float(i) / (n - 1)
			var w := lerpf(9.0, 15.0, sin(s * PI))
			var q := hd * s + perp * sin(s * 9.0 + t * 12.0) * 4.0 * (1.0 - s)
			draw_circle(q, w, fc(UmArt.SOMBRA[2]))
		draw_circle(hd, 16.0, fc(UmArt.SOMBRA[1]))
		draw_circle(hd + dir * 6.0 + perp * 5.0, 3.5, UmArt.PERIGO)
		draw_line(hd + dir * 12.0 - perp * 9.0, hd + dir * 12.0 + perp * 9.0, Color(UmArt.MEMBRANA, 0.9), 3.0)
	elif not aviso:
		draw_circle(perp * 6.0, 2.5, Color(UmArt.PERIGO, 0.6 + 0.3 * sin(t * 3.0)))
	draw_stun(head() - global_position + Vector2(0, -20))
