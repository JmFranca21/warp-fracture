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
var base_deg := 90.0
var home := Vector2.ZERO
var ang := 0.0
var fix_t := 0.0
var cd := 0.0
var _cone := PackedVector2Array()


func _ready() -> void:
	hp = 2
	max_hp = 2
	heavy = true
	drops = 3
	main_color = UmArt.HALO
	home = position
	ang = deg_to_rad(base_deg)
	z_index = 3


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
	pl.on_hit_enemy(Vector2(pl.facing, 0))


func _process(_dt: float) -> void:
	queue_redraw()


func _draw() -> void:
	if _cone.size() > 2:
		var k := 0.22 if fix_t > 0.0 else 0.13
		draw_colored_polygon(_cone, Color(UmArt.LUZ, k))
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
