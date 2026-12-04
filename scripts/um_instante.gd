class_name UmInstante
extends Node2D
## O Instante (Umbra, zona C): uma sala onde a explosão do Hélix está parada no ar. Cada sala tem o seu tempo
## t (0 = antes da explosão, destroços dentro da máquina; 1 = destroços lançados) e os seus destroços, que andam
## pela trajetória quando t muda (roteiro, M8 e M9):
##   "relogio":   t só muda pelo Relógio do Instante (terminal; A / D voltam e avançam o tempo).
##   "ponteiro":  t anda sozinho para a frente (0,5×); segurando E com o Ponteiro, volta (0,6×).
##   "contagem":  o replay dos 10 últimos segundos em loop; no fim, o clarão da explosão (luz forte vinda do
##                ponto zero da sala). Segurando E, o Ponteiro volta o tempo, e o clarão volta junto.
## O clarão entra no sistema de luz de Umbra (lit / soon): atrás de um destroço, o Espectro está na sombra.

const VOLTA := 0.6
const AVANCA := 0.5
const LOOP := 10.0
const CLARAO := 0.92          # a partir deste t a sala é iluminada pelo ponto zero

var umbra: Umbra
@export var rid := ""
@export var rect: Rect2
@export var modo := "relogio"
@export var zero := Vector2.ZERO      # ponto zero da sala (de onde vem o clarão; para onde os destroços voltam)
var t := 1.0
@export var t0 := 1.0
var destrocos: Array = []
@export var memorias: Array = []      # [posição, tipo]: silhuetas do passado que aparecem com t < 0,45
var anim := 0.0
var _contou := -1


func _ready() -> void:
	z_index = -6          # atrás das ilhas: é o fundo da sala (o Hélix por dentro, parado)
	t = t0


func player_dentro() -> bool:
	var p: Player = umbra.main.player
	return is_instance_valid(p) and not p.dead and rect.has_point(p.global_position)


func _perto() -> bool:
	var p: Player = umbra.main.player
	return is_instance_valid(p) and not p.dead and rect.grow(150.0).has_point(p.global_position)


func voltando() -> bool:
	return modo != "relogio" and player_dentro() and umbra.main.events.has("um_ponteiro") \
		and Input.is_action_pressed("interact") and not umbra.main.player.controls_locked


func _physics_process(dt: float) -> void:
	anim += dt
	match modo:
		"ponteiro":
			t = clampf(t - VOLTA * dt, 0.0, 1.0) if voltando() else minf(1.0, t + AVANCA * dt)
		"contagem":
			if voltando():
				t = maxf(0.0, t - VOLTA * dt * 2.0)
			elif _perto():
				t += dt / LOOP              # o loop roda com o Espectro na sala ou na beira dela (onde o clarão não chega)
				if t >= 1.0:
					t = 0.0
			var n := int(t * 10.0)
			if _perto() and n != _contou and n >= 7:
				_contou = n
				umbra.main.hud.notice("IRIS (gravação): \"Potência em %d%%...\"" % (90 + n))
			elif n < 7:
				_contou = -1
	for d in destrocos:
		d.set_t(t)
	queue_redraw()


# ---------------------------------------------------------------- luz do clarão
func lit(pt: Vector2) -> float:
	if modo != "contagem" or t < CLARAO or not rect.has_point(pt):
		return 0.0
	return 3.0 if umbra.clear_line(zero, pt) else 0.0


func soon(_pt: Vector2) -> bool:
	return false


