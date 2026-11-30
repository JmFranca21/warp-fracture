class_name UmLanterna
extends Interactable
## Lanterna Negra (checkpoint de Umbra): uma lanterna de ferro que emite luz escura. Salva, cura e zera a
## Exposição. Arte provisória até a UM71.

var umbra: Umbra
var used_t := 0.0


func _setup() -> void:
	prompt = "[E] Acender a Lanterna Negra"
	size = Vector2(80, 120)
	z_index = 2


func interact() -> void:
	main.set_checkpoint(global_position)
	used_t = 1.0
	if main.player != null:
		main.player.exposure = 0.0
	Fx.ring(main.level.fx, global_position + Vector2(0, -70), Color(UmArt.VAZIO[2], 0.9), 140, 0.6, 8)
	Fx.burst(main.level.fx, global_position + Vector2(0, -70), Color(UmArt.BORDA, 0.8), 20, 200, 0.7, 0.06, 60)


func _process(dt: float) -> void:
	super._process(dt)
	used_t = maxf(0.0, used_t - dt)


func ativa() -> bool:
	return main.checkpoint_level == main.level.id and main.checkpoint_pos.distance_to(global_position + Vector2(0, -10)) < 20.0


func _draw() -> void:
	var on := ativa()
	var c := Vector2(0, -78)
	# halo de luz escura: escurece em volta em vez de clarear
	var k := (0.6 if on else 0.25) + 0.08 * sin(t * 2.0) + used_t * 0.4
	for i in 4:
		draw_circle(c, 70.0 - i * 14.0, Color(UmArt.VAZIO[0], 0.10 * k))
	draw_arc(c, 54.0, 0, TAU, 40, Color(UmArt.BORDA, 0.25 * k), 1.5, true)
	draw_line(Vector2(0, 0), Vector2(0, -60), Color("2c2650"), 5.0)
	draw_line(Vector2(-14, 0), Vector2(14, 0), Color("2c2650"), 5.0)
	draw_line(Vector2(0, -60), Vector2(10, -66), Color("2c2650"), 3.0)
	var box := Rect2(c - Vector2(10, 14), Vector2(20, 26))
	draw_rect(box, Color("0c0814"))
	draw_rect(box, Color("4a3f7a"), false, 2.0)
	draw_circle(c, 5.0 + 1.5 * sin(t * 3.0), Color(UmArt.UNIVERSO, 0.9 if on else 0.45))
	draw_line(c + Vector2(-12, -16), c + Vector2(12, -16), Color("4a3f7a"), 3.0)
