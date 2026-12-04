class_name UmOlho
extends Enemy
## Olho Farol (Umbra): olho de pedra que flutua e varre um cone de luz (50°, 300 px) de um lado a outro em 3 s.
## Ao ver o Espectro, fixa o cone nele por 1,5 s (a luz vale 1,6: Exposição rápida). Só é drenado por trás ou
## pelo teto (fora do cone): 2 toques. O Eclipse fecha a pálpebra (roteiro, seção 6).

const ALCANCE := 300.0
const ABERTURA := 25.0        # meia abertura do cone, em graus
const VARRE := 40.0           # quanto o cone varre para cada lado, em graus
const FIXA := 1.5

var umbra: Umbra
@export var base_deg := 90.0
var home := Vector2.ZERO
var ang := 0.0
var fix_t := 0.0
var cd := 0.0
var _cone := PackedVector2Array()
var spr: AnimatedSprite2D
var _morre_t := -1.0
static var _sf: SpriteFrames
const PUPILA := Vector2(119, 10)          # da pupila ao centro do olho (UM31), em pixels do original
const CONE_ESC := 0.91                    # o cone foi pintado em meia escala de autoria: 0,455 do original


static func frames() -> SpriteFrames:
	if _sf == null:
		_sf = SpriteFrames.new()
		_sf.remove_animation("default")
		UmArt.add_anim(_sf, "flutuar", "UM31_olho", 6, 512, 512, 6, 8.0, true, 0)
		UmArt.add_anim(_sf, "alerta", "UM31_olho", 3, 512, 512, 6, 14.0, false, 1)
		UmArt.add_anim(_sf, "fixar", "UM31_olho", 2, 512, 512, 6, 8.0, true, 2)
		UmArt.add_anim(_sf, "fechar", "UM31_olho", 4, 512, 512, 6, 12.0, false, 3)
		UmArt.add_anim(_sf, "morte", "UM31_olho", 6, 512, 512, 6, 12.0, false, 4)
	return _sf


func _ready() -> void:
	hp = 2
	max_hp = 2
	heavy = true
	drops = 3
	main_color = UmArt.HALO
	home = position
	ang = deg_to_rad(base_deg)
	z_index = 3
	spr = UmArt.anim_sprite(frames(), Vector2(256, 256))
	add_child(spr)
	spr.play("flutuar")


func center() -> Vector2:
	return global_position


func fechado() -> bool:
	return umbra.in_eclipse(global_position) or dead


func _in_cone(pt: Vector2) -> bool:
	var d := pt - global_position
	if d.length() > ALCANCE or d.length() < 6.0:
		return false
	return absf(wrapf(d.angle() - ang, -PI, PI)) < deg_to_rad(ABERTURA)


func lit(pt: Vector2) -> float:
	if fechado() or not _in_cone(pt) or not umbra.clear_line(global_position, pt):
		return 0.0
	return 1.6 if fix_t > 0.0 else 1.0


func soon(_pt: Vector2) -> bool:
	return false


func _physics_process(dt: float) -> void:
	tick(dt)
	cd -= dt
	global_position = home + Vector2(sin(t * 0.8) * 6.0, sin(t * 1.6) * 5.0)
	var p := player()
	if fechado():
		fix_t = 0.0
	elif fix_t > 0.0:
		fix_t -= dt
		if p != null and p.spec != null:
			ang = lerp_angle(ang, (p.spec.center() - global_position).angle(), 1.0 - exp(-dt * 8.0))
		if fix_t <= 0.0:
			cd = 1.0
	else:
		var alvo := deg_to_rad(base_deg + VARRE * sin(t * TAU / 6.0))
		ang = lerp_angle(ang, alvo, 1.0 - exp(-dt * 3.0))
		if cd <= 0.0 and p != null and p.spec != null and p.dash_t <= 0.0:
			var c := p.spec.center()
			if _in_cone(c) and umbra.clear_line(global_position, c):
				fix_t = FIXA
				AudioMgr.sfx("olho_alerta", global_position, -2.0, 0.05)
	_update_cone()
	queue_redraw()


