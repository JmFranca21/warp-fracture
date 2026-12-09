extends SceneTree
## Captura 1280 × 720 da tela "Arco de Dobra · Destino" com os três destinos (Nivária selecionada).
## uso: xvfb-run -a -s "-screen 0 1280x720x24" godot --rendering-driver opengl3 --path . \
##        --script res://tools/captura_destino.gd -- out=/pasta/arquivo.png
func _initialize() -> void:
	_run.call_deferred()
func _run() -> void:
	var out := "/tmp/destino.png"
	for a in OS.get_cmdline_user_args():
		if a.begins_with("out="):
			out = a.substr(4)
	var game = load("res://main.tscn").instantiate()
	root.add_child(game)
	game.auto = {"at": "1e12"}
	for i in 4:
		await physics_frame
	game._reset_progress()
	game.menu.visible = false
	game.load_level("deserto", LevelData.get_level("deserto")["spawn"], false)
	for i in 20:
		await physics_frame
	game.dest_select.open([{"id": "verdamia", "nome": "Verdâmia", "status": "estável"},
		{"id": "deserto", "nome": "Deserto de Ferrugem", "status": "calibrado"},
		{"id": "nivaria", "nome": "Nivária", "status": "sinal frio · calibração necessária"}], 2)
	for i in 6:
		await process_frame
	root.get_viewport().get_texture().get_image().save_png(out)
	quit(0)
