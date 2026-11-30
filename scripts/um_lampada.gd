class_name UmLampada
extends Node2D
## Lâmpada de Fase (Umbra, M2): luz fixa de raio 240 px presa numa ilha. O Toque Drenante apaga por 6 s;
## ela volta piscando no último segundo. A luz para nos sólidos (raio) e é desenhada recortada pelas rochas.

const RAIO := 240.0
const APAGADA := 6.0
const PISCA := 1.0

var umbra: Umbra
var sala: UmInstante = null   # lâmpada do passado (Instante): só acende com o tempo da sala abaixo de t_max
var t_max := 0.0
var off_t := 0.0
var t := 0.0
var _fan := PackedVector2Array()
var _fan_t := 0.0
var glow: Sprite2D


func _ready() -> void:
	add_to_group("drenavel")
	z_index = 3
	glow = Art.glow(Color(UmArt.HALO, 0.55), 70)
	add_child(glow)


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
	var chao := 700.0 - position.y if position.y > 400.0 else 110.0
	draw_line(Vector2(0, 8), Vector2(0, chao), UmArt.ROCHA[2].darkened(0.2), 4.0)
	draw_line(Vector2(-10, chao), Vector2(10, chao), UmArt.ROCHA[2].darkened(0.2), 4.0)
	var core := UmArt.LUZ if on or blink else Color("3a3550")
	draw_circle(Vector2.ZERO, 11.0, Color("1d2a3c"))
	draw_circle(Vector2.ZERO, 8.0, core)
	draw_arc(Vector2.ZERO, 12.0, PI * 1.1, PI * 1.9, 10, Color("4a3f7a"), 3.0, true)
