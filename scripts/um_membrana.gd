class_name UmMembrana
extends StaticBody2D
## Membrana (Umbra, M5): parede fina de fratura. Sólida para tudo (camada 512), menos para o Espectro durante o
## Atravessar. Não bloqueia a luz (os raios da luz só olham a camada 1). Trama violeta translúcida, sempre a mesma.

var rect: Rect2
var t := 0.0
var ondula := 0.0
var oculta := false           # Coração de Umbra: o Eco fecha a passagem quando passa (revelar)
var surge := 1.0
var cs: CollisionShape2D


func _ready() -> void:
	collision_layer = Espectro.MEMB_LAYER
	collision_mask = 0
	position = rect.position
	cs = CollisionShape2D.new()
	var r := RectangleShape2D.new()
	r.size = rect.size
	cs.shape = r
	cs.position = rect.size / 2.0
	cs.disabled = oculta
	add_child(cs)
	z_index = 4
	if oculta:
		surge = 0.0


func revelar() -> void:
	oculta = false
	cs.set_deferred("disabled", false)
	AudioMgr.sfx("rasgo_bote", global_position + rect.size / 2.0, -6.0, 0.05)


func _process(dt: float) -> void:
	t += dt
	ondula = maxf(0.0, ondula - dt)
	if not oculta:
		surge = minf(1.0, surge + dt * 4.0)
	var p = get_tree().get_first_node_in_group("player_umbra")
	if p != null and p.dash_t > 0.0 and Rect2(global_position - Vector2(30, 0), rect.size + Vector2(60, 0)).has_point(p.spec.center()):
		ondula = 0.4
	queue_redraw()


func _draw() -> void:
	if oculta:
		return
	var w := rect.size.x
	var h := rect.size.y * surge
	draw_rect(Rect2(Vector2.ZERO, rect.size), Color(UmArt.MEMBRANA, 0.16 + 0.1 * ondula))
	var amp := 2.0 + 6.0 * ondula
	var y := 0.0
	var i := 0
	while y < h:
		var o := sin(t * 3.0 + i * 0.7) * amp
		draw_line(Vector2(o, y), Vector2(w + o, y + 7.0), Color(UmArt.MEMBRANA, 0.6), 1.5, true)
		draw_line(Vector2(w - o, y), Vector2(-o, y + 7.0), Color(UmArt.MEMBRANA.lightened(0.3), 0.35), 1.0, true)
		y += 9.0
		i += 1
	draw_line(Vector2(0, 0), Vector2(0, h), Color(UmArt.BORDA, 0.5), 1.5)
	draw_line(Vector2(w, 0), Vector2(w, h), Color(UmArt.BORDA, 0.5), 1.5)
