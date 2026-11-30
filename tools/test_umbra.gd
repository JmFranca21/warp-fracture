extends SceneTree
## Umbra (Fase 4), Zona A e começo da Zona B, jogada por input real (ações de teclado).
## uso: godot --headless --audio-driver Dummy --path . --script res://tools/test_umbra.gd -- level=umbra at=999
## Cobre: física do Espectro (pulo ≈170 px, planar), Exposição sob a Lâmpada e o dano, Toque Drenante apagando a
## Lâmpada, Inversão atravessando o vão A2 pelo teto, Membrana (bloqueia andando, passa com o Atravessar), rota do
## Núcleo 1 pelo beiral, Sombras Imitadoras desfeitas pela luz, Olho Farol drenado pelo teto, Ponte de Sombra
## (buraco do Farol e Eclipse), queda no vazio, Lanterna Negra, destino Umbra no Arco e a Prévia do menu.

var game
var fails := 0


func _initialize() -> void:
	_run.call_deferred()


func _check(ok: bool, what: String) -> void:
	print(("ok   " if ok else "FAIL ") + what)
	if not ok:
		fails += 1


func _wait(s: float) -> void:
	await create_timer(s, false).timeout


func _tap(a: String, hold := 0.08) -> void:
	Input.action_press(a)
	await _wait(hold)
	Input.action_release(a)


func _release_all() -> void:
	for a in ["left", "right", "jump", "dash", "hook", "down", "interact", "attack", "special"]:
		Input.action_release(a)


func _p() -> Player:
	return game.player


func _place(pos: Vector2, facing := 1) -> void:
	_release_all()
	var p := _p()
	if p.spec.gs < 0.0:
		p.spec.reset_gravity()
	p.global_position = pos
	p.velocity = Vector2.ZERO
	p.facing = facing
	p.exposure = 0.0
	p.inv = 0.0
	p.knock_t = 0.0
	await _wait(0.4)


## Segura a direção até x passar de alvo (ou o tempo acabar).
func _walk_to(x: float, limit := 6.0) -> void:
	var p := _p()
	var dir := "right" if x > p.global_position.x else "left"
	Input.action_press(dir)
	var t := 0.0
	while t < limit and is_instance_valid(_p()) and (_p().global_position.x - x) * (1.0 if dir == "right" else -1.0) < 0.0:
		await physics_frame
		t += 1.0 / 60.0
	Input.action_release(dir)


