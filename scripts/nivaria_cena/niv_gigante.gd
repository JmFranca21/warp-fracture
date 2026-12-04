@tool
class_name NivGigante
extends Node2D
## Partes desenhadas do gigante de gelo da colina (só desenho; a rocha sólida são os polígonos "Gigante...").
##  rosto   – olho, nariz, barba e cabelo, por cima do polígono da cabeça; a posição é a soleira da boca
##  mao     – mão congelada saindo da neve, atrás do caminho; a posição é o pulso, no chão
##  costelas e coracao – dentro do peito, ao fundo; a posição é o centro da sala
##  braco   – desce pelo poço do elevador, ao fundo; a posição é o alto do poço
##  olhos   – olhos vermelhos atrás do gelo: acendem quando o elevador passa e somem
##  dedos   – dedos e polegar fechados sobre a arena, ao fundo; a posição é o meio da palma
##  juntas  – unhas, dobras e vãos por cima dos polígonos dos dedos da arena; mesma posição de "dedos"

@export_enum("rosto", "mao", "costelas", "coracao", "braco", "olhos", "dedos", "juntas") var parte := "rosto":
	set(v):
		parte = v
		queue_redraw()

const PELE := Color("4A86BE")
const LUZ := Color("82BDE8")
const SOMBRA := Color("2B5C92")
const FUNDO := Color("1B3557")

var glow: Sprite2D
var t := 0.0


func _ready() -> void:
	z_index = {"rosto": 1, "mao": -3, "costelas": -13, "coracao": -12, "braco": -13, "olhos": -12, "dedos": -13, "juntas": 1}[parte]
	if parte == "coracao" and not Engine.is_editor_hint():
		glow = Art.glow(Color(0.35, 0.8, 1.0, 0.5), 420)
		add_child(glow)


func _process(dt: float) -> void:
	if parte == "olhos" and not Engine.is_editor_hint():
		var cam := get_viewport().get_camera_2d()
		if cam != null:
			var d := cam.get_screen_center_position() - global_position
			modulate.a = smoothstep(230.0, 90.0, absf(d.y)) if absf(d.x) < 500.0 else 0.0
		return
	if glow == null:
		return
	# um batimento lento, quase parado
	t += dt
	var b := pow(maxf(0.0, sin(t * 1.3)), 6.0)
	glow.modulate.a = 0.35 + 0.4 * b


func _p(c: Color, xy: Array) -> void:
	var pts := PackedVector2Array()
	for i in range(0, xy.size(), 2):
		pts.append(Vector2(xy[i], xy[i + 1]))
	draw_colored_polygon(pts, c)


func _draw() -> void:
	match parte:
		"rosto":
			_rosto()
		"mao":
			_mao()
		"costelas":
			_costelas()
		"coracao":
			_coracao()
		"braco":
			_tubo([Vector2(-330, 120), Vector2(0, 130), Vector2(120, 330), Vector2(95, 620), Vector2(110, 900), Vector2(210, 1130), Vector2(620, 1250)], 125.0, 92.0, 0.3)
		"olhos":
			_olhos()
		"dedos":
			_dedos()
		"juntas":
			_juntas()


