@tool
class_name NivInimigo
extends Node2D
## Onde nasce um inimigo de Nivária. O morcego voa em volta deste ponto; a tartaruga e o gelinho ficam no chão (a posição são os pés).

@export_enum("Morcego", "Tartaruga", "Gelinho") var tipo := 0:
	set(v):
		tipo = v
		queue_redraw()


func criar(level) -> NivBicho:
	var e: NivBicho = [NivMorcego, NivTartaruga, NivGelinho][tipo].new()
	e.level = level
	e.position = global_position
	level.entities.add_child(e)
	return e


func _draw() -> void:
	if not Engine.is_editor_hint():
		return
	var c := Color(1.0, 0.45, 0.45)
	if tipo == 0:
		draw_polyline(PackedVector2Array([Vector2(-44, -14), Vector2(-16, 4), Vector2(0, -8), Vector2(16, 4), Vector2(44, -14)]), c, 4.0)
	elif tipo == 2:
		draw_circle(Vector2(0, -22), 22, Color(c, 0.4))
		draw_arc(Vector2(0, -22), 22, 0, TAU, 20, c, 3.0)
	else:
		draw_arc(Vector2(0, -4), 40, PI, TAU, 16, c, 4.0)
		draw_line(Vector2(-40, -4), Vector2(40, -4), c, 4.0)
	draw_string(ThemeDB.fallback_font, Vector2(-34, -54), ["morcego", "tartaruga", "gelinho"][tipo], HORIZONTAL_ALIGNMENT_LEFT, -1, 15, c)
