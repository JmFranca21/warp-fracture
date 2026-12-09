extends SceneTree
## Alcance do layout de Nivária (Fase 3), jogado por input real (ações de teclado).
## uso: godot --headless --audio-driver Dummy --path . --script res://tools/test_nivaria.gd -- level=nivaria arpao at=999
## Cobre cada passagem obrigatória das quatro zonas: descida do Cume em zigue-zague,
## a Caverna (garganta, lago, chaminé e saída) na ida e na volta, subida da colina
## por dentro do gigante de gelo, elevador até a Arena e ganchos do teto da Arena.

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
	for a in ["left", "right", "jump", "dash", "hook", "down", "interact"]:
		Input.action_release(a)


func _p() -> Player:
	return game.player


## Coloca o jogador parado no chão em pos.
func _place(pos: Vector2) -> void:
	_release_all()
	var p := _p()
	p.global_position = pos
	p.velocity = Vector2.ZERO
	p.hook = null
	await _wait(0.35)


## Corre na direção dir e pula ao passar de jump_x (segurando o pulo até o ápice); continua até pousar.
## Com hook_after, aperta o Arpão no ápice e salta de novo ao passar de release_x.
func _leap(dir: String, jump_x: float, limit := 3.0, hook_after := false, release_x := NAN) -> Vector2:
	var p := _p()
	var sgn := 1.0 if dir == "right" else -1.0
	var t := 0.0
	var stage := 0
	Input.action_press(dir)
	while t < limit:
		await physics_frame
		t += 1.0 / 60.0
		p = _p()
		if not is_instance_valid(p) or p.dead:
			break
		var x := p.global_position.x
		match stage:
			0:
				if (x - jump_x) * sgn >= 0.0 and p.is_on_floor():
					Input.action_press("jump")
					stage = 1
			1:
				if not p.is_on_floor() and p.velocity.y > -60.0:
					Input.action_release("jump")
					if hook_after:
						await _tap("hook")
						stage = 3
					else:
						stage = 2
			2:
				if p.is_on_floor():
					break
			3:
				if p.hook != null and not is_nan(release_x) and (x - release_x) * sgn >= 0.0:
					await _tap("jump")
					stage = 2
				elif p.hook == null and p.is_on_floor():
					break
	_release_all()
	await _wait(0.2)
	p = _p()
	return p.global_position if is_instance_valid(p) else Vector2.ZERO


## Anda na direção dir até cair de uma beirada e pousar de novo.
func _drop(dir: String, limit := 3.0) -> Vector2:
	var t := 0.0
	var left := false
	Input.action_press(dir)
	while t < limit:
		await physics_frame
		t += 1.0 / 60.0
		var p := _p()
		if not p.is_on_floor():
			left = true
		elif left:
			break
	_release_all()
	await _wait(0.2)
	return _p().global_position


## Atravessa um poço pelos ganchos do teto: pula em jump_x, puxa o gancho no ápice, encadeia os ganchos
## seguintes na mesma direção e solta com um pulo ao passar de release_x; continua até pousar.
func _swing(dir: String, jump_x: float, release_x: float, hooks := 1, limit := 5.0) -> Vector2:
	var p := _p()
	var sgn := 1.0 if dir == "right" else -1.0
	var t := 0.0
	var stage := 0
	var used := {}
	Input.action_press(dir)
	while t < limit:
		await physics_frame
		t += 1.0 / 60.0
		p = _p()
		if not is_instance_valid(p) or p.dead:
			break
		var x := p.global_position.x
		match stage:
			0:
				if (x - jump_x) * sgn >= 0.0 and p.is_on_floor():
					Input.action_press("jump")
					stage = 1
			1:
				if not p.is_on_floor() and p.velocity.y > -60.0:
					Input.action_release("jump")
					await _tap("hook")
					stage = 3
			3:
				if p.hook != null:
					used[p.hook.get_instance_id()] = true
					var near: bool = p.global_position.distance_to(p.hook.global_position + Vector2(0, 46)) < 60.0
					var nxt := p.hook_candidate()
					if near and used.size() < hooks and nxt != null and not used.has(nxt.get_instance_id()) and (nxt.global_position.x - p.hook.global_position.x) * sgn > 0.0:
						await _tap("hook")
					elif (x - release_x) * sgn >= 0.0:
						await _tap("jump")
						stage = 2
				elif p.is_on_floor():
					break
			2:
				if p.is_on_floor():
					break
	_release_all()
	await _wait(0.2)
	p = _p()
	return p.global_position if is_instance_valid(p) else Vector2.ZERO


