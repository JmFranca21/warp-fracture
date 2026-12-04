extends SceneTree
## Capturas 1280 × 720 de Umbra para conferência: seletor do Arco com os quatro destinos, calibração
## invertida, menu com a Prévia e pontos da fase (o Espectro em pé e invertido).
## uso: xvfb-run -a -s "-screen 0 1280x720x24" godot --rendering-driver opengl3 --path . \
##        --script res://tools/captura_umbra.gd -- dir=/pasta
var game
var dir := "/tmp"


func _initialize() -> void:
	_run.call_deferred()


func _shot(nome: String) -> void:
	for i in 6:
		await process_frame
	root.get_viewport().get_texture().get_image().save_png(dir + "/" + nome + ".png")


func _run() -> void:
	for a in OS.get_cmdline_user_args():
		if a.begins_with("dir="):
			dir = a.substr(4)
	game = load("res://main.tscn").instantiate()
	root.add_child(game)
	for i in 30:
		await physics_frame
	await _shot("umbra_menu")
	game.auto = {"at": "1e12"}
	game._reset_progress()
	game.menu.visible = false
	game.hud.visible = true
	game.load_level("umbra", Vector2(820, 690), false)
	for i in 30:
		await physics_frame
	game.dest_select.open([{"id": "verdamia", "nome": "Verdâmia", "status": "estável"},
		{"id": "deserto", "nome": "Deserto de Ferrugem", "status": "calibrado"},
		{"id": "nivaria", "nome": "Nivária", "status": "calibrado"},
		{"id": "umbra", "nome": "Umbra", "status": "sinal invertido · calibração necessária"}], 3)
	await _shot("umbra_destino")
	game.dest_select.active = false
	game.dest_select.visible = false
	game.calib.open("umbra")
	game.calib.sel = 2
	await _shot("umbra_calibracao")
	game.calib.active = false
	game.calib.visible = false
	for spot in [["umbra_lampada", Vector2(700, 690), 1.0], ["umbra_teto", Vector2(1300, 690), -1.0],
			["umbra_olho", Vector2(3560, 690), -1.0], ["umbra_ponte", Vector2(4560, 690), 1.0],
			["umbra_espelho", Vector2(5700, 690), 1.0], ["umbra_rasgos", Vector2(6560, 690), 1.0],
			["umbra_salao", Vector2(7700, 690), -1.0], ["umbra_instante", Vector2(9250, 300), 1.0],
			["umbra_ponteiro", Vector2(10400, -130), 1.0], ["umbra_contagem", Vector2(12900, -130), 1.0],
			["umbra_coracao", Vector2(14560, -130), 1.0], ["umbra_corredor", Vector2(15560, -130), 1.0]]:
		var p: Player = game.player
		if p.spec.gs < 0.0:
			p.spec.reset_gravity()
		p.global_position = spot[1]
		p.velocity = Vector2.ZERO
		p.inv = 99.0
		if spot[2] < 0.0:
			for i in 10:
				await physics_frame
			p.spec.invert()
		for i in (120 if spot[0] == "umbra_salao" else 70):
			await physics_frame
		game.cam.position = game._cam_target()
		game.cam.rotation = p.spec.cam_angle()
		game.cam.reset_smoothing()
		await _shot(spot[0])
	quit(0)
