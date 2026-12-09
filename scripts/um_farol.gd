class_name UmFarol
extends Node2D
## Farol do Jardim (Umbra, M3): torre com um feixe que gira ("gira": volta inteira no período) ou balança
## ("pendulo": ±amplitude em volta de apontar para baixo). Não pode ser drenado; só as rochas e o Eclipse o
## bloqueiam. O feixe é o que abre os buracos nas Pontes de Sombra.

var umbra: Umbra
@export var cfg: Dictionary
var t := 0.0
var _beam := PackedVector2Array()


func _ready() -> void:
	z_index = 3
	t = float(cfg.get("fase", 0.0)) * float(cfg["periodo"])


func angle_at(tt: float) -> float:
	var per: float = cfg["periodo"]
	if cfg["modo"] == "gira":
		return TAU * tt / per
	return deg_to_rad(90.0 + float(cfg.get("amplitude", 50.0)) * sin(TAU * tt / per))


func _in_beam(pt: Vector2, ang: float) -> bool:
	var d := pt - global_position
	if d.length() > float(cfg["alcance"]) or d.length() < 4.0:
		return false
	var diff := absf(wrapf(d.angle() - ang, -PI, PI))
	return diff < deg_to_rad(float(cfg["abertura"]))


func lit(pt: Vector2) -> float:
	if not _in_beam(pt, angle_at(t)):
		return 0.0
	return 1.0 if umbra.clear_line(global_position, pt) else 0.0


func soon(pt: Vector2) -> bool:
	if not _in_beam(pt, angle_at(t + 0.25)):
		return false
	return umbra.clear_line(global_position, pt)


func _process(dt: float) -> void:
	t += dt
	var ang := angle_at(t)
	var ab := deg_to_rad(float(cfg["abertura"]))
	var alc: float = cfg["alcance"]
	_beam = PackedVector2Array([Vector2.ZERO])
	for i in 9:
		var a := ang - ab + 2.0 * ab * i / 8.0
		_beam.append(umbra.ray_end(global_position, global_position + Vector2(cos(a), sin(a)) * alc) - global_position)
	queue_redraw()


func _draw() -> void:
	if _beam.size() > 2:
		draw_colored_polygon(_beam, Color(UmArt.LUZ, 0.16))
		var core := PackedVector2Array([Vector2.ZERO])
		for i in range(3, 7):
			core.append(_beam[i])
		draw_colored_polygon(core, Color(UmArt.LUZ, 0.14))
		# poeira dourada no feixe
		var tip: Vector2 = _beam[5]
		for i in 8:
			var s := fmod(t * 0.5 + i * 0.13, 1.0)
			draw_circle(tip * s + Vector2(sin(i * 3.1 + t), cos(i * 2.3)) * 4.0, 1.5, Color(UmArt.HALO, 0.55 * (1.0 - s)))
	# torre de pedra e a lente (UM62 provisória); o pendurado tem o suporte por cima
	if cfg.get("pendurado", false):
		draw_rect(Rect2(-6, -18, 12, 14), UmArt.ROCHA[1])
		draw_rect(Rect2(-18, -4, 36, 6), UmArt.ROCHA[2])
	else:
		draw_rect(Rect2(-14, 0, 28, 22), UmArt.ROCHA[1])
		draw_rect(Rect2(-18, -4, 36, 6), UmArt.ROCHA[2])
	draw_circle(Vector2.ZERO, 12.0, Color("1d2a3c"))
	draw_circle(Vector2.ZERO, 8.0, UmArt.LUZ)
	var ang := angle_at(t)
	draw_line(Vector2.ZERO, Vector2(cos(ang), sin(ang)) * 16.0, UmArt.HALO, 4.0, true)
