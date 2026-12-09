extends SceneTree
## Umbra 2.0 (Fase 4 refeita), jogada por input real (ações de teclado), capítulo por capítulo.
## uso: godot --headless --audio-driver Dummy --path . --script res://tools/test_umbra.gd -- level=umbra at=999
## Cobre: física do Espectro (pulo ≈170 px, planar), o vão que só se cruza planando, Lanterna Negra, Inversão pelo
## teto e no ar, falas da IRIS, títulos dos capítulos e a linha de objetivo, salas seguras (a luz não fere) e a luz
## que fere fora delas, Toque Drenante, Sombra de ensaio e Sombras que se levantam atrás e se desfazem na luz,
## Membrana e Atravessar, Rasga-Vão, Eclipse e Ponte de Sombra, Farol, Olho Farol pelo teto, os três Núcleos,
## as três salas do Instante (com a barra do tempo e o Relógio sem reabrir no mesmo toque), o Coração, a queda no
## vazio, o destino Umbra no Arco e a Prévia do menu.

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


const I := 9700.0       # Umbra.DX: o Instante e o Coração vêm depois dos seis capítulos


## Anda para a direita pulando (e planando) quando chega perto de cada beirada da lista.
func _correr_pulando(ate: float, beiradas: Array, limite := 12.0) -> void:
	Input.action_press("right")
	var t := 0.0
	var k := 0
	var segura := 0
	while t < limite and is_instance_valid(_p()) and _p().global_position.x < ate:
		var x := _p().global_position.x
		if k < beiradas.size() and x > float(beiradas[k]) - 40.0 and _p().is_on_floor():
			Input.action_press("jump")
			k += 1
			segura = 30           # segura o pulo meio segundo (pulo inteiro e um pouco de planar)
		elif segura > 0:
			segura -= 1
			if segura == 0:
				Input.action_release("jump")
		await physics_frame
		t += 1.0 / 60.0
	_release_all()


func _pular() -> void:
	if game.cena != null:
		game.cena._pular()
	for k in 5:
		await physics_frame


func _usar_lanterna(x: float) -> void:
	await _place(Vector2(x, 690))
	await _wait(0.2)
	if game.interact_target != null:
		await _tap("interact")
	await _wait(0.3)


func _sombras_entre(x0: float, x1: float) -> int:
	var n := 0
	for e in get_nodes_in_group("enemies"):
		if e is UmSombra and not e.dead and e.global_position.x > x0 and e.global_position.x < x1:
			n += 1
	return n


