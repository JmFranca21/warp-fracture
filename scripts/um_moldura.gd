class_name UmMoldura
extends Control
## Molduras de câmera de Umbra: UM57 (pontas de ilha e fios presos às bordas de cima e de baixo da tela, sem
## colisão) e UM58 (silhuetas de primeiro plano, paralaxe 1,2, pousadas na borda de baixo). A 0,2275×.
## As peças de cima usam o pivô (512, 42) na borda; as de baixo (512, 470). A UM58 pousa em (512, 918).

const TROCA := 2200.0      # a cada tanto de x a câmera troca o conjunto de peças da moldura
const PASSO_FRENTE := 3400.0

var umbra: Umbra
var moldura: Texture2D
var frente: Texture2D


func _ready() -> void:
	set_anchors_preset(Control.PRESET_FULL_RECT)
	mouse_filter = Control.MOUSE_FILTER_IGNORE
	moldura = UmArt.tex("UM57_moldura")
	frente = UmArt.tex("UM58_primeiro_plano")


func _process(_dt: float) -> void:
	queue_redraw()


func _peca(tx: Texture2D, q: int, cols: int, cw: float, ch: float, piv: Vector2, em: Vector2, sc: float, mod := Color.WHITE) -> void:
	var e := tx.get_width() / float(cols * cw)
	var src := Rect2(Vector2((q % cols) * cw, floori(float(q) / cols) * ch) * e, Vector2(cw, ch) * e)
	var k := UmArt.K * sc
	draw_texture_rect_region(tx, Rect2(em - piv * k, Vector2(cw, ch) * k), src, mod)


func _draw() -> void:
	var sz := get_viewport_rect().size
	var sc := sz.y / 720.0
	var cam := Vector2.ZERO
	var zoom := 1.0
	if umbra != null and umbra.main.cam != null:
		cam = umbra.main.cam.global_position
		zoom = umbra.main.cam.zoom.x
	# UM58: silhuetas na frente (paralaxe 1,2), a cada PASSO_FRENTE de x
	var k0 := floori((cam.x - sz.x) / PASSO_FRENTE)
	for i in range(k0, k0 + 3):
		var wx := i * PASSO_FRENTE + 700.0
		var sx := sz.x * 0.5 + (wx - cam.x) * 1.2 * zoom * sc / 1.1
		# pousadas um pouco abaixo da borda: a silhueta enquadra a cena sem cobrir o chão em que se pisa
		_peca(frente, posmod(i, 6), 3, 1024, 1024, Vector2(512, 918), Vector2(sx, sz.y + 70.0 * sc), sc * 1.1, Color(0.85, 0.85, 0.95, 0.8))
	# UM57: o conjunto de cima e de baixo muda com a região da câmera (fica preso à tela)
	var z := posmod(floori(cam.x / TROCA), 6)
	var cima := [[z % 6, 0.07], [(z + 2) % 6, 0.62], [(z + 4) % 6, 0.95]]
	for c in cima:
		_peca(moldura, c[0], 4, 1024, 512, Vector2(512, 42), Vector2(sz.x * c[1], 0.0), sc, Color(1, 1, 1, 0.9))
	var baixo := [[6 + (z + 1) % 6, 0.18], [6 + (z + 3) % 6, 0.84]]
	for c in baixo:
		_peca(moldura, c[0], 4, 1024, 512, Vector2(512, 470), Vector2(sz.x * c[1], sz.y), sc, Color(1, 1, 1, 0.9))
