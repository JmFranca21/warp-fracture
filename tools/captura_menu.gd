extends SceneTree
## Captura 1280 × 720 da tela inicial (logo do caderno + menu).
## uso: xvfb-run -a -s "-screen 0 1280x720x24" godot --rendering-driver opengl3 --path . \
##        --script res://tools/captura_menu.gd -- out=/pasta/arquivo.png
func _initialize() -> void:
	_run.call_deferred()
func _run() -> void:
	var out := "/tmp/menu.png"
	for a in OS.get_cmdline_user_args():
		if a.begins_with("out="):
			out = a.substr(4)
	var game = load("res://main.tscn").instantiate()
	root.add_child(game)
	for i in 40:
		await process_frame
	root.get_viewport().get_texture().get_image().save_png(out)
	quit(0)