# ---------------------------------------------------------------- desenho
func _draw() -> void:
	# o Hélix por dentro no segundo da explosão (provisório até a UM53): painéis da Câmara rachados, parados
	var rng := RandomNumberGenerator.new()
	rng.seed = hash(rid)
	var x := rect.position.x + 20.0
	while x < rect.end.x - 40.0:
		var w := rng.randf_range(70, 130)
		var y0 := zero.y - rng.randf_range(260, 420)
		var h := rng.randf_range(160, 360)
		var off := Vector2(rng.randf_range(-12, 12), rng.randf_range(-16, 16)) * (0.3 + t)
		var r := Rect2(Vector2(x, y0) + off, Vector2(w - 8.0, h))
		draw_rect(r, Color(0.16, 0.21, 0.29, 0.22))
		draw_rect(Rect2(r.position + Vector2(8, 10), Vector2(r.size.x - 16, 4)), Color(0.18, 0.78, 0.9, 0.10))
		draw_line(r.position + Vector2(r.size.x * 0.3, 0), r.position + Vector2(r.size.x * 0.6, r.size.y), Color(0.42, 0.18, 0.66, 0.25), 2.0)
		x += w
	# o anel da máquina no ponto zero, parado (pulsa só quando o tempo anda)
	var pulso := 0.5 + 0.5 * sin(anim * 3.0) if (modo != "relogio") else 0.4
	for i in 3:
		draw_arc(zero, 120.0 + i * 46.0, 0, TAU, 64, Color(0.55, 0.85, 1.0, 0.10 + 0.06 * pulso - i * 0.02), 6.0 - i, true)
	draw_circle(zero, 30.0 + 10.0 * (1.0 - t), Color(0.75, 0.92, 1.0, 0.25 + 0.2 * (1.0 - t)))
	# trajetórias pontilhadas (aparecem mais quando o tempo está sendo mexido)
	var mexendo: bool = voltando() or (modo == "relogio" and umbra.main.interact_target is UmRelogio and umbra.main.player.controls_locked)
	for d in destrocos:
		var a: Vector2 = d.p0 + d.rect_size / 2.0
		var b: Vector2 = d.p1 + d.rect_size / 2.0
		var n := int(a.distance_to(b) / 18.0)
		for i in n:
			if i % 2 == 0:
				draw_line(a.lerp(b, float(i) / n), a.lerp(b, float(i + 1) / n), Color(1.0, 0.78, 0.45, 0.35 if mexendo else 0.12), 2.0)
	# memórias: silhuetas do passado
	var k := clampf((0.45 - t) / 0.2, 0.0, 1.0)
	if k > 0.0:
		for m in memorias:
			_silhueta(m[0], String(m[1]), k)
	# clarão da contagem
	if modo == "contagem" and t > 0.8:
		var f := clampf((t - 0.8) / (CLARAO - 0.8), 0.0, 1.0)
		draw_circle(zero, 60.0 + 200.0 * f, Color(1.0, 0.95, 0.8, 0.15 + 0.35 * f * (1.0 if t < CLARAO else 1.5)))
	# halo de relógio em volta do Espectro quando o Ponteiro volta o tempo
	if voltando():
		var c: Vector2 = umbra.main.player.spec.center()
		draw_arc(c, 42.0, -PI / 2.0, -PI / 2.0 + TAU * t, 40, Color(1.0, 0.8, 0.5, 0.8), 3.0, true)
		draw_line(c, c + Vector2(cos(-anim * 6.0), sin(-anim * 6.0)) * 30.0, Color(1.0, 0.85, 0.6, 0.9), 2.0, true)


func _silhueta(pos: Vector2, tipo: String, k: float) -> void:
	var col := Color(0.6, 0.85, 1.0, 0.35 * k)
	match tipo:
		"iris":
			draw_rect(Rect2(pos + Vector2(-34, -70), Vector2(68, 46)), col)
			draw_circle(pos + Vector2(0, -47), 9.0, Color(1, 1, 1, 0.4 * k))
			draw_line(pos + Vector2(0, -24), pos, col, 4.0)
		"daymon":
			draw_circle(pos + Vector2(0, -78), 10.0, col)
			draw_rect(Rect2(pos + Vector2(-11, -66), Vector2(22, 40)), col)
			draw_line(pos + Vector2(8, -56), pos + Vector2(30, -50), col, 5.0)        # a mão no botão
			draw_rect(Rect2(pos + Vector2(28, -54), Vector2(16, 8)), Color(1.0, 0.4, 0.4, 0.5 * k))
			draw_line(pos + Vector2(-6, -26), pos + Vector2(-6, 0), col, 6.0)
			draw_line(pos + Vector2(6, -26), pos + Vector2(6, 0), col, 6.0)
		_:   # técnico correndo
			var s := sin(anim * 9.0 + pos.x) * 6.0
			draw_circle(pos + Vector2(0, -70), 9.0, col)
			draw_rect(Rect2(pos + Vector2(-9, -60), Vector2(18, 34)), col)
			draw_line(pos + Vector2(-4, -26), pos + Vector2(-4 - s, 0), col, 5.0)
			draw_line(pos + Vector2(4, -26), pos + Vector2(4 + s, 0), col, 5.0)
