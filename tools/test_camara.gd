extends SceneTree
## Câmara Central (fase final), jogada por input real (ações de teclado) com alguns atalhos de estado.
## uso: godot --headless --audio-driver Dummy --path . --script res://tools/test_camara.gd -- level=camara arpao at=999
## Cobre (Câmara 2.0): chegada pelo corredor, instalação dos quatro soquetes (camadas do tema), a cena do despertar
## (e pular cena segurando E), Ato I "Reflexo" (Seletor travado no humano, espelho, Reflexo devolvendo o tiro, o
## agarrão que erra e deixa o núcleo exposto), a cena dos mundos, o Seletor de Dobra (teclas, recarga, Integridade e
## energia mantidas, troca no ar, Espectro invertido), Ato II (um mundo por vez com cartão de título, só a forma do
## mundo fere, o Eco não copia, três acertos trocam o mundo; esteira, placa, gelo, bola, escuro e Eclipse), Ato III (o Poço subido com
## a forma de cada trecho: Lince na chaminé, Autômato nos trilhos, ganchos de Nivária, Espectro caindo para cima;
## o vazio subindo), o golpe final humano, a alavanca, a Inversão até os créditos e o save "jogo_completo".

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


func _frames(n: int) -> void:
	for i in n:
		await physics_frame


func _tap(a: String, hold := 0.08) -> void:
	Input.action_press(a)
	await _wait(hold)
	Input.action_release(a)


func _release_all() -> void:
	for a in ["left", "right", "up", "down", "jump", "dash", "hook", "interact", "attack", "special",
			"forma_1", "forma_2", "forma_3", "forma_4", "forma_5"]:
		Input.action_release(a)


func _p() -> Player:
	return game.player


func _cam() -> Camara:
	return game.level.camara


func _place(pos: Vector2, facing := 1) -> void:
	_release_all()
	var p := _p()
	if p.spec != null and p.spec.gs < 0.0:
		p.spec.reset_gravity()
	p.global_position = pos
	p.velocity = Vector2.ZERO
	p.facing = facing
	p.inv = 0.0
	p.knock_t = 0.0
	await _wait(0.35)


func _walk_to(x: float, limit := 6.0) -> void:
	var p := _p()
	var dir := "right" if x > p.global_position.x else "left"
	Input.action_press(dir)
	var t := 0.0
	while t < limit and is_instance_valid(_p()) and (_p().global_position.x - x) * (1.0 if dir == "right" else -1.0) < 0.0:
		await physics_frame
		t += 1.0 / 60.0
	Input.action_release(dir)


## Segura E para pular a cena em curso (se houver) e espera ela acabar.
func _pular_cena() -> void:
	if game.cena == null:
		return
	var esta = game.cena
	Input.action_press("interact")
	var t := 0.0
	while t < 3.0 and game.cena == esta:
		await physics_frame
		t += 1.0 / 60.0
	Input.action_release("interact")
	await _frames(3)


func _forma(n: int) -> void:
	game.seletor_cd = 0.0
	await _tap("forma_%d" % n)
	await _frames(2)


func _run() -> void:
	game = load("res://main.tscn").instantiate()
	root.add_child(game)
	await _wait(0.6)
	for f in ["verdamia", "deserto", "nivaria", "umbra"]:
		game.frags[f] = true
		game.installed[f] = true
	game.modules["arpao"] = true
	_check(game.level != null and game.level.id == "camara" and _cam() != null, "a Câmara Central carrega")
	_check(_p().form == "human", "Daymon chega humano")
	_check(_cam().soquetes.size() == 4, "quatro soquetes na arena")
	await _arte_final()
	await _corredor_e_instalacao()
	await _ato1()
	await _seletor()
	await _ato2()
	await _ato3()
	await _final()
	await _lab()
	print("falhas: %d" % fails)
	quit(1 if fails > 0 else 0)