func _rosto() -> void:
	var rng := RandomNumberGenerator.new()
	rng.seed = 12
	# queixo, no chão da boca, embaixo da neve do piso
	_p(SOMBRA, [-18, 24, 120, 24, 310, 66, 352, 76, 320, 118, 160, 120, 40, 84, -20, 36])
	_p(PELE, [-18, 24, 120, 24, 190, 40, 110, 62, 20, 56, -20, 34])
	# cabelo de gelo, caindo para trás
	for i in 15:
		var p := Vector2(150 + i * 32, -640 + absf(i - 5) * 6.0)
		var l := rng.randf_range(110, 210)
		var d := Vector2(0.75, 0.66) * l
		draw_colored_polygon(PackedVector2Array([p + Vector2(-24, 16), p + Vector2(22, -14), p + d]), SOMBRA.lerp(LUZ, rng.randf()))
	for i in 9:
		var p := Vector2(560 + i * 9, -575 + i * 17)
		draw_colored_polygon(PackedVector2Array([p + Vector2(-30, 4), p + Vector2(20, -16), p + Vector2(70, rng.randf_range(90, 170))]), SOMBRA.lerp(LUZ, rng.randf_range(0.0, 0.8)))
	# nariz
	_p(LUZ, [-60, -305, 5, -395, 25, -420, 48, -400, 50, -320, 15, -290])
	_p(PELE, [50, -320, 15, -290, -60, -305, -52, -280, -15, -262, 32, -248, 62, -275])
	_p(FUNDO, [-18, -272, 4, -282, 22, -268, 8, -258])
	# olho fechado no fundo da órbita
	_p(SOMBRA, [40, -442, 105, -462, 178, -440, 160, -396, 100, -380, 48, -398])
	_p(PELE, [58, -428, 108, -444, 158, -426, 146, -404, 100, -394, 62, -406])
	draw_polyline(PackedVector2Array([Vector2(54, -408), Vector2(100, -396), Vector2(152, -408)]), FUNDO, 5.0, true)
	draw_polyline(PackedVector2Array([Vector2(62, -406), Vector2(100, -397), Vector2(144, -406)]), Color("8FF0FF"), 1.5, true)
	# sobrancelha, maçã do rosto e sulco da boca
	_p(LUZ, [-14, -470, 60, -506, 180, -486, 222, -446, 120, -466, 40, -444, -8, -442])
	_p(PELE.lightened(0.14), [80, -352, 150, -376, 236, -366, 180, -322, 110, -318])
	_p(PELE.lightened(0.05), [110, -318, 180, -322, 236, -366, 260, -300, 170, -270])
	_p(PELE.darkened(0.12), [110, -318, 170, -270, 150, -220, 92, -250])
	draw_polyline(PackedVector2Array([Vector2(56, -272), Vector2(98, -232), Vector2(106, -190)]), SOMBRA, 6.0, true)
	# pescoço: sombra embaixo da mandíbula e os músculos que descem da orelha até o ombro
	_p(PELE.darkened(0.3), [400, -330, 452, -318, 500, -230, 640, -118, 800, -66, 640, -74, 500, -116, 430, -150])
	_p(PELE.darkened(0.1), [452, -318, 500, -352, 700, -226, 850, -186, 800, -80, 640, -118, 500, -230])
	_p(PELE.lightened(0.1), [470, -400, 530, -440, 720, -330, 890, -300, 852, -190, 700, -226, 500, -352])
	_p(PELE.darkened(0.14), [530, -440, 590, -466, 760, -420, 900, -440, 890, -300, 720, -330])
	_p(PELE.lightened(0.05), [400, -330, 430, -150, 330, -150, 290, -250, 340, -330])
	# orelha
	_p(PELE.lightened(0.18), [372, -452, 420, -470, 448, -420, 430, -350, 392, -330, 378, -380])
	_p(SOMBRA, [392, -440, 418, -446, 430, -412, 412, -366, 396, -372])
	# barba de gelo em duas camadas de mechas, caindo para a frente até a beirada da boca
	for row in 2:
		for i in 13:
			var x := 470.0 - i * 30.0 + row * 14.0
			var top := -215.0 - sin(i / 12.0 * PI) * 50.0 + row * 34.0
			var l := rng.randf_range(62, 104) - row * 18.0
			var tip := Vector2(x - 34, minf(top + l, -138))
			var c := SOMBRA.lerp(LUZ, 0.25 + row * 0.35 + rng.randf_range(-0.15, 0.15))
			draw_colored_polygon(PackedVector2Array([Vector2(x - 27, top + 6), Vector2(x + 4, top - 12), tip]), c.lightened(0.12))
			draw_colored_polygon(PackedVector2Array([Vector2(x + 4, top - 12), Vector2(x + 27, top + 8), tip]), c.darkened(0.12))
	# bigode: três mechas largas sobre o lábio
	for i in 4:
		var x := 8.0 + i * 25.0
		var tip := Vector2(x + 14, -172 + i * 8)
		draw_colored_polygon(PackedVector2Array([Vector2(x - 18, -216), Vector2(x + 4, -240), tip]), LUZ.lightened(0.15))
		draw_colored_polygon(PackedVector2Array([Vector2(x + 4, -240), Vector2(x + 26, -220), tip]), PELE.lightened(0.1))


func _mao() -> void:
	# dorso da mão saindo da neve, quatro dedos curvados ladeira abaixo e o polegar
	_p(SOMBRA, [-190, 200, -170, 30, -90, -40, 60, -90, 190, -90, 250, -20, 260, 200])
	_p(PELE, [-170, 30, -90, -40, 60, -90, 190, -90, 60, 10, -60, 60])
	_dedo(Vector2(225, 20), Vector2(330, -120), Vector2(236, -190), 34.0)
	for i in [3, 2, 1, 0]:
		var b := Vector2(-140 + i * 92, 70 - i * 36)
		var l: float = [0.82, 1.0, 1.08, 0.94][i]
		_dedo(b, b + Vector2(-10, -330) * l, b + Vector2(-190, -250) * l, 43.0 * l)


