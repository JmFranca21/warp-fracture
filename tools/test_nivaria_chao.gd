extends SceneTree
## Anda com o Yeti por todos os chãos de Nivária, para a direita e para a esquerda, e aponta onde ele trava
## sem haver parede. Rode depois de mexer no relevo (NivRelevo) ou nos polígonos da cena:
##   godot --headless --path . --script res://tools/test_nivaria_chao.gd -- level=nivaria arpao god at=9999

var game
var fails := 0


func _initialize() -> void:
	_run.call_deferred()


func _run() -> void:
	game = load("res://main.tscn").instantiate()
	root.add_child(game)
	await create_timer(0.5).timeout
	var niv: Nivaria = null
	for n in game.level.get_children():
		if n is Nivaria:
			niv = n
	for n in niv._all(niv):
		if n is NivBolas:
			n.ligado = false
		elif n is NivPreso:
			n.queue_free()
	for e in get_nodes_in_group("enemies"):
		e.queue_free()
	niv.vento = 0.0
	var chaos := []
	for e in niv.geo["edges"]:
		if e["n"].y > 0.72 and niv.limites.has_point(e["a"]):
			niv._join(chaos, e, 0)
	var total := 0
	for c in chaos:
		var pts: PackedVector2Array = c["pts"]
		var a := pts[0]
		var b := pts[pts.size() - 1]
		if b.x - a.x < 110.0:
			continue
		total += 1
		for dir in ["right", "left"]:
			var s := 1.0 if dir == "right" else -1.0
			var de := a if s > 0.0 else b
			var ate: float = (b.x if s > 0.0 else a.x) - s * 34.0
			var p = game.player
			# começa em cima do chão, já dentro do trecho
			var x0 := de.x + s * 34.0
			var y0 := de.y
			for i in pts.size() - 1:
				if pts[i].x <= x0 and pts[i + 1].x >= x0:
					y0 = minf(pts[i].y, pts[i + 1].y)
			p.global_position = Vector2(x0, y0 - 6.0)
			p.velocity = Vector2.ZERO
			await create_timer(0.25).timeout
			Input.action_press(dir)
			var parado := 0
			var x: float = p.global_position.x
			while (p.global_position.x - ate) * s < 0.0 and parado < 40:
				await physics_frame
				parado = parado + 1 if absf(p.global_position.x - x) < 0.2 else 0
				x = p.global_position.x
			Input.action_release(dir)
			if parado >= 40 and not p.is_on_wall():
				fails += 1
				print("FAIL travou indo para %s em %s (trecho %s a %s)" % [dir, p.global_position, a.round(), b.round()])
	print("RESULTADO: %s (%d trechos)" % ["PASS" if fails == 0 else "FAIL (%d)" % fails, total])
	quit()