func _corredor_e_instalacao() -> void:
	# a bancada do corredor e a passagem para a arena
	await _place(Vector2(1500, 0))
	await _walk_to(1900.0)
	await _wait(0.2)
	_check(_cam().fase == "instalacao", "entrando na arena, começa a instalação (fase %s)" % _cam().fase)
	_check(game.level.boss_cam != Vector2.INF, "a câmera abre sobre a arena")
	# as plataformas: o Arpão puxa até o gancho em cima de cada uma e Daymon pousa nela
	for alvo in [[2200.0, Vector2(2120, -390)], [2920.0, Vector2(3000, -390)]]:
		await _place(Vector2(alvo[0], 0))
		_p().aim = (alvo[1] - _p().shoulder_global()).normalized()
		await _tap("hook")
		await _wait(1.2)
		_check(_p().is_on_floor() and absf(_p().global_position.y + 300.0) < 4.0,
			"o Arpão leva à plataforma do soquete (%s)" % _p().global_position.round())
	var ordem := [0, 1, 2, 3]
	for i in ordem:
		var s: CcSoquete = _cam().soquetes[i]
		await _place(s.global_position + Vector2(-10, -2))
		await _wait(0.2)
		await _tap("interact")
		await _wait(0.2)
		var anim := false
		for n in _p().get_parent().get_children():
			if n is CcDaymon and n.folha == "CC60_instalar":
				anim = true
		_check(anim and _p().controls_locked and not _p().rig.visible, "Daymon instala o fragmento com a animação da CC60")
		await _wait(1.0)
		_check(s.universo == Camara.ORDEM[i] and (i == 3 or not _p().controls_locked) and _p().rig.visible, "soquete %d recebe %s" % [i + 1, s.universo])
		_check(_cam()._mix()[s.universo] > -10.0, "a camada de %s entra no tema" % s.universo)
	await _wait(1.5)
	_check(game.events.has("cc_instalado") and game.cena != null and game.cena.layer > 0, "a máquina liga: cena do despertar (faixas e câmera guiada)")
	_check(_p().controls_locked, "durante a cena, Daymon não se mexe")
	await _wait(3.0)
	await _pular_cena()
	await _wait(0.2)
	_check(game.cena == null and not _p().controls_locked, "segurar E pula a cena")
	_check(_cam().fase == "ato1" and _cam().eco.visible and _cam().eco.ato == 1, "o Eco sai do anel: Ato I")
	_check(_cam().portao != null, "a entrada da arena fecha")


func _seletor() -> void:
	var p := _p()
	await _place(Vector2(2200, 0))
	p = _p()
	p.hp = 3
	p.energy = 50.0
	await _forma(2)
	_check(_p().form == "lince", "tecla 2: Lince-Vagalume")
	_check(_p().hp == 3 and absf(_p().energy - 50.0) < 1.0, "a troca mantém Integridade e energia (%d, %.0f)" % [_p().hp, _p().energy])
	game.seletor_cd = 0.5
	await _tap("forma_4")
	await _frames(2)
	_check(_p().form == "lince", "durante a recarga de 0,8 s, a troca não acontece")
	await _forma(4)
	_check(_p().form == "yeti", "tecla 4: Yeti")
	# troca no ar: a velocidade continua (comparada no mesmo quadro da troca)
	await _tap("jump", 0.05)
	await _wait(0.12)
	var v0 := _p().velocity
	game.seletor_cd = 0.0
	game.trocar_forma("automato")
	_check(_p().form == "automato" and not _p().is_on_floor() and _p().velocity.distance_to(v0) < 1.0,
		"troca no ar mantém a velocidade (%s → %s)" % [v0.round(), _p().velocity.round()])
	await _wait(0.8)
	# Espectro invertido no teto da arena, depois volta a Humano: cai sem entrar no teto
	await _place(Vector2(Camara.CX, 0))
	await _forma(5)
	_check(_p().form == "espectro" and _p().spec != null, "tecla 5: Espectro")
	await _tap("special")
	await _wait(2.2)
	_check(_p().spec.gs < 0.0 and _p().is_on_floor() and _p().global_position.y < -850.0, "o Espectro inverte e pousa no teto (y %.0f)" % _p().global_position.y)
	await _forma(1)
	await _wait(1.6)
	_check(_p().form == "human" and _p().is_on_floor() and absf(_p().global_position.y) < 4.0, "de volta a Humano, cai no chão (y %.0f)" % _p().global_position.y)
	_check(_p().hp == 3, "Integridade continua 3 depois de cinco trocas")