## Dedo curvo, da base a à ponta b passando perto de c, com um lado claro, um escuro, os nós e a unha.
func _dedo(a: Vector2, c: Vector2, b: Vector2, w: float, pele := PELE) -> void:
	var n := 9
	var l := PackedVector2Array()
	var m := PackedVector2Array()
	var r := PackedVector2Array()
	for k in n + 1:
		var u := float(k) / n
		var p := a.lerp(c, u).lerp(c.lerp(b, u), u)
		var d := (c - a).lerp(b - c, u).normalized()
		var side := Vector2(-d.y, d.x)
		var ww := w * (1.0 - 0.42 * u) * (1.12 if k == 4 or k == 7 else 1.0)
		l.append(p - side * ww)
		m.append(p - side * ww * 0.15)
		r.append(p + side * ww)
	for k in n:
		draw_colored_polygon(PackedVector2Array([l[k], m[k], m[k + 1], l[k + 1]]), pele.lightened(0.16 if k % 2 == 0 else 0.1))
		draw_colored_polygon(PackedVector2Array([m[k], r[k], r[k + 1], m[k + 1]]), pele.darkened(0.24 if k % 2 == 0 else 0.3))
	var d := (b - c).normalized()
	var tip := b + d * w * 0.75
	draw_colored_polygon(PackedVector2Array([l[n], m[n], tip]), pele.lightened(0.2))
	draw_colored_polygon(PackedVector2Array([m[n], r[n], tip]), pele.darkened(0.3))
	# unha
	draw_colored_polygon(PackedVector2Array([l[n].lerp(m[n], 0.1), l[n - 1].lerp(l[n], 0.55).lerp(m[n], 0.5), m[n].lerp(tip, 0.3), tip]), pele.lerp(Color("DDF5FF"), 0.7))


func _costelas() -> void:
	for i in 5:
		var x := -120.0 + i * 118.0
		var a := Vector2(x + 60, -470)
		var c := Vector2(x - 130, -120)
		var b := Vector2(x + 40, 330)
		var l := PackedVector2Array()
		var r := PackedVector2Array()
		for k in 15:
			var u := k / 14.0
			var p := a.lerp(c, u).lerp(c.lerp(b, u), u)
			var w := 26.0 - 16.0 * u
			l.append(p - Vector2(w, 0))
			r.append(p + Vector2(w, 0))
		for k in 14:
			draw_colored_polygon(PackedVector2Array([l[k], r[k], r[k + 1], l[k + 1]]), Color("47729B").lightened(0.07 * (k % 2)))
		draw_polyline(l, Color("9CCBEA", 0.7), 3.0, true)


func _coracao() -> void:
	# veias congeladas
	for v: Array in [[-60, -120, -190, -300, -230, -480], [40, -130, 90, -300, 60, -500], [90, 60, 230, 170, 260, 320], [-90, 70, -260, 190, -310, 320]]:
		draw_polyline(PackedVector2Array([Vector2(v[0], v[1]), Vector2(v[2], v[3]), Vector2(v[4], v[5])]), Color("2F7FC0"), 20.0, true)
		draw_polyline(PackedVector2Array([Vector2(v[0] - 4, v[1]), Vector2(v[2] - 4, v[3]), Vector2(v[4] - 4, v[5])]), Color("8ADCFF", 0.7), 4.0, true)
	var ring := [Vector2(-20, -118), Vector2(50, -150), Vector2(118, -100), Vector2(128, -10), Vector2(70, 90), Vector2(0, 160), Vector2(-78, 96), Vector2(-128, 0), Vector2(-110, -100), Vector2(-60, -140)]
	var c := Vector2(-8, -20)
	for i in ring.size():
		var a: Vector2 = ring[i]
		var b: Vector2 = ring[(i + 1) % ring.size()]
		var m := c.lerp((a + b) / 2.0, 0.45)
		draw_colored_polygon(PackedVector2Array([a, b, m]), Color("2E8FD8").lerp(Color("8FE6FF"), fmod(i * 0.37, 1.0)))
		draw_colored_polygon(PackedVector2Array([a, m, c]), Color("58C4F5").lerp(Color("E4FBFF"), fmod(i * 0.53, 1.0)))
		draw_colored_polygon(PackedVector2Array([m, b, c]), Color("3FA8E8").lerp(Color("C9F5FF"), fmod(i * 0.29, 1.0)))