func _run() -> void:
	game = load("res://main.tscn").instantiate()
	root.add_child(game)
	await _wait(0.6)
	_check(game.level != null and game.level.id == "umbra", "Umbra carrega")
	_check(_p().form == "espectro" and _p().spec != null, "Daymon é o Espectro")
	_check(game.level.umbra != null and game.level.umbra.luzes.size() >= 5, "luzes de Umbra montadas (%d)" % game.level.umbra.luzes.size())

	# --- física: pulo e planar
	await _place(Vector2(200, 690))
	var y0 := _p().global_position.y
	Input.action_press("jump")
	var top := y0
	for i in 60:
		await physics_frame
		top = minf(top, _p().global_position.y)
	var vmax := 0.0
	for i in 40:
		await physics_frame
		if not _p().is_on_floor():
			vmax = maxf(vmax, _p().velocity.y)
	Input.action_release("jump")
	_check(absf((y0 - top) - 170.0) < 20.0, "pulo do Espectro ≈170 px (%.0f)" % (y0 - top))
	_check(vmax <= 215.0, "segurando o pulo, plana (queda máx. %.0f px/s)" % vmax)
	await _wait(0.6)

	# --- Exposição: parado sob a Lâmpada de A1 leva dano em ~1,2 s
	await _place(Vector2(760, 690))
	var hp0 := _p().hp
	await _wait(1.6)
	_check(_p().hp == hp0 - 1, "a luz da Lâmpada tira 1 de Integridade (hp %d → %d)" % [hp0, _p().hp])
	# --- Toque Drenante apaga a Lâmpada e dá energia
	await _place(Vector2(780, 690))
	_p().energy = 0.0
	var lamp: UmLampada = game.level.umbra.luzes[0]
	await _tap("attack")
	await _wait(0.2)
	_check(lamp.off_t > 5.0, "o Toque Drenante apaga a Lâmpada (off_t %.1f)" % lamp.off_t)
	_check(_p().energy > 10.0, "drenar a Lâmpada dá energia (%.0f)" % _p().energy)
	await _wait(0.8)
	_check(_p().exposure < 0.05, "com a Lâmpada apagada, a Exposição esvazia")

	# --- Inversão: atravessa o vão A2 pelo teto e desce na I2
	await _place(Vector2(1010, 690))
	await _tap("special")
	await _wait(0.9)
	_check(_p().spec.gs < 0.0 and _p().is_on_floor() and absf(_p().global_position.y - 240.0) < 4.0,
		"Inversão: pousa no teto do vão (pés em y %.0f)" % _p().global_position.y)
	await _walk_to(1790.0)
	await _wait(0.1)
	await _tap("special")
	await _wait(1.0)
	_check(_p().spec.gs > 0.0 and _p().is_on_floor() and absf(_p().global_position.y - 700.0) < 4.0 and _p().global_position.x > 1780.0,
		"Inversão de volta: desce na I2 depois do vão (%s)" % _p().global_position.round())

	# --- Membrana: bloqueia andando e passa com o Atravessar
	await _place(Vector2(1880, 690))
	await _walk_to(2100.0, 1.2)
	_check(_p().global_position.x < 1960.0, "a Membrana bloqueia andando (x %.0f)" % _p().global_position.x)
	await _tap("dash")
	await _wait(0.5)
	_check(_p().global_position.x > 1990.0, "o Atravessar passa pela Membrana (x %.0f)" % _p().global_position.x)

	# --- Núcleo 1: por baixo do beiral, pelo teto de cima e de volta ao beiral; Atravessar até o Núcleo
	await _place(Vector2(2420, 690))
	await _tap("special")
	await _wait(0.8)
	_check(absf(_p().global_position.y - 436.0) < 4.0, "Núcleo: invertido, pousa embaixo do beiral (y %.0f)" % _p().global_position.y)
	await _walk_to(2540.0)
	await _wait(0.9)
	_check(absf(_p().global_position.y - 110.0) < 4.0, "passando do beiral, cai para cima até o teto (y %.0f)" % _p().global_position.y)
	await _walk_to(2330.0)
	await _tap("special")
	await _wait(0.9)
	_check(_p().spec.gs > 0.0 and absf(_p().global_position.y - 400.0) < 4.0, "desce em cima do beiral (y %.0f)" % _p().global_position.y)
	_p().facing = -1
	Input.action_press("left")
	await _wait(0.05)
	Input.action_release("left")
	await _tap("dash")
	await _wait(0.6)
	_check(game.collected.has("um_nucleo1"), "Núcleo 1 recolhido do outro lado da Membrana")

	# --- Sombras Imitadoras: seguem o jogador e se desfazem na luz da Lâmpada de A4
	var sombras := func() -> int:
		var n := 0
		for e in get_nodes_in_group("enemies"):
			if e is UmSombra and e.global_position.x < 4000.0:
				n += 1
		return n
	_check(sombras.call() == 2, "duas Sombras Imitadoras na Margem")
	await _place(Vector2(2300, 690))
	_p().inv = 60.0
	await _walk_to(3230.0, 8.0)     # para antes do Registro (ler abre o painel e pausa o jogo)
	await _wait(2.2)
	_check(sombras.call() == 0, "as Sombras vieram atrás e se desfizeram na luz (%d restam)" % sombras.call())

	# --- Lanterna Negra
	await _place(Vector2(3390, 690))
	await _wait(0.2)
	if game.interact_target != null:
		await _tap("interact")
	await _wait(0.3)
	_check(game.checkpoint_level == "umbra" and absf(game.checkpoint_pos.x - 3390.0) < 2.0, "a Lanterna Negra salva o ponto de retorno")

	# --- Olho Farol: drenado pelo teto (fora do cone)
	var olho: UmOlho = null
	for e in get_nodes_in_group("enemies"):
		if e is UmOlho and e.home.x < 4000.0:
			olho = e
	await _place(Vector2(3530, 690))
	_p().inv = 60.0
	await _tap("special")
	await _wait(0.8)
	await _walk_to(3600.0)
	await _wait(0.2)
	await _tap("attack")
	await _wait(0.4)
	await _tap("attack")
	await _wait(0.4)
	_check(not is_instance_valid(olho) or olho.dead, "Olho Farol drenado pelo teto em 2 toques")

	# --- Ponte de Sombra: o feixe abre buracos; o Eclipse fecha
	var ponte: UmPonte = null
	for c in game.level.get_children():
		if c is UmPonte:
			ponte = c
	var abriu := false
	for i in 480:
		await physics_frame
		if ponte.solid.has(false):
			abriu = true
			break
	_check(abriu, "o feixe do Farol abre um buraco na Ponte de Sombra")
	await _place(Vector2(4830, 690))
	_p().energy = 99.0
	await _tap("hook")
	await _wait(0.2)
	var fechada := true
	for i in 120:
		await physics_frame
		for k in ponte.shapes.size():
			if ponte.cell_top(k).distance_to(game.level.umbra.eclipse_c) < 330.0 and not ponte.solid[k]:
				fechada = false
	_check(fechada and _p().energy < 70.0, "Eclipse: a Ponte fica inteira em volta dele por 4 s")

	# --- Espelho de Fase: a Porta não abre sozinha; a gravação segura a Placa e o Espectro passa
	for e in get_nodes_in_group("enemies"):
		if e is UmSombra:
			e.queue_free()         # a Sombra do corredor não entra nesta parte do teste
	_p().hp = _p().max_hp
	await _place(Vector2(6150, 690))
	await _walk_to(6400.0, 1.2)
	_check(_p().global_position.x < 6290.0, "a Porta fechada bloqueia (x %.0f)" % _p().global_position.x)
	await _place(Vector2(5560, 690))
	await _wait(0.2)
	_check(game.interact_target is UmEspelho, "o Espelho de Fase oferece gravar")
	await _tap("interact")
	_p().inv = 60.0
	await _walk_to(5822.0, 3.0)
	await _wait(5.0)
	var eco_ok := false
	for e in get_nodes_in_group("um_corpo"):
		eco_ok = true
	_check(eco_ok, "depois de 5 s, a Sombra Gravada repete o percurso")
	await _walk_to(6420.0, 6.0)
	_check(_p().global_position.x > 6345.0, "com a gravação na Placa, a Porta abre e o Espectro passa (x %.0f)" % _p().global_position.x)

	# --- Rasga-Vão: desvia do bote e drena o corpo preso (3 toques)
	var rasga: UmRasga = null
	for e in get_nodes_in_group("enemies"):
		if e is UmRasga and e.dir == Vector2.UP and e.global_position.x < 7000.0:
			rasga = e
	await _place(Vector2(6560, 690))
	_p().inv = 0.0
	var hp2 := _p().hp
	_p().global_position = Vector2(6700, 690)
	await _wait(0.1)
	await _walk_to(6645.0, 1.0)
	await _wait(0.7)
	_check(rasga.estado == "presa" and _p().hp == hp2, "o Rasgo avisa, o bote erra quem saiu da linha (estado %s)" % rasga.estado)
	_p().facing = 1
	for k in 3:
		await _tap("attack")
		await _wait(0.32)
	_check(not is_instance_valid(rasga) or rasga.dead, "Rasga-Vão drenado enquanto preso")

	# --- Salão Torto: Correntes laterais, câmera girando, Núcleo 2 e a saída no alto
	await _place(Vector2(7700, 690))
	_p().inv = 60.0
	await _tap("special")
	await _wait(1.6)
	_check(_p().spec.z == Vector2.LEFT and _p().is_on_floor() and absf(_p().global_position.x - 7300.0) < 4.0,
		"Corrente: invertendo, sobe até a zona e cai na parede esquerda (%s)" % _p().global_position.round())
	_check(absf(wrapf(game.cam.rotation - PI / 2.0, -PI, PI)) < 0.2, "a câmera gira 90° com a Corrente (%.2f)" % game.cam.rotation)
	Input.action_press("left")
	var tt := 0.0
	while tt < 3.0 and _p().global_position.y > 160.0:
		await physics_frame
		tt += 1.0 / 60.0
	Input.action_release("left")
	await _tap("special")
	await _wait(1.6)
	_check(game.collected.has("um_nucleo2") and absf(_p().global_position.x - 8200.0) < 4.0, "invertendo na Corrente, cruza o salão e pega o Núcleo 2 (%s)" % _p().global_position.round())
	Input.action_press("left")
	tt = 0.0
	while tt < 4.0 and _p().spec.z != Vector2.DOWN:
		await physics_frame
		tt += 1.0 / 60.0
	Input.action_release("left")
	await _wait(1.0)
	_check(_p().spec.z == Vector2.DOWN and _p().is_on_floor() and absf(_p().global_position.y + 80.0) < 4.0 and _p().global_position.x > 8200.0,
		"sobe pela parede, passa a Corrente de cima (tela meia volta, mesma direção) e sai no alto (%s)" % _p().global_position.round())

	# --- O Instante, C1: o Relógio monta a escada de destroços
	var salas := {}
	for c in game.level.get_children():
		if c is UmInstante:
			salas[c.rid] = c
	_check(salas.size() == 4, "quatro salas do Instante")
	_p().hp = _p().max_hp
	await _place(Vector2(9150, 290))
	await _wait(0.2)
	_check(game.interact_target is UmRelogio, "o Relógio do Instante oferece o tempo")
	await _tap("interact")
	Input.action_press("left")
	var tt2 := 0.0
	while tt2 < 3.0 and salas["c1"].t > 0.4:
		await physics_frame
		tt2 += 1.0 / 60.0
	Input.action_release("left")
	await _tap("jump")
	await _wait(0.3)
	_check(absf(salas["c1"].t - 0.4) < 0.03 and not _p().controls_locked, "A / D voltam o tempo da sala (t %.2f) e o pulo sai do Relógio" % salas["c1"].t)
	# sobe a escada pulando de degrau em degrau (solta a direção sobre o centro de cada um)
	await _place(Vector2(9300, 290))
	_p().inv = 60.0
	for alvo in [9435.0, 9565.0, 9695.0, 9850.0]:
		Input.action_press("right")
		Input.action_press("jump")
		var tt3 := 0.0
		while tt3 < 1.5 and _p().global_position.x < alvo:
			if _p().velocity.y > 0.0:
				Input.action_release("jump")
			await physics_frame
			tt3 += 1.0 / 60.0
		Input.action_release("right")
		Input.action_release("jump")
		tt3 = 0.0
		while tt3 < 1.5 and not _p().is_on_floor():
			await physics_frame
			tt3 += 1.0 / 60.0
		await _wait(0.1)
	_release_all()
	_check(_p().global_position.x > 9770.0 and absf(_p().global_position.y + 120.0) < 4.0, "sobe a escada de destroços até o beiral (%s)" % _p().global_position.round())

	# --- C2: o Ponteiro; a bancada leva o Espectro pelo vão voltando o tempo
	await _place(Vector2(9900, -130))
	await _wait(0.2)
	if game.interact_target is UmPonteiro:
		await _tap("interact")
	await _wait(0.3)
	_check(game.events.has("um_ponteiro"), "pega o Ponteiro do Relógio")
	await _place(Vector2(10040, -130))
	Input.action_press("interact")
	await _wait(2.0)
	await _walk_to(10760.0, 1.5)      # ainda segurando E: soltar antes faz a bancada voltar e abrir o vão
	Input.action_release("interact")
	await _wait(0.3)
	_check(_p().global_position.x > 10700.0 and absf(_p().global_position.y + 120.0) < 4.0, "segurando E, a bancada volta no tempo e atravessa o vão (%s)" % _p().global_position.round())

	# --- C3: a laje sobe voltando o tempo até o Registro (as memórias aparecem)
	for pk in game.level.objects.get_children():
		if pk is Pickup and pk.pid == "log_15":
			pk.queue_free()            # ler o Registro abre o painel e pausa o jogo
	await _wait(2.5)
	await _place(Vector2(11300, -180))
	await _wait(0.2)
	Input.action_press("interact")
	await _wait(1.6)
	var y_alto := _p().global_position.y
	_check(y_alto < -380.0 and salas["c2"].t < 0.45, "a laje leva o Espectro até a altura do Registro (y %.0f)" % y_alto)
	Input.action_release("interact")

	# --- C4: a lâmpada do passado desfaz as Sombras; o monitor sobe até o Núcleo 3
	var sombras_c4 := func() -> int:
		var n := 0
		for e in get_nodes_in_group("enemies"):
			if e is UmSombra and e.global_position.x > 11500.0:
				n += 1
		return n
	_p().hp = _p().max_hp
	await _place(Vector2(11640, -130))
	_p().inv = 60.0
	Input.action_press("interact")
	Input.action_press("right")
	await _wait(0.3)
	Input.action_release("right")
	tt2 = 0.0
	while tt2 < 3.0:
		Input.action_press("right")
		await _wait(0.1)
		Input.action_release("right")
		await _wait(0.12)
		tt2 += 0.22
	await _walk_to(12150.0, 2.0)
	await _wait(1.2)
	_check(sombras_c4.call() == 0, "voltando o tempo, a lâmpada do passado acende e desfaz as Sombras (%d)" % sombras_c4.call())
	_check(salas["c4"].t < 0.05, "o monitor desceu (t %.2f)" % salas["c4"].t)
	await _place(Vector2(12236, -240))
	Input.action_release("interact")
	await _wait(2.4)
	_check(game.collected.has("um_nucleo3"), "soltando o E, o monitor sobe e o Espectro pega o Núcleo 3")

	# --- C5: a Contagem; a laje vem, o Espectro sobe nela e volta o tempo até a máquina
	for pk in game.level.objects.get_children():
		if pk is Pickup and pk.pid == "log_16":
			pk.queue_free()
	_p().hp = _p().max_hp
	await _place(Vector2(12385, -130))
	_p().inv = 0.0
	var laje: UmDestroco = salas["c5"].destrocos[0]
	tt2 = 0.0
	while tt2 < 12.0 and not (salas["c5"].t > 0.84 and salas["c5"].t < 0.87):
		await physics_frame
		tt2 += 1.0 / 60.0
	var hp5 := _p().hp
	Input.action_press("right")
	Input.action_press("jump")
	await _wait(0.2)
	Input.action_release("jump")
	Input.action_release("right")
	var tt4 := 0.0
	while tt4 < 0.8 and not _p().is_on_floor():
		await physics_frame
		tt4 += 1.0 / 60.0
	var subiu := absf(_p().global_position.y - laje.position.y) < 6.0
	Input.action_press("interact")
	await _wait(1.2)
	Input.action_release("interact")
	await _walk_to(13700.0, 1.5)
	await _wait(0.4)
	_check(subiu and _p().global_position.x > 13620.0 and _p().hp == hp5,
		"pula na laje e volta o tempo: chega à máquina sem levar o clarão (%s, hp %d)" % [_p().global_position.round(), _p().hp])

	# --- Coração: a sombra se solta, o Eco foge com o fragmento; três alcances e o fragmento é do Daymon
	var eco: UmEcoFuga = game.level.umbra.eco
	_p().hp = _p().max_hp
	await _place(Vector2(14650, -130))
	_p().inv = 99.0
	await _walk_to(14760.0, 1.0)
	await _wait(0.3)
	_check(eco.estado == "cena" and _p().controls_locked, "tocando o fragmento, a sombra se solta e vira o Eco")
	await _wait(2.8)
	_check(eco.estado == "foge" and game.level.umbra.frag_roubado and not _p().controls_locked, "o Eco foge com o fragmento")
	var tc := 0.0
	var membranas_ok := 0
	Input.action_press("right")
	while tc < 40.0 and not game.frags.has("umbra"):
		await physics_frame
		tc += 1.0 / 60.0
		var p := _p()
		if not is_instance_valid(p):
			continue
		p.inv = 99.0
		for mm in game.level.umbra.membranas_eco:
			var m: UmMembrana = mm[1]
			if not m.oculta and absf(p.global_position.x + 30.0 - m.rect.position.x) < 12.0 and p.dash_t <= 0.0 and p.dash_cd <= 0.0:
				Input.action_press("dash")
				membranas_ok += 1
		if Input.is_action_pressed("dash") and p.dash_t > 0.0:
			Input.action_release("dash")
		if eco.estado == "abre" and absf(eco.global_position.x - p.global_position.x) < 80.0:
			Input.action_release("right")
			if p.atk_cd <= 0.0 and p.is_on_floor():
				p.facing = 1 if eco.global_position.x > p.global_position.x else -1
				Input.action_press("attack")
				await physics_frame
				Input.action_release("attack")
		elif eco.estado != "abre" or absf(eco.global_position.x - p.global_position.x) >= 80.0:
			if not Input.is_action_pressed("right") and eco.global_position.x > p.global_position.x:
				Input.action_press("right")
	_release_all()
	_check(eco.alcances == 3 and game.frags.has("umbra"), "três alcances no Eco e o fragmento 4 é recuperado (%.1f s, alcances %d)" % [tc, eco.alcances])
	_check(membranas_ok >= 2, "o Eco fechou as Membranas e o Atravessar passou (%d)" % membranas_ok)
	await _wait(3.5)
	_check(game.level.return_rift != null, "a fenda de volta ao Hélix se abre")

	# --- vazio: cair do fim da I1 volta ao ponto seguro com 1 de dano
	await _place(Vector2(980, 690))
	await _wait(0.3)
	var hp1 := _p().hp
	await _walk_to(1100.0, 1.0)
	await _wait(2.2)
	_check(_p().hp == hp1 - 1 and _p().global_position.y < 705.0 and _p().global_position.x < 1045.0,
		"cair no vazio: 1 de dano e volta ao chão (%s)" % _p().global_position.round())

	# --- Arco de Dobra: com Nivária instalada, o destino seguinte é Umbra
	for f in ["verdamia", "deserto", "nivaria"]:
		game.frags[f] = true
		game.installed[f] = true
	game.frags.erase("umbra")
	_check(game.portal_action()["target"] == "umbra", "o Arco aponta para Umbra depois de Nivária")
	_check(Portal.glyph_tex("umbra", true) != null, "glifo provisório de Umbra")

	# --- Prévia do menu: entra em Umbra sem gravar
	var existia: bool = SaveGame.exists()
	game.show_menu()
	await _wait(0.2)
	game._on_menu("preview_umbra")
	await _wait(2.0)
	_check(game.preview and game.level != null and game.level.id == "umbra" and game.fragments == 3, "a Prévia do menu abre Umbra com 3 fragmentos")
	game.save_now()
	_check(SaveGame.exists() == existia, "a Prévia não grava o save")

	print("FALHAS: %d" % fails)
	quit(1 if fails > 0 else 0)