func _ato1() -> void:
	var eco: EcoFinal = _cam().eco
	_p().hp = _p().max_hp
	_check(_p().form == "human" and _cam().seletor_travado, "Ato I: Daymon fica humano e o Seletor travado")
	await _forma(2)
	_check(_p().form == "human", "no Ato I a troca de forma não acontece")
	_check(game.hud.objetivo.contains("agarrão"), "objetivo do Ato I (%s)" % game.hud.objetivo)
	game.auto["god"] = "1"
	await _place(Vector2(Camara.CX - 220.0, 0))
	await _wait(1.6)
	_check(absf(eco.global_position.x - (Camara.CX + 220.0)) < 40.0, "Ato I: o Eco fica na posição espelhada (x %.0f)" % eco.global_position.x)
	eco.abraco_t = 99.0
	var hp0 := eco.hp
	eco.take_hit(3, eco.center())
	_check(eco.hp == hp0, "Reflexo: atirar no espelho não fere")
	_p().facing = 1
	_p().aim = Vector2.RIGHT
	await _tap("attack")
	await _wait(0.1)
	var magenta := 0
	for n in game.level.fx.get_children():
		if n is EnemyBullet and n.color == EcoFinal.MAGENTA:
			magenta += 1
	_check(magenta >= 1, "Reflexo: o tiro volta espelhado do Eco (%d)" % magenta)
	await _wait(0.8)
	# o agarrão: aviso, bote; quem escapa (aqui, invencível) vê o Eco cair com o núcleo aberto
	eco.estado = "espelho"
	eco.abraco_t = 0.05
	await _wait(0.15)
	_check(eco.estado == "abraco_aviso", "o agarrão vem com aviso (%s)" % eco.estado)
	await _wait(0.6)
	_check(eco.estado == "abraco", "o agarrão avança")
	await _wait(0.6)
	_check(eco.estado == "exposto" and eco.exposto > 0.0, "errou o agarrão: cai com o núcleo aberto (%s)" % eco.estado)
	var hp1 := eco.hp
	eco.take_hit(1, eco.center())
	_check(eco.hp == hp1 - 1, "núcleo aberto: o tiro comum fere (%d → %d)" % [hp1, eco.hp])
	eco.take_hit(3, eco.center())
	_check(eco.hp == hp1 - 3, "o carregado tira o dobro (%d)" % eco.hp)
	# fim do ato: a cena dos mundos e o Seletor liberado
	eco.hp = 1
	eco._expor()
	eco.take_hit(1, eco.center())
	await _wait(0.2)
	_check(eco.estado == "grito", "barra zerada: o Eco grita (%s, hp %d)" % [eco.estado, eco.hp])
	await _wait(2.0)
	_check(game.cena != null and game.events.has("eco_ato1"), "cena: os soquetes piscam e a IRIS explica o Seletor")
	await _pular_cena()
	await _wait(0.3)
	_check(_cam().fase == "ato2" and eco.ato == 2 and game.events.has("seletor") and not _cam().seletor_travado, "Ato II começa com o Seletor livre")
	_check(game.cena != null, "cada mundo abre com uma cena curta (cartão de título)")
	await _pular_cena()
	await _wait(1.0)
	_check(_cam().dobra_em(Camara.CX) == "verdamia" and game.hud.objetivo.findn("lince") >= 0, "o primeiro mundo é Verdâmia, objetivo pede o Lince (%s)" % game.hud.objetivo)