func _run() -> void:
	game = load("res://main.tscn").instantiate()
	root.add_child(game)
	await _wait(0.6)
	_check(game.level != null and game.level.id == "umbra", "Umbra carrega")
	_check(game.cena != null and game.cena.quadro == "CC70_painel_1", "a chegada abre com o quadro C2 (CC70)")
	await _pular()
	_check(_p().form == "espectro" and _p().spec != null, "Daymon é o Espectro")
	_check(game.level.umbra != null and game.level.umbra.luzes.size() >= 10, "luzes de Umbra montadas (%d)" % game.level.umbra.luzes.size())
	# os Registros abrem um painel e pausam o jogo: fora do caminho do teste
	for pk in game.level.objects.get_children():
		if pk is Pickup and String(pk.pid).begins_with("log_"):
			pk.queue_free()
	await _wait(0.1)

	# ================= 1 · Chegada
	await _place(Vector2(200, 690))
	_check(game.events.has("um_f_chegada") and game.hud.objetivo.contains("planar"), "IRIS fala na chegada e o objetivo aparece (%s)" % game.hud.objetivo)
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
	await _wait(0.4)
	# o vão de 360 px depois dos degraus: sem planar, cai; planando, passa
	await _place(Vector2(1600, 580))
	var hpv := _p().hp
	Input.action_press("right")
	await _wait(0.25)
	await _tap("jump", 0.05)
	await _wait(0.5)
	_release_all()
	await _wait(2.5)
	_check(_p().hp == hpv - 1, "sem planar, o vão de 360 px derruba no vazio (hp %d → %d)" % [hpv, _p().hp])
	await _place(Vector2(1600, 580))
	Input.action_press("right")
	await _wait(0.25)
	Input.action_press("jump")
	var tg := 0.0
	while tg < 3.0 and not (_p().is_on_floor() and _p().global_position.x > 1700.0):
		await physics_frame
		tg += 1.0 / 60.0
	_release_all()
	_check(_p().global_position.x > 2050.0 and absf(_p().global_position.y - 700.0) < 4.0, "planando, cruza o vão (%s)" % _p().global_position.round())
	await _usar_lanterna(2300.0)
	_check(game.checkpoint_level == "umbra" and absf(game.checkpoint_pos.x - 2300.0) < 2.0, "a Lanterna Negra salva o ponto de retorno")

	# ================= 2 · Inversão
	await _place(Vector2(2900, 690))
	await _wait(0.2)
	_check(game.events.has("um_cap_1") and game.hud.title.contains("2"), "título do Capítulo 2 (%s)" % game.hud.title)
	_check(game.events.has("um_f_inversao") and game.hud.objetivo.contains("Inverta"), "IRIS ensina a Inversão (%s)" % game.hud.objetivo)
	await _tap("special")
	await _wait(0.9)
	_check(_p().spec.gs < 0.0 and _p().is_on_floor() and absf(_p().global_position.y - 380.0) < 4.0,
		"Inversão: pousa no teto (pés em y %.0f)" % _p().global_position.y)
	await _walk_to(4250.0, 6.0)
	await _tap("special")
	await _wait(1.0)
	_check(_p().spec.gs > 0.0 and _p().is_on_floor() and absf(_p().global_position.y - 700.0) < 4.0 and _p().global_position.x > 4150.0,
		"pelo teto, cruza o abismo e desce na ilha (%s)" % _p().global_position.round())
	await _tap("special")
	await _wait(0.9)
	Input.action_press("right")
	var ti := 0.0
	while ti < 3.0 and _p().global_position.x < 4905.0:
		await physics_frame
		ti += 1.0 / 60.0
	await _wait(0.08)
	await _tap("special")
	ti = 0.0
	while ti < 2.0 and not (_p().is_on_floor() and _p().spec.gs > 0.0):
		await physics_frame
		ti += 1.0 / 60.0
	_release_all()
	_check(game.collected.has("um_nucleo1"), "Núcleo 1 no fim do teto")
	_check(_p().spec.gs > 0.0 and absf(_p().global_position.y - 700.0) < 4.0 and _p().global_position.x > 5000.0,
		"sai do fim do teto e inverte no ar: cai do outro lado (%s)" % _p().global_position.round())
	await _usar_lanterna(5450.0)

	# ================= 3 · A luz
	await _place(Vector2(6150, 690))
	var hp3 := _p().hp
	await _wait(2.5)
	_check(_p().hp == hp3 and _p().exposure > 0.8, "sala segura: a luz enche a Exposição mas não fere (%.2f, hp %d)" % [_p().exposure, _p().hp])
	_check(game.hud.objetivo.contains("Toque"), "objetivo da sala da luz (%s)" % game.hud.objetivo)
	await _place(Vector2(6185, 690))
	_p().energy = 0.0
	var lamp: UmLampada = null
	for l in game.level.umbra.luzes:
		if l is UmLampada and l.global_position.distance_to(Vector2(6250, 625)) < 5.0:
			lamp = l
	await _tap("attack")
	await _wait(0.2)
	_check(lamp != null and lamp.off_t > 5.0, "o Toque Drenante apaga a Lâmpada")
	_check(_p().energy > 10.0, "drenar a Lâmpada dá energia (%.0f)" % _p().energy)
	await _wait(0.8)
	_check(_p().exposure < 0.05, "com a Lâmpada apagada, a Exposição esvazia")
	await _place(Vector2(6950, 690))
	hp3 = _p().hp
	await _wait(1.6)
	_check(_p().hp == hp3 - 1, "fora da sala segura, a luz fere (hp %d → %d)" % [hp3, _p().hp])
	await _usar_lanterna(8650.0)

	# ================= 4 · A Sombra
	_p().hp = _p().max_hp
	await _place(Vector2(8850, 690))
	var hp4 := _p().hp
	_check(game.hud.objetivo.contains("Sombra"), "objetivo da Sombra (%s)" % game.hud.objetivo)
	await _walk_to(9780.0, 6.0)
	await _wait(1.5)
	_check(_sombras_entre(8800.0, 9900.0) == 0 and _p().hp == hp4, "a Sombra de ensaio veio atrás, não feriu e se desfez na luz (hp %d)" % _p().hp)
	await _place(Vector2(9990, 690))
	hp4 = _p().hp
	await _correr_pulando(11420.0, [10700.0])
	await _wait(2.0)
	_check(_sombras_entre(9900.0, 11500.0) == 0, "as duas Sombras se levantaram atrás e se desfizeram na Lâmpada (%d restam)" % _sombras_entre(9900.0, 11500.0))
	_check(_p().hp == hp4, "sem parar, as Sombras não alcançam e a luz alta não chega a ferir (hp %d → %d)" % [hp4, _p().hp])
	await _usar_lanterna(11420.0)

	# ================= 5 · Atravessar
	await _place(Vector2(11650, 690))
	await _walk_to(12000.0, 1.2)
	_check(_p().global_position.x < 11800.0, "a Membrana bloqueia andando (x %.0f)" % _p().global_position.x)
	await _tap("dash")
	await _wait(0.5)
	_check(_p().global_position.x > 11824.0, "o Atravessar passa pela Membrana (x %.0f)" % _p().global_position.x)
	var rasga: UmRasga = null
	for e in get_nodes_in_group("enemies"):
		if e is UmRasga and e.dir == Vector2.UP and e.global_position.x < 13000.0:
			rasga = e
	await _place(Vector2(12510, 690))
	var hp5a := _p().hp
	_p().global_position = Vector2(12650, 690)
	await _wait(0.1)
	await _walk_to(12595.0, 1.0)
	await _wait(0.7)
	_check(rasga != null and rasga.estado == "presa" and _p().hp == hp5a, "o Rasgo avisa, o bote erra quem saiu da linha")
	_p().facing = 1
	for k in 3:
		await _tap("attack")
		await _wait(0.32)
	_check(not is_instance_valid(rasga) or rasga.dead, "Rasga-Vão drenado enquanto preso")
	await _place(Vector2(13080, 690))
	await _tap("dash")
	await _wait(0.5)
	_check(_p().global_position.x > 13174.0, "a segunda Membrana também cede ao Atravessar")
	await _place(Vector2(13660, 690))
	_p().inv = 60.0
	await _tap("special")
	await _wait(0.9)
	await _walk_to(13700.0, 1.0)
	await _wait(0.2)
	_check(game.collected.has("um_nucleo2"), "Núcleo 2 embaixo da rocha, invertido")
	await _usar_lanterna(13850.0)

	# ================= 6 · Os Faróis
	await _place(Vector2(14290, 690))
	_p().energy = 0.0
	_check(game.hud.objetivo.contains("Eclipse"), "objetivo do Eclipse (%s)" % game.hud.objetivo)
	await _tap("attack")
	await _wait(0.3)
	_check(_p().energy > 10.0, "a Lâmpada da sala dá energia para o Eclipse")
	var pontes := []
	for c in game.level.get_children():
		if c is UmPonte:
			pontes.append(c)
	pontes.sort_custom(func(a, b): return a.rect.position.x < b.rect.position.x)
	_check(pontes.size() == 3, "três Pontes de Sombra")
	var abriu := false
	for i in 360:
		await physics_frame
		if pontes[0].solid.has(false):
			abriu = true
			break
	_check(abriu, "o Farol da sala abre buracos na primeira Ponte")
	await _place(Vector2(14960, 690))
	_p().energy = 99.0
	await _tap("hook")
	await _walk_to(15560.0, 3.0)
	await _wait(0.2)
	_check(_p().global_position.x > 15500.0 and absf(_p().global_position.y - 700.0) < 4.0 and _p().energy < 70.0,
		"com o Eclipse, a Ponte fica inteira e o Espectro cruza (%s)" % _p().global_position.round())
	# Ponte sob o Farol que gira: espera a ponte inteira, sai andando e lança o Eclipse no meio
	await _place(Vector2(15860, 690))
	_p().energy = 99.0
	var tf := 0.0
	while tf < 9.0 and pontes[1].solid.has(false):
		await physics_frame
		tf += 1.0 / 60.0
	Input.action_press("right")
	tf = 0.0
	while tf < 5.0 and _p().global_position.x < 16860.0:
		if _p().global_position.x > 16250.0 and game.level.umbra.eclipse_t <= 0.0 and _p().energy > 50.0:
			Input.action_press("hook")
		elif Input.is_action_pressed("hook"):
			Input.action_release("hook")
		await physics_frame
		tf += 1.0 / 60.0
	_release_all()
	_check(_p().global_position.x > 16800.0 and absf(_p().global_position.y - 700.0) < 4.0, "cruza a Ponte sob o Farol que gira (%s)" % _p().global_position.round())
	var olho: UmOlho = null
	for e in get_nodes_in_group("enemies"):
		if e is UmOlho:
			olho = e
	await _place(Vector2(16960, 690))
	_p().inv = 60.0
	await _tap("special")
	await _wait(0.8)
	await _walk_to(17060.0)
	await _wait(0.2)
	for k in 3:
		if olho != null and is_instance_valid(olho) and not olho.dead:
			await _tap("attack")
			await _wait(0.4)
	_check(olho == null or not is_instance_valid(olho) or olho.dead, "Olho Farol drenado pelo teto")
	await _walk_to(17260.0, 1.5)
	await _wait(0.2)
	_check(game.collected.has("um_nucleo3"), "Núcleo 3 no teto do Olho Farol")
	await _usar_lanterna(18200.0)

	# ================= 7 · O Instante, sala 1: o Relógio monta a escada de destroços
	var salas := {}
	for c in game.level.get_children():
		if c is UmInstante:
			salas[c.rid] = c
	_check(salas.size() == 3, "três salas do Instante (Relógio, Ponteiro e Contagem)")
	_p().hp = _p().max_hp
	await _place(Vector2(9150 + I, 290))
	await _wait(0.2)
	_check(game.interact_target is UmRelogio, "o Relógio do Instante oferece o tempo")
	await _tap("interact")
	Input.action_press("left")
	var tt2 := 0.0
	while tt2 < 3.0 and salas["c1"].t > 0.4:
		await physics_frame
		tt2 += 1.0 / 60.0
	Input.action_release("left")
	_check(game.hud.medidor_vida > 0.0 and absf(float(game.hud.medidor[1]) - salas["c1"].t) < 0.02, "a barra do tempo da sala aparece no alto")
	await _tap("interact")
	await _wait(0.3)
	var rel: UmRelogio = game.interact_target if game.interact_target is UmRelogio else null
	_check(rel != null and not rel.ativo and not _p().controls_locked, "E solta o Relógio e não reabre no mesmo toque")
	_check(absf(salas["c1"].t - 0.4) < 0.03, "A / D voltam o tempo da sala (t %.2f)" % salas["c1"].t)
	await _place(Vector2(9300 + I, 290))
	_p().inv = 60.0
	for alvo in [9435.0 + I, 9565.0 + I, 9695.0 + I, 9850.0 + I]:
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
	_check(_p().global_position.x > 9770.0 + I and absf(_p().global_position.y + 120.0) < 4.0, "sobe a escada de destroços até o beiral (%s)" % _p().global_position.round())

	# --- sala 2: o Ponteiro; a bancada leva o Espectro pelo vão voltando o tempo
	await _place(Vector2(9900 + I, -130))
	await _wait(0.2)
	if game.interact_target is UmPonteiro:
		await _tap("interact")
	await _wait(0.3)
	_check(game.events.has("um_ponteiro"), "pega o Ponteiro do Relógio")
	await _place(Vector2(10040 + I, -130))
	Input.action_press("interact")
	await _wait(2.0)
	await _walk_to(10760.0 + I, 1.5)
	Input.action_release("interact")
	await _wait(0.3)
	_check(_p().global_position.x > 10700.0 + I and absf(_p().global_position.y + 120.0) < 4.0, "segurando E, a bancada volta no tempo e atravessa o vão (%s)" % _p().global_position.round())
	await _wait(2.5)
	await _place(Vector2(11300 + I, -180))
	await _wait(0.2)
	Input.action_press("interact")
	await _wait(1.6)
	var y_alto := _p().global_position.y
	_check(y_alto < -380.0 and salas["c2"].t < 0.45, "a laje leva o Espectro até a altura do Registro (y %.0f)" % y_alto)
	Input.action_release("interact")

	# --- sala segura e a Contagem: a laje vem, o Espectro sobe nela e volta o tempo até a máquina
	_p().hp = _p().max_hp
	await _place(Vector2(12000 + I, -130))
	await _wait(0.2)
	_check(game.events.has("um_f_contagem") and game.hud.objetivo.contains("Contagem"), "IRIS explica a Contagem na sala segura")
	await _place(Vector2(12385 + I, -130))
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
	await _walk_to(13700.0 + I, 1.5)
	await _wait(0.4)
	_check(subiu and _p().global_position.x > 13620.0 + I and _p().hp == hp5,
		"pula na laje e volta o tempo: chega à máquina sem levar o clarão (%s, hp %d)" % [_p().global_position.round(), _p().hp])

	# ================= 8 · O Coração
	var eco: UmEcoFuga = game.level.umbra.eco
	_p().hp = _p().max_hp
	await _place(Vector2(14650 + I, -130))
	_p().inv = 99.0
	await _walk_to(14760.0 + I, 1.0)
	await _wait(0.3)
	_check(eco.estado == "cena" and _p().controls_locked, "tocando o fragmento, a sombra se solta e vira o Eco")
	await _wait(1.6)
	_check(game.cena != null and game.cena.quadro == "CC70_painel_2", "o quadro C4 (CC70) mostra o Eco arrancando o fragmento")
	await _pular()
	await _wait(1.2)
	_check(eco.estado == "foge" and game.level.umbra.frag_roubado and not _p().controls_locked, "o Eco foge com o fragmento")
	_check(game.hud.objetivo.contains("Eco"), "objetivo da perseguição (%s)" % game.hud.objetivo)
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
	await _wait(1.6)
	_check(game.cena != null and game.cena.quadro == "CC70_painel_3", "o quadro C5 (CC70): \"Nos vemos em casa\"")
	await _pular()
	await _wait(1.9)
	_check(game.level.return_rift != null, "a fenda de volta ao Hélix se abre")

	# --- vazio: cair do fim da chegada volta ao ponto seguro com 1 de dano
	await _place(Vector2(760, 690))
	await _wait(0.3)
	var hp1 := _p().hp
	await _walk_to(900.0, 1.0)
	await _wait(2.2)
	_check(_p().hp == hp1 - 1 and _p().global_position.y < 705.0 and _p().global_position.x < 805.0,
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
