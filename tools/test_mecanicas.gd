extends SceneTree
## Varredura das mecânicas de movimento de todas as formas numa bancada montada no corredor da Câmara Central.
## uso: godot --headless --audio-driver Dummy --path . --script res://tools/test_mecanicas.gd -- level=camara arpao at=999
## Mede e confere, por forma (Humano, Autômato, Yeti, Lince e Espectro): altura do pulo, tempo até a velocidade de corrida, tempo para virar no ar, pulo curto
## (soltar cedo), perdão de quina no teto e perdão de beira de degrau. No Lince: pulo duplo, pulo na parede com o
## pulo apertado um instante antes, pulo duplo de volta depois da parede e subida de chaminé alternando as paredes.

var game
var fails := 0
var blocos: Array = []


func _initialize() -> void:
	_run.call_deferred()


func _check(ok: bool, what: String) -> void:
	print(("ok   " if ok else "FAIL ") + what)
	if not ok:
		fails += 1


func _wait(s: float) -> void:
	await create_timer(s, false).timeout


func _frames(n: int) -> void:
	for i in n:
		await physics_frame


func _release_all() -> void:
	for a in ["left", "right", "up", "down", "jump", "dash", "hook", "interact", "attack", "special"]:
		Input.action_release(a)


func _p() -> Player:
	return game.player


func _place(pos: Vector2, facing := 1) -> void:
	_release_all()
	var p := _p()
	p.global_position = pos
	p.velocity = Vector2.ZERO
	p.facing = facing
	p.inv = 99.0
	p.knock_t = 0.0
	await _frames(20)


func _bloco(r: Rect2) -> void:
	var sb := StaticBody2D.new()
	sb.collision_layer = 1
	var cs := CollisionShape2D.new()
	var sh := RectangleShape2D.new()
	sh.size = r.size
	cs.shape = sh
	cs.position = r.get_center()
	sb.add_child(cs)
	game.level.add_child(sb)
	blocos.append(sb)


func _meia_largura() -> float:
	for c in _p().get_children():
		if c is CollisionShape2D and c.shape is RectangleShape2D:
			return (c.shape as RectangleShape2D).size.x / 2.0
	return 15.0


func _forma(f: String) -> void:
	await _place(Vector2(200, -2))
	if _p().form != f:
		game.trocar_forma(f, true)
		await _frames(10)


## Altura do pulo parado (segurando) e do pulo curto (soltando em 3 quadros).
func _alturas() -> Array:
	await _place(Vector2(200, -2))
	var y0 := _p().global_position.y
	Input.action_press("jump")
	var top := y0
	for i in 70:
		await physics_frame
		top = minf(top, _p().global_position.y)
	Input.action_release("jump")
	await _frames(40)
	await _place(Vector2(200, -2))
	Input.action_press("jump")
	await _frames(3)
	Input.action_release("jump")
	var top2 := y0
	for i in 50:
		await physics_frame
		top2 = minf(top2, _p().global_position.y)
	await _frames(30)
	return [y0 - top, y0 - top2]


