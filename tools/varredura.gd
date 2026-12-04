extends SceneTree
## Varredura visual de uma fase: fotografa a fase inteira em grade (só as células com algum sólido), com o
## jogador escondido e parado. Também grava cada foto com as coordenadas do mundo no nome.
## uso: xvfb-run -a -s "-screen 0 1280x720x24" godot --rendering-driver opengl3 --path . \
##        --script res://tools/varredura.gd -- level=umbra dir=/pasta [passo=1100x620] [linha=520] [x0=-300] [x1=18600]
## linha=Y fotografa só uma faixa na altura Y (a vista de quem joga), de x0 a x1.
var game
var dir := "/tmp"
var lid := "umbra"
var passo := Vector2(1100, 620)
var linha := INF
var x0 := -INF
var x1 := INF


func _initialize() -> void:
	_run.call_deferred()


func _run() -> void:
	for a in OS.get_cmdline_user_args():
		if a.begins_with("dir="):
			dir = a.substr(4)
		elif a.begins_with("level="):
			lid = a.substr(6)
		elif a.begins_with("passo="):
			var p := a.substr(6).split("x")
			passo = Vector2(float(p[0]), float(p[1]))
		elif a.begins_with("linha="):
			linha = float(a.substr(6))
		elif a.begins_with("x0="):
			x0 = float(a.substr(3))
		elif a.begins_with("x1="):
			x1 = float(a.substr(3))
	game = load("res://main.tscn").instantiate()
	root.add_child(game)
	for i in 20:
		await physics_frame
	game.auto = {"at": "1e12"}
	game._reset_progress()
	game.menu.visible = false
	game.hud.visible = true
	var d: Dictionary = LevelData.get_level(lid)
	game.load_level(lid, d["spawn"], false)
	for i in 40:
		await physics_frame
	var b: Rect2 = game.level.data["bounds"]
	var solidos: Array = game.level.data["solids"]
	var p: Player = game.player
	p.process_mode = Node.PROCESS_MODE_DISABLED
	p.visible = false
	var y := b.position.y + passo.y / 2.0 if linha == INF else linha
	var n := 0
	while y < (b.end.y if linha == INF else linha + 1.0):
		var x := maxf(b.position.x, x0) + passo.x / 2.0
		while x < minf(b.end.x, x1):
			var cel := Rect2(Vector2(x, y) - passo / 2.0, passo)
			var tem := false
			for r: Rect2 in solidos:
				if r.intersects(cel):
					tem = true
					break
			if tem:
				p.global_position = Vector2(x, y)
				game.cam.position = Vector2(x, y)
				game.cam.reset_smoothing()
				for i in 8:
					await process_frame
					game.cam.position = Vector2(x, y)
				game.cam.reset_smoothing()
				await process_frame
				await process_frame
				var img := root.get_viewport().get_texture().get_image()
				img.save_png("%s/%s_%03d_%d_%d.png" % [dir, lid, n, int(x), int(y)])
				n += 1
			x += passo.x
		y += passo.y
	print("fotos: ", n)
	quit(0)
