class_name UmLampada
extends Node2D
## Lâmpada de Fase (Umbra, M2): luz fixa de raio 240 px presa numa ilha. O Toque Drenante apaga por 6 s;
## ela volta piscando no último segundo. A luz para nos sólidos (raio) e é desenhada recortada pelas rochas.

const RAIO := 240.0
const APAGADA := 6.0
const PISCA := 1.0

var umbra: Umbra
var sala: UmInstante = null   # lâmpada do passado (Instante): só acende com o tempo da sala abaixo de t_max
@export var t_max := 0.0
@export var sala_id := ""          # cena: a sala do Instante desta lâmpada do passado
var off_t := 0.0
var t := 0.0
var _fan := PackedVector2Array()
var _fan_t := 0.0
var glow: Sprite2D
var spr: AnimatedSprite2D
var _estado := ""
static var _sf: SpriteFrames


## Folha UM70: células de 384 × 512; 1–4 acesa, 5–8 apagar, 9 apagada, 10–13 piscar, 14–16 acender.
static func frames() -> SpriteFrames:
	if _sf == null:
		_sf = SpriteFrames.new()
		_sf.remove_animation("default")
		UmArt.add_anim(_sf, "acesa", "UM70_lampada", 4, 384, 512, 4, 8.0, true, -1, 0)
		UmArt.add_anim(_sf, "apagar", "UM70_lampada", 4, 384, 512, 4, 14.0, false, -1, 4)
		UmArt.add_anim(_sf, "apagada", "UM70_lampada", 1, 384, 512, 4, 1.0, false, -1, 8)
		UmArt.add_anim(_sf, "piscar", "UM70_lampada", 4, 384, 512, 4, 12.0, true, -1, 9)
		UmArt.add_anim(_sf, "acender", "UM70_lampada", 3, 384, 512, 4, 14.0, false, -1, 13)
	return _sf


func _ready() -> void:
	add_to_group("drenavel")
	z_index = 3
	glow = Art.glow(Color(UmArt.HALO, 0.55), 70)
	add_child(glow)
	# a origem do nó é o centro da luz: a lente (248, 225) da folha
	spr = UmArt.anim_sprite(frames(), Vector2(248, 225))
	add_child(spr)
	spr.play("acesa")
	spr.animation_finished.connect(_fim_anim)


func _fim_anim() -> void:
	if spr.animation == "apagar":
		spr.play("apagada")
	elif spr.animation == "acender":
		spr.play("acesa")


func ligada() -> bool:
	if sala != null and sala.t >= t_max:
		return false
	return off_t <= 0.0 and not umbra.in_eclipse(global_position)


func lit(pt: Vector2) -> float:
	if not ligada():
		return 0.0
	if pt.distance_to(global_position) > RAIO:
		return 0.0
	return 1.0 if umbra.clear_line(global_position, pt) else 0.0


func soon(pt: Vector2) -> bool:
	if off_t > 0.0 and off_t < 0.3 and pt.distance_to(global_position) < RAIO:
		return umbra.clear_line(global_position, pt)
	return false


## Toque Drenante: apaga por 6 s. Devolve true se drenou (o Espectro ganha energia).
func drain(_p) -> bool:
	if off_t > 0.0:
		return false
	off_t = APAGADA
	AudioMgr.sfx("lampada_apaga", global_position, -2.0, 0.05)
	Fx.burst(umbra.level.fx, global_position, Color(UmArt.HALO, 0.9), 14, 160, 0.4, 0.05, 60)
	return true


func _process(dt: float) -> void:
	t += dt
	var era := off_t
	off_t = maxf(0.0, off_t - dt)
	if era > 0.0 and off_t <= 0.0:
		AudioMgr.sfx("lampada_acende", global_position, -6.0, 0.05)
	_fan_t -= dt
	if _fan_t <= 0.0:
		_fan_t = 0.05
		_fan = PackedVector2Array([Vector2.ZERO])
		for i in 49:
			var a := TAU * i / 48.0
			_fan.append(umbra.ray_end(global_position, global_position + Vector2(cos(a), sin(a)) * RAIO) - global_position)
	var on := ligada()
	if off_t > 0.0 and off_t < PISCA:
		on = fmod(t, 0.16) < 0.08
	glow.modulate.a = (0.55 + 0.1 * sin(t * 7.0)) if on else 0.0
	var est := "acesa"
	if not ligada():
		est = "piscar" if (off_t > 0.0 and off_t < PISCA) else "apagada"
	if est != _estado:
		var antes := _estado
		_estado = est
		if est == "apagada" and antes == "acesa":
			spr.play("apagar")
		elif est == "acesa" and antes in ["apagada", "piscar"]:
			spr.play("acender")
		else:
			spr.play(est)
	queue_redraw()


func _draw() -> void:
	var on := ligada()
	var blink := off_t > 0.0 and off_t < PISCA and fmod(t, 0.16) < 0.08
	if on and _fan.size() > 2:
		draw_colored_polygon(_fan, Color(UmArt.LUZ, 0.10 + 0.02 * sin(t * 6.0)))
		var inner := PackedVector2Array()
		for q in _fan:
			inner.append(q * 0.45)
		draw_colored_polygon(inner, Color(UmArt.LUZ, 0.10))
		for i in 6:
			var a := t * 0.6 + i * 1.05
			var r := fmod(t * 40.0 + i * 37.0, RAIO * 0.9)
			draw_circle(Vector2(cos(a), sin(a)) * r, 1.6, Color(UmArt.HALO, 0.5 * (1.0 - r / RAIO)))
	elif blink and _fan.size() > 2:
		draw_colored_polygon(_fan, Color(UmArt.LUZ, 0.05))
	# suporte de ferro e a lâmpada (UM70 provisória)
	# haste do pé da lâmpada (16, 23 px abaixo da lente) até o chão, quando ela fica no alto
	var pe := (Vector2(168, 328) - Vector2(248, 225)) * UmArt.K
	var chao := 700.0 - position.y if position.y > 400.0 else 110.0
	if chao > pe.y + 6.0:
		draw_line(pe, Vector2(pe.x, chao), UmArt.ROCHA[1], 4.0)
		draw_line(Vector2(pe.x - 10, chao), Vector2(pe.x + 10, chao), UmArt.ROCHA[2].darkened(0.2), 4.0)
	if on or blink:
		pass                     # o corpo da lâmpada é a folha UM70
