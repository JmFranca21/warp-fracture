extends SceneTree
## Mede a nitidez dos assets de uma fase: quantos pixels da imagem cada sprite usa por unidade do mundo.
## uso: godot --headless --path . --script res://tools/medir_nitidez.gd -- level=deserto
## Saída: uma linha por textura (a menor densidade em que ela aparece) e o resumo da fase.
## Com a câmera em 1.1 e a janela em 1080p, a tela mostra 1,65 px por unidade: abaixo disso a imagem é esticada.

const TELA := 1.65


func _initialize() -> void:
	_run.call_deferred()


func _run() -> void:
	var game = load("res://main.tscn").instantiate()
	root.add_child(game)
	await create_timer(1.0, false).timeout
	var vistos := {}
	for n in _todos(game.level):
		var tex: Texture2D = null
		var tam := Vector2.ZERO
		if n is Sprite2D and n.texture != null and n.visible:
			tex = n.texture
			var fr: Vector2 = n.region_rect.size if n.region_enabled else tex.get_size() / Vector2(n.hframes, n.vframes)
			tam = fr * n.global_scale.abs()
			tam = Vector2(tam.x / fr.x, tam.y / fr.y)
		elif n is AnimatedSprite2D and n.sprite_frames != null and n.visible:
			tex = n.sprite_frames.get_frame_texture(n.animation, 0)
			tam = n.global_scale.abs()
		elif n is VerdBg and n.tex != null and n.visible:
			tex = n.tex
			tam = Vector2.ONE * n.img_scale
		elif n is TextureRect and n.texture != null and n.visible:
			tex = n.texture
			tam = n.size * n.get_global_transform().get_scale().abs() / tex.get_size()
		if tex == null or tam.x <= 0.0 or tex.resource_path == "" or tex.get_width() < 48:
			continue
		var d := 1.0 / maxf(tam.x, tam.y)      # pixels da imagem por unidade do mundo
		var k := tex.resource_path
		if not vistos.has(k) or d < vistos[k][0]:
			vistos[k] = [d, tex.get_size(), String(n.get_path()).get_file()]
	var lista := vistos.keys()
	lista.sort_custom(func(a, b): return vistos[a][0] < vistos[b][0])
	var soma := 0.0
	for k in lista:
		var v: Array = vistos[k]
		soma += minf(v[0] / TELA, 1.0)
		print("NIT %.2f  %s  %s  %s" % [v[0] / TELA, k.replace("res://assets/", ""), v[1], v[2]])
	print("RESUMO %s: %d texturas, nota media %.2f" % [game.level.id, lista.size(), soma / maxi(1, lista.size())])
	quit()


func _todos(n: Node) -> Array:
	var out := [n]
	for c in n.get_children():
		out.append_array(_todos(c))
	return out