## Segura a direção até passar de x (ou acabar o tempo). Com salta, pula quando trava numa parede.
func _walk(dir: String, x: float, limit := 12.0, salta := false) -> Vector2:
	var sgn := 1.0 if dir == "right" else -1.0
	var t := 0.0
	Input.action_press(dir)
	while t < limit and (_p().global_position.x - x) * sgn < 0.0:
		await physics_frame
		t += 1.0 / 60.0
		if salta and _p().is_on_floor() and _p().is_on_wall():
			await _tap("jump", 0.4)
	_release_all()
	await _wait(0.4)
	return _p().global_position


func _clear_balls() -> void:
	for b in game.level.get_children():
		if b is NivBola:
			b.queue_free()


## Sobe a colina das bolas de neve como um jogador: corre, pula as pequenas e espera as grandes encostado nos degraus.
func _climb(x: float) -> Vector2:
	var t := 0.0
	var abrigos := [7556.0, 8012.0, 8452.0]
	while t < 60.0 and _p().global_position.x < x and not _p().dead:
		await physics_frame
		t += 1.0 / 60.0
		var p := _p()
		var px := p.global_position.x
		var abrigo := false
		var perto := false            # quase no degrau: melhor correr até ele do que pular
		for a: float in abrigos:
			abrigo = abrigo or absf(px - a) < 14.0
			perto = perto or (a - px > 0.0 and a - px < 170.0)
		var espera := false
		var pula := p.is_on_floor() and p.is_on_wall()
		for b in game.level.get_children():
			if b is NivBola:
				var d: float = b.global_position.x - px
				if b.grande and d > -110.0 and d < 900.0:
					espera = true
				elif not b.grande and d > (-90.0 if abrigo else 0.0) and d < (430.0 if abrigo else 190.0):
					if abrigo:
						espera = true
					elif p.is_on_floor() and not perto:
						pula = true
		if abrigo and espera:
			Input.action_release("right")
			continue
		Input.action_press("right")
		if pula:
			Input.action_press("jump")
		elif p.velocity.y > -60.0:
			Input.action_release("jump")
	_release_all()
	await _wait(0.4)
	return _p().global_position


## Lança o Arpão parado, encadeia as argolas seguintes e salta da última para o lado dir até pousar.
func _hook_to(dir: String, hooks := 1, salta := true) -> Vector2:
	var t := 0.0
	for k in hooks:
		await _tap("hook")
		t = 0.0
		while t < 1.5 and _p().hook != null and _p().global_position.distance_to(_p().hook.global_position + Vector2(0, 46)) > 60.0:
			await physics_frame
			t += 1.0 / 60.0
	Input.action_press(dir)
	if salta:
		await _tap("jump", 0.25)
	t = 0.0
	while t < 2.5 and not _p().is_on_floor():
		await physics_frame
		t += 1.0 / 60.0
	_release_all()
	await _wait(0.4)
	return _p().global_position