## Membro comprido e curvo (braço) passando pelos pontos, com facetas claras de um lado e escuras do outro.
func _tubo(via: Array, w0: float, w1: float, escuro: float) -> void:
	var c := Curve2D.new()
	for i in via.size():
		var h: Vector2 = (via[mini(i + 1, via.size() - 1)] - via[maxi(i - 1, 0)]) / 6.0
		c.add_point(via[i], -h, h)
	var n := int(c.get_baked_length() / 70.0)
	var l := PackedVector2Array()
	var m := PackedVector2Array()
	var r := PackedVector2Array()
	var rng := RandomNumberGenerator.new()
	rng.seed = 5
	for k in n + 1:
		var u := float(k) / n
		var at := c.sample_baked(u * c.get_baked_length())
		var d := (c.sample_baked(minf(u + 0.02, 1.0) * c.get_baked_length()) - c.sample_baked(maxf(u - 0.02, 0.0) * c.get_baked_length())).normalized()
		var side := Vector2(-d.y, d.x) * lerpf(w0, w1, u) * (1.0 + 0.1 * sin(u * 11.0))
		l.append(at + side)
		m.append(at + side * rng.randf_range(-0.1, 0.35))
		r.append(at - side)
	for k in n:
		for q: Array in [[l, m, 0.0], [m, r, 0.22]]:
			var a: PackedVector2Array = q[0]
			var b: PackedVector2Array = q[1]
			var cor := PELE.darkened(escuro + q[2])
			draw_colored_polygon(PackedVector2Array([a[k], b[k], a[k + 1]]), cor.lightened(rng.randf_range(0, 0.1)))
			draw_colored_polygon(PackedVector2Array([b[k], b[k + 1], a[k + 1]]), cor.darkened(rng.randf_range(0, 0.15)))


func _olhos() -> void:
	for x: float in [-34.0, 34.0]:
		var k := signf(x)
		if not Engine.is_editor_hint() and get_child_count() < 2:
			var g := Art.glow(Color(1.0, 0.15, 0.2, 0.55), 70)
			g.position = Vector2(x, 0)
			add_child(g)
		_p(Color("E0303A"), [x - k * 24, 6, x - k * 10, -8, x + k * 24, -16, x + k * 16, 8, x - k * 6, 13])
		_p(Color("FF8A7A"), [x - k * 10, 3, x, -6, x + k * 13, -8, x + k * 7, 4])


func _dedos() -> void:
	# do mais distante (escuro) ao mais próximo; as pontas param no alto, longe de onde se luta
	for i in 3:
		var t2 := PELE.darkened(0.55 - i * 0.1)
		_dedo(Vector2(700, 60), Vector2(760 - i * 10, -690 + i * 20), Vector2(-250 + i * 210, -400 + i * 12), 74.0, t2)
	_dedo(Vector2(-750, -230), Vector2(-745, -580), Vector2(-420, -400), 70.0, PELE.darkened(0.4))


func _juntas() -> void:
	var vao := PELE.darkened(0.72)
	# vão entre o polegar e os dedos, e entre um dedo e outro
	_p(vao, [-572, -655, -520, -655, -536, -512, -560, -511])
	draw_polyline(PackedVector2Array([Vector2(-536, -585), Vector2(-206, -596), Vector2(194, -594), Vector2(520, -566), Vector2(682, -480), Vector2(734, -300), Vector2(732, -4)]), vao, 9.0, true)
	draw_polyline(PackedVector2Array([Vector2(-536, -580), Vector2(-206, -590), Vector2(194, -588), Vector2(516, -560), Vector2(676, -476), Vector2(727, -298), Vector2(725, -4)]), LUZ, 3.0, true)
	# dobras das juntas
	for q: Array in [[-60, -524, 0, -70], [-28, -524, 0, -52], [310, -518, 14, -70], [342, -516, 16, -54], [697, -330, 34, -10], [699, -300, 30, -8]]:
		var a := Vector2(q[0], q[1])
		var d := Vector2(q[2], q[3])
		var n := Vector2(-d.y, d.x).normalized() * 7.0
		draw_colored_polygon(PackedVector2Array([a - n, a + n, a + d]), vao)
	# unhas
	_p(Color("CFEFFF"), [-532, -518, -392, -523, -408, -556, -500, -566, -530, -552])
	_p(Color("9FD0EE"), [-532, -518, -392, -523, -400, -538, -531, -534])
	_p(Color("CFEFFF"), [-690, -392, -660, -462, -584, -506, -606, -536, -676, -500, -712, -430])
	_p(Color("9FD0EE"), [-690, -392, -660, -462, -584, -506, -590, -516, -670, -472, -700, -408])
