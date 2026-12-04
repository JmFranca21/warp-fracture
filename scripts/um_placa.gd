class_name UmPlaca
extends Node2D
## Placa de pressão de Umbra: apertada quando o Espectro ou uma Sombra Gravada está em cima.
## Segura a Porta ligada a ela (mesmo id). Arte provisória.

var umbra: Umbra
@export var pid := ""
@export var largura := 60.0
var apertada := false
var t := 0.0


func _ready() -> void:
	z_index = 2
	add_to_group("um_placa")


func _physics_process(dt: float) -> void:
	t += dt
	var r := Rect2(global_position + Vector2(-largura / 2.0, -14.0), Vector2(largura, 18.0))
	apertada = false
	var p: Player = umbra.main.player
	if is_instance_valid(p) and not p.dead and p.spec != null and p.spec.down == Vector2.DOWN and r.has_point(p.global_position):
		apertada = true
	for e in get_tree().get_nodes_in_group("um_corpo"):
		if r.has_point(e.global_position):
			apertada = true
	queue_redraw()


func _draw() -> void:
	var h := 3.0 if apertada else 7.0
	draw_rect(Rect2(-largura / 2.0 - 4.0, -2, largura + 8.0, 4), Color("2c2650"))
	draw_rect(Rect2(-largura / 2.0, -h - 2.0, largura, h), Color(UmArt.MEMBRANA, 0.95) if apertada else Color("4a3f7a"))
	if apertada:
		draw_line(Vector2(-largura / 2.0, -h - 2.0), Vector2(largura / 2.0, -h - 2.0), UmArt.BORDA, 2.0)
