class_name CcAlavanca
extends Interactable
## Alavanca de inversão no topo da Máquina (roteiro 7.4, Final). E começa a Inversão.

var camara


func _setup() -> void:
	size = Vector2(90, 120)
	z_index = 2
	prompt = "[E] Segurar a alavanca de inversão"


var angulo := 99.0          # ângulo da manopla imposto pela mão do Daymon (CC60, alavanca); 99 = balançando sozinha


func interact() -> void:
	if camara == null or camara.fase != "fim_luta":
		return
	prompt = ""
	refresh_prompt()
	AudioMgr.sfx("alavanca", global_position, 0.0, 0.0)
	camara.inversao()


func _draw() -> void:
	draw_rect(Rect2(-26, -16, 52, 16), Color("1e2a3a"))
	draw_line(Vector2(-26, -16), Vector2(26, -16), Color(0.45, 0.85, 1.0, 0.8), 2.0)
	var a := -0.5 + 0.06 * sin(t * 2.0) if angulo > 9.0 else angulo
	var tip := Vector2(sin(a), -cos(a)) * 70.0 + Vector2(0, -14)
	draw_line(Vector2(0, -14), tip, Color("5b6b80"), 7.0)
	draw_circle(tip, 10.0, EcoFinal.MAGENTA if prompt != "" else Color("2c3e55"))
	if prompt != "":
		draw_circle(tip, 18.0 + 3.0 * sin(t * 4.0), Color(EcoFinal.MAGENTA, 0.2))