func _ato2() -> void:
	var eco: EcoFinal = _cam().eco
	var c := _cam()
	await _pular_cena()
	c.trans_t = 0.0
	await _wait(1.4)
	_check(eco.forma == "lince", "o Eco vira o Eco-Lince (%s)" % eco.forma)
	# só a forma do mundo fere, mesmo com o núcleo aberto
	var hp0 := eco.hp
	await _forma(1)
	eco._expor()
	eco.take_hit(3, eco.center())
	_check(eco.hp == hp0, "Ato II: com outra forma, imune mesmo exposto")
	# o Eco não copia a forma
	await _forma(4)
	await _wait(1.3)
	_check(eco.forma == "lince", "o Eco não copia a forma do Daymon (%s)" % eco.forma)
	await _forma(2)
	eco._expor()
	eco.take_hit(1, eco.center())
	_check(eco.hp == hp0 - 1, "Lince em Verdâmia com o núcleo aberto: dano (%d → %d)" % [hp0, eco.hp])
	# três acertos: o mundo seguinte, com cena
	for k in 2:
		eco.mundo = "verdamia"
		eco._expor()
		eco.take_hit(1, eco.center())
	await _frames(2)
	_check(c.dobra_i == 1 and game.cena != null, "três acertos: Ferrumgrado entra com uma cena (%d)" % c.dobra_i)
	await _pular_cena()
	# Ferrumgrado: a esteira empurra o humano e não o Autômato
	c.dobra_i = 1
	c.trans_t = 0.0
	await _forma(1)
	await _place(Vector2(2300, 0))
	var x0 := _p().global_position.x
	await _wait(1.0)
	_check(_p().global_position.x - x0 > 100.0, "Ferrumgrado: a esteira empurra o humano para a prensa (%.0f px)" % (_p().global_position.x - x0))
	await _forma(3)
	x0 = _p().global_position.x
	await _wait(1.0)
	_check(absf(_p().global_position.x - x0) < 10.0, "o Autômato não é empurrado (%.0f px)" % (_p().global_position.x - x0))
	# placa: os rebites do Autômato arrancam a placa e expõem o núcleo
	eco.mundo = "deserto"
	eco.estado = "martelos"
	eco.est_t = 99.0
	eco.exposto = 0.0
	eco.placa = true
	eco.take_hit(1, eco.center())
	_check(not eco.placa and eco.exposto > 0.0, "o Autômato arranca a placa: núcleo exposto")
	await _pular_cena()
	# Nivária: gelo para o humano, chão firme para o Yeti
	c.dobra_i = 2
	c.trans_t = 0.0
	await _forma(1)
	await _wait(0.2)
	_check(_p().accel_ground < 1000.0, "Nivária: o chão escorrega para o humano (acel %.0f)" % _p().accel_ground)
	await _forma(4)
	await _wait(0.2)
	_check(_p().accel_ground >= 1700.0, "o Yeti não escorrega (acel %.0f)" % _p().accel_ground)
	# a bola de neve volta chutada pelo Yeti e abre a guarda do Eco
	eco.hp = eco.max_hp
	eco.mundo = "nivaria"
	eco.estado = "bola_rola"
	eco.est_t = 99.0
	eco.global_position = Vector2(Camara.ARENA.position.x + 120.0, 0.0)
	eco.alvo = eco.global_position
	var bola := CcBola.new()
	bola.level = game.level
	bola.eco = eco
	bola.dir = 1
	bola.position = Vector2(2300, 0)
	game.level.entities.add_child(bola)
	eco.bola = bola
	await _wait(0.1)
	var hp1 := eco.hp
	bola.take_hit(1, _p().global_position)
	_check(bola.volta and bola.dir == -1, "o chute do Yeti devolve a bola")
	await _wait(1.6)
	_check(eco.hp < hp1 and eco.exposto > 0.0, "a bola acerta o Eco: dano e núcleo exposto (%d → %d)" % [hp1, eco.hp])
	await _pular_cena()
	# Umbra: escuro, Eclipse revela o Eco-Espectro
	c.dobra_i = 3
	c.trans_t = 0.0
	await _wait(0.5)
	_check(c.farol.enabled and c.escuro_on, "Umbra: a arena escurece; Lâmpadas e Farol acendem")
	eco.mundo = "umbra"
	eco.estado = "olhos"
	eco.est_t = 99.0
	eco.exposto = 0.0
	await _forma(5)
	_p().energy = 99.0
	await _place(eco.global_position + Vector2(-120, 0))
	await _tap("hook")
	await _wait(0.1)
	_check(eco.exposto > 0.0, "o Eclipse do Espectro desfaz a sombra do Eco: núcleo exposto")
	# fim do ato: o chão desaba, a câmera sobe o Poço
	eco.hp = 1
	eco._expor()
	eco.take_hit(1, eco.center())
	await _wait(0.2)
	_check(eco.estado == "grito", "Ato II: barra zerada")
	await _wait(2.0)
	_check(game.cena != null, "cena do colapso")
	await _pular_cena()
	await _wait(1.6)
	_check(game.cena != null and c.fase == "ato3", "a câmera sobe o Poço até o colosso (cena)")
	await _pular_cena()
	_check(game.events.has("eco_ato2") and c.fase == "ato3" and c.vazio_y < 1e8, "Ato III: o vazio começa a subir (%s)" % c.fase)


