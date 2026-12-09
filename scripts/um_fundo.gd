class_name UmFundo
extends Control
## Fundo de Umbra (DA-03, camadas 1 e 2): UM50 (o vazio, paralaxe 0,05 e deriva da nebulosa de 3 px/s),
## UM51 (ilhas e pedaços de outros mundos, paralaxe 0,25, topo em y 169) e, no Jardim de Faróis, UM52
## (paralaxe 0,55, topo em y 120, alfa crescendo nos primeiros 116 px). Todas repetem a cada 1.280 px.
## O tom, as ilhas viradas, o jardim e a névoa mudam com o capítulo (UmArt.CAPITULOS).
## As pinturas vieram a 2× e foram importadas a 0,5: desenhadas em 1:1 numa tela de 720 px de altura.


var umbra: Umbra
var t := 0.0
var vazio: Texture2D
var ilhas: Texture2D
var jardim: Texture2D


func _ready() -> void:
	set_anchors_preset(Control.PRESET_FULL_RECT)
	mouse_filter = Control.MOUSE_FILTER_IGNORE
	vazio = UmArt.tex("UM50_vazio")
	ilhas = UmArt.tex("UM51_ilhas")
	jardim = UmArt.tex("UM52_jardim")


func _process(dt: float) -> void:
	t += dt
	queue_redraw()


## Repete a textura na horizontal a partir de x0 (em px de tela), com altura h e topo y.
func _faixa(tx: Texture2D, x0: float, y: float, sc: float, larg: float, mod := Color.WHITE) -> void:
	var w := tx.get_width() * sc
	var x := fposmod(x0, w) - w
	while x < larg:
		draw_texture_rect(tx, Rect2(x, y, w, tx.get_height() * sc), false, mod)
		x += w


func _draw() -> void:
	var sz := get_viewport_rect().size
	var sc := sz.y / 720.0
	var cam := Vector2.ZERO
	if umbra != null and umbra.main.cam != null:
		cam = umbra.main.cam.global_position
	# cada capítulo tem o seu ambiente (UmArt.CAPITULOS): tom do fundo, ilhas viradas, jardim e véu de névoa
	var tom: Color = UmArt.ambiente(cam.x, "fundo")
	var vira: float = UmArt.ambiente(cam.x, "vira")
	var kj: float = UmArt.ambiente(cam.x, "jardim")
	var nevoa: Color = UmArt.ambiente(cam.x, "nevoa")
	_faixa(vazio, -cam.x * 0.05 * sc - t * 3.0 * sc, 0.0, sc, sz.x, tom)
	var yv := clampf(-cam.y * 0.04, -40.0, 40.0) * sc
	if vira < 1.0:
		_faixa(ilhas, -cam.x * 0.25 * sc, 169.0 * sc + yv, sc, sz.x, Color(tom, 1.0 - vira))
	if vira > 0.0:
		# Inversão: as ilhas do fundo penduradas no alto, de cabeça para baixo
		draw_set_transform(Vector2(0, sz.y), 0.0, Vector2(1, -1))
		_faixa(ilhas, -cam.x * 0.25 * sc + 400.0 * sc, 169.0 * sc - yv, sc, sz.x, Color(tom, vira))
		draw_set_transform(Vector2.ZERO)
	if kj > 0.0:
		var x0 := -cam.x * 0.55 * sc
		var w := jardim.get_width() * sc
		var y0 := 120.0 * sc + yv * 1.5
		# os primeiros 116 px entram em degradê (a pintura é opaca)
		var faixas := 12
		var hb := 116.0 / faixas
		var xx := fposmod(x0, w) - w
		while xx < sz.x:
			for i in faixas:
				var src := Rect2(0, i * hb, jardim.get_width(), hb)
				draw_texture_rect_region(jardim, Rect2(xx, y0 + i * hb * sc, w, hb * sc + 1.0), src, Color(0.8, 0.8, 0.88, kj * (i + 1) / faixas))
			var resto := Rect2(0, 116.0, jardim.get_width(), jardim.get_height() - 116.0)
			draw_texture_rect_region(jardim, Rect2(xx, y0 + 116.0 * sc, w, resto.size.y * sc), resto, Color(0.8, 0.8, 0.88, kj))
			xx += w
	if nevoa.a > 0.005:
		draw_rect(Rect2(Vector2.ZERO, sz), nevoa)