func _update_cone() -> void:
	_cone = PackedVector2Array([Vector2.ZERO])
	if fechado():
		return
	var ab := deg_to_rad(ABERTURA)
	for i in 11:
		var a := ang - ab + 2.0 * ab * i / 10.0
		_cone.append(umbra.ray_end(global_position, global_position + Vector2(cos(a), sin(a)) * ALCANCE) - global_position)


## Toque Drenante: só pega fora do cone (por trás ou pelo teto) ou com a pálpebra fechada.
func drenar(pl) -> void:
	if not fechado() and _in_cone(pl.spec.center()):
		flash = 0.08
		AudioMgr.sfx("negado", global_position, -6.0, 0.0)
		level.main.hud.notice("Ele te vê. Chegue por trás ou pelo teto.")
		return
	take_hit(1, pl.spec.center())
	pl.spec.drain_hit()


func die() -> void:
	if dead:
		return
	# a folha de morte toca antes de o nó sumir (o Enemy.die solta as células e o som)
	dead = true
	_morre_t = 0.5
	spr.play("morte")
	AudioMgr.sfx("inimigo_morre", global_position, -2.0, 0.1)
	for i in drops:
		level.drop_cell(global_position + Vector2(0, -12))
	level.main.add_shake(6.0)


func _process(dt: float) -> void:
	if _morre_t > 0.0:
		_morre_t -= dt
		if _morre_t <= 0.0:
			queue_free()
		queue_redraw()
		return
	var an := "flutuar"
	if fechado():
		an = "fechar"
	elif fix_t > 0.0:
		an = "fixar" if fix_t < FIXA - 0.2 else "alerta"
	if spr.animation != an:
		spr.play(an)
	# o olho gira para onde olha; virado para a esquerda, espelha para a pedra não ficar de cabeça para baixo
	var esq := cos(ang) < 0.0
	spr.rotation = ang
	spr.scale = Vector2(UmArt.NODE, -UmArt.NODE if esq else UmArt.NODE)
	spr.modulate = Color(1, 1, 1) if flash <= 0.0 else Color(2, 2, 2)
	queue_redraw()


func _draw() -> void:
	if _morre_t > 0.0:
		return
	if _cone.size() > 2:
		_draw_cone()


## Cone de luz da UM31 recortado pelos sólidos: o polígono dos raios recebe a textura do quadro atual.
func _draw_cone() -> void:
	var tex := UmArt.tex("UM31_cone")
	var q := int(t * 8.0) % 4 if fix_t <= 0.0 else 4 + int(t * 8.0) % 2
	var cell := Vector2((q % 3) * 700, floori(q / 3.0) * 700)        # células de 1.400 px, textura em 0,5
	var origem := cell + Vector2(0, 350)
	var uvs := PackedVector2Array()
	for v in _cone:
		var lv := v.rotated(-ang) / CONE_ESC
		uvs.append((origem + lv) / tex.get_size())
	var cols := PackedColorArray()
	cols.resize(_cone.size())
	cols.fill(Color(1, 1, 1, 0.7 if fix_t <= 0.0 else 0.85))
	draw_polygon(_cone, cols, uvs, tex)


func _draw_provisorio() -> void:
	# corpo de pedra (UM31 provisória): olho com pálpebra; a pupila vermelha é o foco
	var body := Art.ellipse(Vector2.ZERO, 26.0, 19.0, 20)
	draw_colored_polygon(body, fc(UmArt.ROCHA[1]))
	draw_colored_polygon(Art.ellipse(Vector2(0, 3), 22.0, 13.0, 18), fc(UmArt.ROCHA[0]))
	var dir := Vector2(cos(ang), sin(ang))
	if fechado():
		draw_line(Vector2(-18, 1), Vector2(18, 1), UmArt.ROCHA[2], 3.0, true)
	else:
		var open_k := 1.0 if fix_t > 0.0 else 0.75
		draw_colored_polygon(Art.ellipse(Vector2.ZERO, 16.0, 11.0 * open_k, 16), Color("e8e2d0"))
		draw_circle(dir * 6.0, 6.0, UmArt.PERIGO)
		draw_circle(dir * 7.0, 2.5, Color(1, 0.75, 0.75))
	draw_arc(Vector2.ZERO, 26.0, PI * 1.15, PI * 1.85, 12, UmArt.ROCHA[2], 3.0, true)
	draw_stun(Vector2(0, -26))
