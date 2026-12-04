class_name UmMembrana
extends StaticBody2D
## Membrana (Umbra, M5): parede fina de fratura. Sólida para tudo (camada 512), menos para o Espectro durante o
## Atravessar. Não bloqueia a luz (os raios da luz só olham a camada 1). Trama violeta translúcida, sempre a mesma.

@export var rect: Rect2
var t := 0.0
var ondula := 0.0
@export var oculta := false           # Coração de Umbra: o Eco fecha a passagem quando passa (revelar)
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
	var n := maxi(1, ceili(rect.size.y / 96.0))
	var passo := rect.size.y / n
	var ond := ondula > 0.0
	for k in n:
		var y := k * passo
		if y >= h:
			break
		var q := (int(t * 8.0) + k) % 4
		if ond:
			q = 4 + clampi(int((0.4 - ondula) * 15.0), 0, 5)
		if n > 1 and k == 0:
			q = 10
		elif n > 1 and k == n - 1:
			q = 11
		var alto := minf(passo, h - y)
		UmArt.draw_cell(self, "UM63_membrana", q, 96, 384, 6, Rect2(w / 2.0 - 12.0, y, 24, alto),
			Color(1, 1, 1, 0.9))
