class_name UmFundo
extends Control
## Fundo de Umbra (camadas 1 e 2 da DA-03, provisórias até UM50/UM51): o vazio violeta-escuro, uma nebulosa
## lenta e ilhas negras ao longe com pedaços de outros mundos. Sem estrelas: em Umbra não há céu.
## Paralaxe pela posição da câmera.

var umbra: Umbra
var t := 0.0


func _ready() -> void:
	set_anchors_preset(Control.PRESET_FULL_RECT)
	mouse_filter = Control.MOUSE_FILTER_IGNORE


func _process(dt: float) -> void:
	t += dt
	queue_redraw()


func _draw() -> void:
	var sz := get_viewport_rect().size
	var cam := Vector2.ZERO
	if umbra != null and umbra.main.cam != null:
		cam = umbra.main.cam.global_position
	# vazio: faixas chapadas do mais escuro (alto) ao névoa (baixo, perto do "fundo" do mundo)
	var bands := 8
	for i in bands:
		var k := float(i) / (bands - 1)
		draw_rect(Rect2(0, sz.y * i / bands, sz.x, sz.y / bands + 1), UmArt.VAZIO[0].lerp(UmArt.VAZIO[1], k * 0.9))
	# nebulosa lenta (camada 1, paralaxe 0,05)
	var off1 := -cam * 0.05
	for i in 6:
		var c := Vector2(fmod(i * 410.0 + off1.x + t * 3.0, sz.x + 600.0) - 300.0, 140.0 + fmod(i * 173.0, sz.y - 200.0) + off1.y * 0.3)
		var r := 160.0 + fmod(i * 61.0, 120.0)
		draw_colored_polygon(Art.ellipse(c, r * 1.6, r * 0.55, 24), Color(UmArt.VAZIO[2], 0.18))
		draw_colored_polygon(Art.ellipse(c + Vector2(30, 6), r, r * 0.3, 20), Color(UmArt.MEMBRANA, 0.05))
	# ilhas ao longe (camada 2, paralaxe 0,15), com um cogumelo, uma torre e um pedaço de corredor
	var off2 := -cam * 0.15
	for i in 9:
		var x := fmod(i * 360.0 + off2.x, sz.x + 500.0)
		if x < 0.0:
			x += sz.x + 500.0
		x -= 250.0
		var y := 260.0 + fmod(i * 137.0, 260.0) + off2.y * 0.4
		var w := 70.0 + fmod(i * 53.0, 90.0)
		var col := UmArt.ROCHA[0].darkened(0.35)
		draw_colored_polygon(PackedVector2Array([Vector2(x - w, y), Vector2(x + w, y), Vector2(x + w * 0.4, y + w * 0.5), Vector2(x - w * 0.2, y + w * 0.7)]), col)
		draw_line(Vector2(x - w, y), Vector2(x + w, y), Color(UmArt.BORDA, 0.12), 1.5)
		match i % 4:
			1:   # cogumelo de Verdâmia
				draw_rect(Rect2(x - 3, y - 26, 6, 26), col.lightened(0.05))
				draw_colored_polygon(Art.ellipse(Vector2(x, y - 28), 18.0, 8.0, 14), Color("3b5a3a").darkened(0.5))
			2:   # torre de estação de Nivária
				draw_rect(Rect2(x - 6, y - 40, 12, 40), col.lightened(0.06))
				draw_colored_polygon(PackedVector2Array([Vector2(x - 10, y - 40), Vector2(x + 10, y - 40), Vector2(x, y - 54)]), Color("5a4a6e").darkened(0.4))
			3:   # pedaço de corredor do Hélix
				draw_rect(Rect2(x - 30, y - 22, 60, 22), Color("1e2a3a").darkened(0.3))
				draw_line(Vector2(x - 26, y - 14), Vector2(x + 26, y - 14), Color(0.18, 0.78, 0.9, 0.18), 2.0)