func _ato3() -> void:
	var c := _cam()
	await _wait(1.5)
	_check(absf(_p().global_position.y - Camara.POCO_INICIO.y) < 40.0, "Daymon está no fundo do Poço (y %.0f)" % _p().global_position.y)
	_check(c.vazio_y > _p().global_position.y, "o vazio sobe por baixo")
	game.auto.erase("god")
	# o vazio pega quem fica para trás: 1 de dano e volta ao começo do trecho
	await _place(Vector2(2800, -1762))
	c.secao = 1
	var hp0 := _p().hp
	c.vazio_y = _p().global_position.y + 20.0
	await _wait(1.2)
	_check(_p().hp == hp0 - 1 and _p().global_position.distance_to(Camara.SECOES[1][0]) < 20.0 and c.vazio_y > _p().global_position.y + 300.0,
		"o vazio alcança: 1 de dano, volta ao começo do trecho e o vazio recua (hp %d → %d, %s, vazio %.0f)" % [hp0, _p().hp, _p().global_position.round(), c.vazio_y])
	_p().hp = _p().max_hp
	c.secao = 0
	c.vazio_y = 1e9        # a subida abaixo testa o caminho, sem o vazio
	# Verdâmia: Lince sobe a chaminé saltando de parede em parede
	await _forma(2)
	await _place(Vector2(2560, -960))
	var lado := 1
	var t := 0.0
	Input.action_press("right")
	while t < 9.0 and _p().global_position.y > -1700.0:
		var p := _p()
		if p.is_on_floor():
			Input.action_press("jump")
			await _frames(14)
			Input.action_release("jump")
		elif p.wall_dir != 0:
			Input.action_release("right" if lado > 0 else "left")
			lado = -lado
			Input.action_press("right" if lado > 0 else "left")
			Input.action_press("jump")
			await _frames(14)
			Input.action_release("jump")
		await physics_frame
		t += 1.0 / 60.0
		if int(t * 2.0) != int((t - 1.0 / 60.0) * 2.0):
			print("   lince ", _p().global_position.round(), " vel ", _p().velocity.round(), " parede ", _p().wall_dir)
	_release_all()
	_check(_p().global_position.y <= -1700.0, "Lince: sobe a chaminé de Verdâmia (y %.0f, %.1f s)" % [_p().global_position.y, t])
	await _place(Vector2(2870, -1762))
	_check(c.secao >= 1, "chegando a Ferrumgrado, o trecho muda (%d)" % c.secao)
	# Ferrumgrado: o Autômato puxa de um trilho ao outro
	await _forma(3)
	# [onde ficar no beiral, gancho, altura do beiral de chegada]
	var alvos := [[2662.0, Vector2(2490, -2030), -1940.0], [2564.0, Vector2(2830, -2210), -2120.0],
		[2756.0, Vector2(2490, -2390), -2300.0], [2564.0, Vector2(2830, -2570), -2480.0]]
	var ok := true
	for a in alvos:
		_p().inv = 99.0          # o caminho, sem os destroços que o Eco joga do alto (caem ao acaso e empurram)
		await _walk_to(a[0], 2.0)
		await _wait(0.15)
		_p().aim = (a[1] - _p().shoulder_global()).normalized()
		await _tap("hook")
		await _wait(1.2)
		var chegou: bool = _p().is_on_floor() and absf(_p().global_position.y - a[2]) < 6.0
		print("   trilho → ", _p().global_position.round(), " ", chegou)
		ok = ok and chegou
	_check(ok, "Autômato: sobe Ferrumgrado pelos trilhos magnéticos")
	# Nivária: ganchos de gelo (o Yeti com o Arpão)
	await _forma(4)
	var gelo := [[2760.0, Vector2(2490, -2750), -2660.0], [2580.0, Vector2(2830, -2930), -2840.0],
		[2740.0, Vector2(2490, -3110), -3020.0], [2590.0, Vector2(2820, -3290), -3200.0]]
	ok = true
	for a in gelo:
		_p().inv = 99.0
		await _walk_to(a[0], 2.0)
		await _wait(0.15)
		_p().aim = (a[1] - _p().shoulder_global()).normalized()
		var volta := "right" if a[1].x < _p().global_position.x else "left"
		await _tap("hook")
		await _wait(0.7)
		if absf(a[1].x - _p().global_position.x) > 150.0:
			Input.action_press(volta)          # o Yeti chega com embalo: segura para o lado de volta e freia no beiral
			await _wait(0.25)
			Input.action_release(volta)
		await _wait(0.6)
		var chegou: bool = _p().is_on_floor() and absf(_p().global_position.y - a[2]) < 6.0
		print("   gancho → ", _p().global_position.round(), " ", chegou)
		ok = ok and chegou
	_check(ok, "Yeti: sobe Nivária pelos ganchos de gelo")
	# Umbra: o Espectro cai para cima de laje em laje
	await _forma(5)
	await _place(Vector2(2650, -3200))
	await _tap("special")
	await _wait(1.2)
	_check(_p().spec.gs < 0.0 and _p().is_on_floor() and absf(_p().global_position.y + 3460.0) < 6.0, "Espectro: invertido, pousa embaixo da primeira laje (y %.0f)" % _p().global_position.y)
	await _walk_to(2540.0, 2.0)
	await _wait(1.2)
	_check(_p().is_on_floor() and absf(_p().global_position.y + 3750.0) < 6.0, "sai da laje e cai para cima até a segunda (y %.0f)" % _p().global_position.y)
	await _walk_to(2580.0, 2.0)
	await _wait(1.2)
	_check(_p().is_on_floor() and absf(_p().global_position.y + 4030.0) < 6.0, "e da segunda até embaixo do topo (y %.0f)" % _p().global_position.y)
	await _walk_to(2740.0, 2.0)
	await _wait(1.0)
	await _walk_to(2620.0, 2.0)
	await _tap("special")
	await _wait(1.2)
	_check(c.fase == "golpe" and _p().form == "human", "no topo: o Eco cai sobre a máquina e Daymon volta a ser humano (%s, %s)" % [c.fase, _p().form])
	# o vazio pega quem fica para trás (teste separado do caminho): volta ao começo do trecho com 1 de dano