func _run() -> void:
	game = load("res://main.tscn").instantiate()
	root.add_child(game)
	await _wait(0.6)
	_check(game.level != null and game.level.id == "camara", "bancada no corredor da Câmara")
	# quina: bloco com a face de baixo em y −120; beira: degrau montado por forma; chaminé do Lince
	_bloco(Rect2(400, -150, 160, 30))
	_bloco(Rect2(1250, -380, 40, 380))
	_bloco(Rect2(1430, -380, 40, 380))
	await _frames(5)
	print("forma      pulo  curto  corrida  virar_ar")
	for f in ["human", "automato", "yeti", "lince", "espectro"]:
		await _forma(f)
		_check(_p().form == f, "forma %s" % f)
		var hw := _meia_largura()
		var h: Array = await _alturas()
		# tempo até a velocidade de corrida e para virar no ar
		await _place(Vector2(200, -2))
		Input.action_press("right")
		var tc := 0.0
		while tc < 1.0 and _p().velocity.x < _p().run_speed * 0.95:
			await physics_frame
			tc += 1.0 / 60.0
		await _frames(10)
		Input.action_press("jump")
		await _frames(4)
		Input.action_release("right")
		Input.action_press("left")
		var tv := 0.0
		while tv < 1.5 and _p().velocity.x > -_p().run_speed * 0.5:
			await physics_frame
			tv += 1.0 / 60.0
		_release_all()
		await _frames(40)
		print("%-9s %5.0f  %5.0f  %6.2fs  %6.2fs" % [f, h[0], h[1], tc, tv])
		_check(h[0] > 120.0 and h[0] < 185.0, "%s: pulo inteiro de %.0f px" % [f, h[0]])
		_check(h[1] < h[0] * 0.6, "%s: soltar cedo dá pulo curto (%.0f px)" % [f, h[1]])
		_check(tc < (0.25 if f != "yeti" else 0.35), "%s: chega à velocidade de corrida em %.2f s" % [f, tc])
		_check(tv < (0.25 if f != "yeti" else 0.75), "%s: vira no ar em %.2f s" % [f, tv])
		# quina: a borda direita do corpo pega 6 px da face de baixo do bloco; pulando reto, passa pelo lado
		await _place(Vector2(400.0 - hw + 6.0, -2))
		Input.action_press("jump")
		var topo := 0.0
		for i in 60:
			await physics_frame
			topo = minf(topo, _p().global_position.y)
		Input.action_release("jump")
		await _frames(40)
		_check(topo < -130.0, "%s: perdão de quina no teto (pés em %.0f)" % [f, topo])
		# beira: degrau 6 px mais alto que o pulo; pulando na direção dele, sobe
		var alto: float = h[0] + 6.0
		var deg := Rect2(800, -alto, 200, alto)
		_bloco(deg)
		await _frames(3)
		var rise: float = _p().jump_v / _p().grav
		var x_pulo: float = 800.0 - hw - _p().run_speed * rise * 0.95
		await _place(Vector2(x_pulo - 120.0, -2))
		Input.action_press("right")
		while _p().global_position.x < x_pulo:
			await physics_frame
		Input.action_press("jump")
		await _frames(50)
		_release_all()
		await _frames(30)
		if f == "yeti":
			# o Yeti não sobe beiradas (Nivária usa degraus um pouco acima do pulo dele como barreira)
			_check(_p().global_position.y > -alto + 20.0, "%s: sem perdão de beira, o degrau segura (%s)" % [f, _p().global_position.round()])
		else:
			_check(_p().is_on_floor() and absf(_p().global_position.y + alto) < 3.0, "%s: perdão de beira no degrau (%s)" % [f, _p().global_position.round()])
		var b: StaticBody2D = blocos.pop_back()
		b.queue_free()
		await _frames(3)
	# --- Lince: pulo duplo, pulo na parede com o pulo apertado antes, pulo duplo de volta, chaminé
	await _forma("lince")
	await _place(Vector2(200, -2))
	Input.action_press("jump")
	await _frames(25)
	Input.action_release("jump")
	await _frames(2)
	var aj := _p().air_jumps
	Input.action_press("jump")
	await _frames(3)
	_check(aj == 1 and _p().air_jumps == 0 and _p().velocity.y < -500.0, "Lince: pulo duplo no ar")
	_release_all()
	await _frames(60)
	# chaminé: parte do chão, vai para a parede da direita e aperta o pulo 3 quadros antes de encostar
	await _place(Vector2(1340, -2))
	Input.action_press("right")
	Input.action_press("jump")
	await _frames(12)
	Input.action_release("jump")
	var hw2 := _meia_largura()
	while _p().global_position.x + hw2 < 1430.0 - 3.0 * _p().velocity.x / 60.0 and not _p().is_on_floor():
		await physics_frame
	Input.action_press("jump")
	var antes := _p().air_jumps
	await _frames(8)
	Input.action_release("jump")
	_check(_p().velocity.x < -100.0 and _p().air_jumps == 1, "Lince: o pulo apertado antes de encostar vira pulo na parede e guarda o duplo (vx %.0f, duplos %d → %d)" % [_p().velocity.x, antes, _p().air_jumps])
	_release_all()
	await _frames(60)
	# chaminé alternando as paredes: aperta para a parede seguinte e pula ao encostar
	await _place(Vector2(1340, -2))
	var lado := 1
	var t := 0.0
	Input.action_press("right")
	Input.action_press("jump")
	await _frames(10)
	Input.action_release("jump")
	while t < 4.0 and _p().global_position.y > -330.0:
		if _p().wall_dir == lado:
			Input.action_release("right" if lado > 0 else "left")
			lado = -lado
			Input.action_press("right" if lado > 0 else "left")
			Input.action_press("jump")
			await _frames(10)
			Input.action_release("jump")
		await physics_frame
		t += 1.0 / 60.0
	_release_all()
	_check(_p().global_position.y <= -330.0, "Lince: sobe a chaminé alternando as paredes em %.1f s (y %.0f)" % [t, _p().global_position.y])
	print("FALHAS: %d" % fails)
	quit(1 if fails > 0 else 0)