func _run() -> void:
	game = load("res://main.tscn").instantiate()
	root.add_child(game)
	await _wait(0.5)
	_check(game.level != null and game.level.id == "nivaria", "a fase Nivária carrega com o Yeti")
	# o percurso é testado sem inimigos; eles têm a própria parte, no vale
	_check(get_nodes_in_group("enemies").size() >= 7, "os inimigos nascem com a fase (%d)" % get_nodes_in_group("enemies").size())
	for e in get_nodes_in_group("enemies"):
		e.queue_free()
	_check(_p().form == "yeti" and game.modules.has("arpao"), "Yeti com o Arpão de Fase")
	var hp0 := _p().hp

	# --- A · Cume: três andares em zigue-zague em volta da cachoeira congelada
	var preso: NivPreso = null
	for n in game.level.get_children():
		if n is Nivaria:
			for c in n._all(n):
				if c is NivPreso and c.global_position.x < 2400.0:
					preso = c
	var at := await _walk("right", 1640.0, 15.0)
	await _wait(0.6)
	_check(absf(_p().global_position.y + 247.0) < 12.0, "Cume: passa por cima da cachoeira e cai no segundo andar (%s)" % _p().global_position.round())
	at = await _walk("right", 2100.0, 4.0, true)
	_check(at.x < 1840.0, "Cume: a crista de rocha não deixa pular o resto da descida (%s)" % at.round())
	at = await _walk("left", 600.0, 8.0, true)
	_check(at.x > preso.global_position.x, "Cume: o bloco de gelo fecha a passagem atrás da cachoeira (%s)" % at.round())
	for k in 4:
		if preso.broken:
			break
		await _tap("special")
		await _wait(0.85)
	_check(preso.broken, "Cume: o chute giratório quebra o gelo do alpinista")
	await _wait(1.2)
	_check(is_instance_valid(preso) and preso.runner != null and preso.runner.global_position.x < preso.global_position.x - 60.0,
		"Cume: o alpinista foge para longe do Yeti")
	at = await _walk("left", -640.0, 14.0)
	_check(absf(at.y - 430.0) < 6.0, "Cume: cai no terceiro andar e entra na gruta da esquerda (%s)" % at.round())
	at = await _walk("right", 1900.0, 18.0)
	_check(at.x > 1890.0 and absf(at.y - 800.0) < 4.0, "Cume: cruza a poça congelada e chega ao vale (%s)" % at.round())
	_check(_p().hp == hp0, "Cume: nenhum dano na descida")

	# --- B · Caverna, ida: garganta com o alpinista, lago, chaminé e saída
	var preso2: NivPreso = null
	var lago: NivPlatform = null
	var degraus: Array = []
	for n in game.level.get_children():
		if n is Nivaria:
			for c in n._all(n):
				if c is NivPreso and c != preso and c.global_position.x > 2400.0:
					preso2 = c
				elif c is NivPlatform and c.kind == "lago":
					lago = c
				elif c is NivEstalactite and not c.cai_sozinha:
					degraus.append(c)
	await _place(Vector2(2500, 790))
	# vento: leve o bastante para não arrastar quem está parado; só deixa a corrida um pouco mais lenta
	await _place(Vector2(1850, 795))
	await _wait(3.0)
	_check(absf(_p().global_position.x - 1850.0) < 3.0, "Vento: parado, o Yeti não é arrastado (%s)" % _p().global_position.round())
	Input.action_press("right")
	await _wait(0.6)
	_check(_p().velocity.x > 215.0 and _p().velocity.x < 245.0, "Vento: contra ele, o Yeti corre só um pouco mais devagar (%d px/s)" % _p().velocity.x)
	_release_all()
	await _place(Vector2(2300, 795))
	at = await _walk("right", 3400.0, 5.0, true)
	_check(at.x < preso2.global_position.x, "Caverna ida: o alpinista fecha a garganta, nem pulando passa (%s)" % at.round())
	for k in 4:
		if preso2.broken:
			break
		await _tap("special")
		await _wait(0.85)
	_check(preso2.broken, "Caverna ida: o chute liberta o alpinista")
	at = await _walk("right", 4595.0)
	_check(lago.state == 0 and absf(at.y - 1400.0) < 6.0, "Caverna ida: desce a garganta e o gelo do lago aguenta andar (%s)" % at.round())
	await _tap("jump", 0.4)
	await _wait(1.2)
	_check(lago.state == 0 and _p().global_position.y < 1404.0, "Caverna ida: o gelo do lago aguenta um pulo")
	at = await _walk("right", 5400.0)
	_check(absf(at.y - 1400.0) < 6.0, "Caverna ida: atravessa o salão (%s)" % at.round())
	at = await _walk("right", 5790.0, 4.0, true)
	_check(absf(at.y - 1300.0) < 6.0, "Chaminé: sobe na prateleira da direita (%s)" % at.round())
	at = await _hook_to("left")
	_check(absf(at.y - 1080.0) < 6.0, "Chaminé: o primeiro gancho leva à prateleira da esquerda (%s)" % at.round())
	at = await _hook_to("right", 2)
	_check(at.x > 5745.0 and at.y < 805.0, "Chaminé: da prateleira, os dois ganchos levam à saída (%s)" % at.round())
	await _place(Vector2(5800, 1290))
	at = await _hook_to("right", 2)
	_check(at.x > 5745.0 and at.y < 805.0, "Chaminé: os dois ganchos seguidos, sem parar na prateleira (%s)" % at.round())
	await _place(Vector2(5800, 1290))
	at = await _hook_to("right", 2, false)
	_check(at.x > 5745.0 and at.y < 805.0, "Chaminé: o segundo gancho alcança a saída mesmo sem pular (%s)" % at.round())
	at = await _walk("right", 6700.0)
	_check(at.x > 6690.0 and absf(at.y - 800.0) < 4.0, "Caverna ida: sai na Encosta (%s)" % at.round())
	print("     dano na ida: %d" % (hp0 - _p().hp))

	# --- B · Caverna, volta
	_p().hp = hp0
	at = await _walk("left", 5600.0)
	await _wait(1.5)
	# o chão da caverna em x 5.558 fica uns 6 px abaixo de 1.400 (relevo): a folga de 6 px ficava no limite
	_check(absf(_p().global_position.y - 1400.0) < 9.0 or absf(_p().global_position.y - 1080.0) < 6.0, "Caverna volta: desce a chaminé (%s)" % _p().global_position.round())
	at = await _walk("left", 2500.0, 25.0)
	_check(at.x <= 2510.0 and absf(at.y - 800.0) < 4.0, "Caverna volta: cruza o lago e sobe a garganta a pé (%s)" % at.round())
	_check(_p().hp == hp0, "Caverna volta: nenhum dano")

	# --- B · Estalactites viram degraus até o mirante; a queda do mirante parte o gelo
	await _place(Vector2(3960, 1390))
	for e: NivEstalactite in degraus:
		var b := Snowball.new()
		b.player = _p()
		var alvo := e.global_position + Vector2(0, 50)
		b.position = alvo + Vector2(-160, 60)
		b.dir = (alvo - b.position).normalized()
		game.level.add_fx(b)
		await _wait(1.8)
		_check(e.state == 3, "Estalactite derrubada pela bola de neve finca no chão (topo em %s)" % e.global_position.round())
	await _place(Vector2(4020, 1290))
	at = await _leap("right", 4030.0)
	_check(absf(at.y - 1205.0) < 12.0, "Mirante: do primeiro degrau ao segundo (%s)" % at.round())
	at = await _leap("right", at.x - 1.0)
	_check(absf(at.y - 1110.0) < 15.0, "Mirante: do segundo degrau ao mirante (%s)" % at.round())
	at = await _drop("right")
	_check(lago.state == 3, "Lago: a queda do mirante parte o gelo")
	await _wait(3.5)
	_check(lago.state == 3 and _p().global_position.y > 1450.0, "Lago: não congela com o Yeti embaixo (%s)" % _p().global_position.round())
	await _place(Vector2(4210, 1690))
	at = await _leap("right", 4215.0)
	_check(absf(at.y - 1610.0) < 6.0, "Sala secreta: sobe na primeira placa (%s)" % at.round())
	await _place(Vector2(4420, 1600))
	at = await _leap("right", 4470.0)
	_check(absf(at.y - 1510.0) < 6.0, "Sala secreta: sobe na segunda placa (%s)" % at.round())
	await _place(Vector2(4620, 1500))
	at = await _leap("right", 4690.0)
	_check(absf(at.y - 1400.0) < 6.0, "Sala secreta: volta ao salão (%s)" % at.round())
	await _walk("right", 4900.0)
	await _wait(3.5)
	_check(lago.state == 0, "Lago: congela de novo depois que o Yeti sai")

	# --- Inimigos
	var onde := {}
	for n in game.level.get_children():
		if n is Nivaria:
			for i in n.get_node("Inimigos").get_children():
				onde[String(i.name)] = i
	_p().hp = hp0
	await _place(Vector2(1790, 795))
	_p().facing = 1
	var tart: NivBicho = onde["TartarugaCume"].criar(game.level)
	tart.global_position = Vector2(1900, 800)
	tart.casa_x = 1900.0
	await _wait(0.1)
	_p().use_mouse = false
	_p().inv = 0.0
	await _tap("attack")
	await _wait(0.7)
	_check(is_instance_valid(tart) and not tart.dead and _p().hp == hp0 - 1, "Tartaruga: o escudo devolve a bola de neve e ela fere o Yeti (vida %d de %d)" % [_p().hp, hp0])
	_p().hp = hp0
	_p().inv = 0.0
	var tt := 0.0
	var chutes := 0
	while tt < 10.0 and is_instance_valid(tart):
		await physics_frame
		tt += 1.0 / 60.0
		if absf(tart.global_position.x - _p().global_position.x) < 105.0 and _p().kick_cd <= 0.0:
			chutes += 1
			await _tap("special")
			await _wait(0.6)
	_check(not is_instance_valid(tart) and chutes == 2 and _p().hp == hp0, "Tartaruga: aguenta 2 chutes, e dá para vencer sem dano (%d chutes, vida %d)" % [chutes, _p().hp])
	await _place(Vector2(1800, 795))
	var morc: NivBicho = onde["MorcegoVale"].criar(game.level)
	tt = 0.0
	while tt < 6.0 and _p().frozen_t <= 0.0:
		await physics_frame
		tt += 1.0 / 60.0
	var px: float = _p().global_position.x
	_check(_p().frozen_t > 0.0 and _p().hp == hp0, "Morcego: a lasca congela o Yeti sem tirar vida (%.1f s)" % tt)
	Input.action_press("right")
	await _wait(0.8)
	_check(absf(_p().global_position.x - px) < 4.0, "Morcego: congelado, o Yeti não anda")
	await _wait(0.7)
	_check(_p().frozen_t <= 0.0 and _p().global_position.x > px + 20.0, "Morcego: depois de 1 s ele se solta")
	_release_all()
	if is_instance_valid(morc):
		morc.take_hit(1, _p().global_position)
	await _wait(0.1)
	_check(not is_instance_valid(morc), "Morcego: uma bola de neve o derruba")
	_p().hp = hp0

	# --- C · Bolas de neve: sobe a colina com elas descendo, esperando as grandes nos degraus
	var bolas: NivBolas = null
	for n in game.level.get_children():
		if n is Nivaria:
			bolas = n.get_node("Colina/BolasDeNeve")
	_p().hp = hp0
	await _place(Vector2(7545, 600))
	bolas.ligado = false
	_clear_balls()
	for degrau in [Vector2(7545, 600), Vector2(8003, 382), Vector2(8443, 166)]:
		await _place(degrau)
		for grande in [true, false]:
			var b := bolas.solta(grande)
			b.global_position = degrau + Vector2(250, -320)
			await _wait(2.2)
	_check(_p().hp == hp0, "Bolas: encostado em qualquer um dos três degraus, nenhuma acerta")
	_clear_balls()
	await _place(Vector2(7300, 640))
	var alvo := bolas.solta(false)
	alvo.global_position = Vector2(7420, 560)
	await _tap("special")
	await _wait(0.5)
	_check(not is_instance_valid(alvo) and _p().hp == hp0, "Bolas: o chute quebra a pequena")
	alvo = bolas.solta(true)
	alvo.global_position = Vector2(7500, 500)
	await _wait(1.2)
	_check(_p().hp == hp0 - 1, "Bolas: a grande fere quem está no caminho")
	_p().hp = hp0
	_p().inv = 0.0
	_clear_balls()
	bolas.ligado = true
	await _place(Vector2(6600, 790))
	at = await _climb(8800.0)
	_check(at.x > 8790.0 and _p().hp == hp0, "Bolas: dá para subir a colina inteira sem levar dano (%s, vida %d)" % [at.round(), _p().hp])
	bolas.ligado = false
	_clear_balls()

	# --- C · Colina: sobe pelos degraus de abrigo até a boca do gigante e atravessa por dentro
	_p().hp = hp0
	await _place(Vector2(6800, 790))
	at = await _walk("right", 8800.0, 25.0, true)
	_check(at.x > 8790.0 and absf(at.y + 20.0) < 6.0, "Colina: sobe até a boca do gigante (%s)" % at.round())
	at = await _walk("right", 9900.0, 12.0)
	_check(absf(at.y - 110.0) < 15.0, "Gigante: entra pela boca e desce até o peito (%s)" % at.round())
	at = await _walk("right", 10450.0, 6.0, true)
	_check(absf(at.y) < 6.0, "Gigante: sobe no primeiro degrau do peito (%s)" % at.round())
	at = await _leap("left", 10410.0)
	_check(absf(at.y + 105.0) < 10.0, "Gigante: primeira costela (%s)" % at.round())
	at = await _leap("left", 10150.0)
	_check(absf(at.y + 205.0) < 10.0, "Gigante: segunda costela (%s)" % at.round())
	at = await _leap("right", 10020.0)
	_check(absf(at.y + 305.0) < 10.0, "Gigante: terceira costela (%s)" % at.round())
	at = await _leap("right", 10300.0)
	_check(absf(at.y + 400.0) < 6.0, "Gigante: sai do peito pela saída de cima (%s)" % at.round())
	at = await _walk("right", 11000.0)
	_check(at.x > 10990.0 and absf(at.y + 400.0) < 6.0, "Gigante: chega ao platô do elevador (%s)" % at.round())
	# volta inteira
	at = await _walk("left", 8800.0, 30.0)
	_check(at.x < 8810.0, "Colina volta: atravessa o gigante no sentido contrário (%s)" % at.round())
	at = await _walk("left", 6800.0, 20.0)
	_check(at.x < 6810.0 and absf(at.y - 800.0) < 4.0 and _p().hp == hp0, "Colina volta: desce até a saída da caverna sem dano (%s)" % at.round())

	# --- D · elevador até a Arena
	var elev: NivPlatform = null
	for n in game.level.get_children():
		if n is Nivaria:
			for pl in n.platforms:
				if pl.kind == "elevador":
					elev = pl
	await _place(Vector2(elev.start.x - 250.0, -410.0))
	await _wait(8.5)
	_check(elev.position.y < -399.0, "Elevador: espera em cima enquanto o Yeti está no platô")
	at = await _walk("right", elev.start.x, 4.0)
	var t := 0.0
	while t < 14.0 and _p().global_position.y < 789.0:
		await physics_frame
		t += 1.0 / 60.0
	_check(t > 6.5 and t < 8.2, "Elevador: desce até o fundo do poço em %.1f s (%s)" % [t, _p().global_position.round()])
	at = await _walk("right", 12400.0)
	_check(at.x > 12390.0 and absf(at.y - 800.0) < 4.0, "Arena: passa por baixo do polegar e entra na mão (%s)" % at.round())
	# ganchos do teto da arena
	for gx: float in [12676.0, 13136.0]:
		await _place(Vector2(gx - 100.0, 790))
		await _tap("hook")
		await _wait(0.4)
		_check(_p().global_position.y < 640.0, "Arena: o gancho do teto em x=%d funciona (%s)" % [gx, _p().global_position.round()])
	at = await _walk("right", 13700.0, 4.0)
	_check(at.x < 13606.0, "Arena: os dedos fecham o lado direito (%s)" % at.round())
	await _place(Vector2(11350, -410))
	await _wait(8.5)
	_check(elev.position.y < -399.0, "Elevador: sobe para buscar o Yeti no platô")
	print("     comprimento da fase: %d px" % game.level.data["bounds"].size.x)

	print("RESULTADO: ", "PASS" if fails == 0 else "FAIL (%d)" % fails)
	AudioMgr.inst.shutdown()
	quit(0 if fails == 0 else 1)