func _final() -> void:
	var c := _cam()
	var eco: EcoFinal = c.eco
	await _wait(1.2)
	_check(game.cena != null, "cena da queda: o colosso despenca sobre a máquina")
	await _pular_cena()
	await _wait(0.3)
	_check(eco.estado == "caido" and eco.exposto > 0.0, "o Eco caído, núcleo exposto")
	await _forma(2)
	_check(_p().form == "human", "o Seletor fica travado no golpe final")
	var hp0 := eco.hp
	eco.take_hit(1, eco.center())
	_check(eco.hp == hp0, "tiro comum não fere: só o carregado")
	for i in 6:
		_p().energy = 99.0
		_p().aim = (eco.center() - _p().shoulder_global()).normalized()
		await _tap("special")
		await _wait(0.6)
	_check(eco.hp == 0 or eco.estado in ["grito", "fim"], "seis tiros carregados vencem o Eco (hp %d, %s)" % [eco.hp, eco.estado])
	var ta := 0.0
	while ta < 8.0 and c.alavanca == null:
		if game.cena != null:
			await _pular_cena()
		await _wait(0.1)
		ta += 0.1
	_check(c.fase == "fim_luta" and c.alavanca != null, "a alavanca de inversão aparece")
	await _place(c.alavanca.global_position + Vector2(10, -2))
	await _wait(0.2)
	await _tap("interact")
	await _wait(1.0)
	_check(absf(c.alavanca.angulo + 0.8) < 0.01, "Daymon puxa a alavanca (CC60): a manopla acompanha a mão")
	await _wait(2.6)
	var f0: CcFinal = null
	for n in game.get_children():
		if n is CcFinal:
			f0 = n
	_check(f0 != null and f0.est == "espelho", "o quadro da tela dividida (CC71) abre a Inversão (%s)" % (f0.est if f0 != null else "-"))
	await _wait(3.6)
	var f: CcFinal = null
	for n in game.get_children():
		if n is CcFinal:
			f = n
	_check(f != null and f.est == "dividida", "a Inversão: tela dividida (%s)" % (f.est if f != null else "-"))
	Input.action_press("interact")
	await _wait(5.0)
	Input.action_release("interact")
	var b := f.barra
	await _wait(1.0)
	_check(b > 0.3 and absf(f.barra - b) < 0.01, "segurar E enche a barra; soltar só pausa (%.2f)" % b)
	_check(f.fala >= 1, "o Eco fala enquanto a barra enche")
	Input.action_press("interact")
	await _wait(9.0)
	Input.action_release("interact")
	_check(f.est == "mao", "barra cheia: estender a mão (%s)" % f.est)
	await _wait(0.5)
	await _tap("interact")
	await _wait(1.0)
	_check(f.est == "toque", "o toque pintado (CC71) abre a dissolução")
	await _wait(20.5)
	_check(f.est in ["epilogo", "creditos"], "")
	await _wait(2.5)
	_check(f.est in ["epilogo", "creditos"], "a fumaça entra no traje e a montagem passa (%s)" % f.est)
	await _wait(8.0)
	_check(game.events.has("jogo_completo") and game.events.has("modo_fratura"), "salva o jogo completo e libera o Modo Fratura")
	f.rapido = true
	await _wait(8.0)
	_check(f.est == "sinal", "depois dos créditos: quinto sinal detectado (%s)" % f.est)
	await _wait(3.2)
	await _tap("confirm")
	await _wait(1.5)
	_check(game.state == "menu", "ENTER volta ao menu (%s)" % game.state)


