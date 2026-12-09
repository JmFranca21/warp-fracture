@tool
class_name NivCachoeira
extends Node2D
## Cachoeira congelada: cortina de gelo translúcida na frente do caminho (o Yeti passa por trás dela).
## A posição do nó é o meio da crista, no chão de cima. Só desenho, sem colisão.

@export var largura := 320.0:
	set(v):
		largura = v
		queue_redraw()
@export var altura := 1250.0:
	set(v):
		altura = v
		queue_redraw()

## boca e meio da cortina, lado a lado em células de 1200 px (tools/import_piso.py)
const ARTE := preload("res://assets/nivaria/gl/cachoeira.png")      # GL20 (tools/import_gl_nivaria.py)
const CORTINA := Vector2(330, 946)     # onde fica a cortina de gelo em cada célula
const FUSAO := 120.0                   # quanto as partes se misturam
const FATIA := 20.0


func _ready() -> void:
	z_index = 9      # na frente do Yeti


## Opacidade: menor perto do chão, para o Yeti aparecer bem, e some ao encostar nele.
func _alfa(y: float) -> float:
	return lerpf(0.75, 0.4, smoothstep(altura - 260.0, altura - 90.0, y)) * clampf((altura + 4.0 - y) / 24.0, 0.0, 1.0)


func _peca(i: int, x0: float, x1: float, h: float, y: float) -> void:
	var e := largura / (CORTINA.y - CORTINA.x)
	var meio := (CORTINA.x + CORTINA.y) / 2.0
	var t := 0.0
	while t < h:
		var yy := y + t * e
		if yy > altura + 4.0:
			return
		var f := minf(FATIA, h - t)
		draw_texture_rect_region(ARTE, Rect2((x0 - meio) * e, yy, (x1 - x0) * e, f * e), Rect2(i * 1200 + x0, t, x1 - x0, f), Color(1, 1, 1, _alfa(yy)))
		t += FATIA


func _draw() -> void:
	var e := largura / (CORTINA.y - CORTINA.x)
	_peca(0, 120, 1120, 680, -10.0)
	var y := -10.0 + (680.0 - FUSAO) * e
	while y < altura:
		_peca(1, CORTINA.x, CORTINA.y, 820, y)
		y += (820.0 - FUSAO) * e