## O laboratório com os quatro fragmentos: a fenda para a Câmara Central fica aberta ao lado do Receptáculo.
func _arte_final() -> void:
	var falta := []
	for n in ["CC60_instalar", "CC60_alavanca", "CC60_agarrado", "CC60_mao", "CC60_monitor", "CC70_painel_1", "CC70_painel_2",
			"CC70_painel_3", "CC71_painel_1", "CC71_painel_2", "CC71_painel_3", "CC71_painel_4", "CC71_painel_5",
			"CC72_painel_1", "CC72_painel_2", "CC72_painel_3", "CC72_creditos", "UM54_coracao"]:
		if UmArt.tex(n) == null:
			falta.append(n)
	_check(falta.is_empty(), "as folhas da CC60 e os quadros CC70–CC72 carregam %s" % str(falta))


func _lab() -> void:
	game.auto.erase("god")
	game.menu.visible = false
	game.hud.visible = true
	game.load_level("lab", Vector2(6300, 680), false)
	await _wait(0.5)
	var lv: Level = game.level
	_check(lv.camara_rift != null and lv.camara_rift.state == "aberta", "laboratório: a fenda para a Câmara Central está aberta")
	await _place(lv.camara_rift.global_position + Vector2(0, -4))
	_check(_p().is_on_floor(), "a fenda fica sobre o chão do laboratório")
