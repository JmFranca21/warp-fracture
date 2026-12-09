extends SceneTree
## Capturas 1280 × 720 da Câmara Central para conferência: menu, corredor, instalação, Ato I com o Seletor, as quatro
## dobras do Ato II e uma Dobra Dupla, o Poço do Ato III, o golpe final e telas da Inversão.
## uso: xvfb-run -a -s "-screen 0 1280x720x24" godot --rendering-driver opengl3 --path . \
##        --script res://tools/captura_camara.gd -- dir=/pasta
var game
var dir := "/tmp"


func _initialize() -> void:
	_run.call_deferred()


func _shot(nome: String) -> void:
	for i in 8:
		await process_frame
	root.get_viewport().get_texture().get_image().save_png(dir + "/" + nome + ".png")


func _frames(n: int) -> void:
	for i in n:
		await physics_frame


func _pular() -> void:
	if game.cena != null:
		game.cena._pular()
	await _frames(3)


func _put(pos: Vector2) -> void:
	var p: Player = game.player
	if p.spec != null and p.spec.gs < 0.0:
		p.spec.reset_gravity()
	p.global_position = pos
	p.velocity = Vector2.ZERO
	p.inv = 999.0
	await _frames(40)


func _run() -> void:
	for a in OS.get_cmdline_user_args():
		if a.begins_with("dir="):
			dir = a.substr(4)
	game = load("res://main.tscn").instantiate()
	root.add_child(game)
	await _frames(30)
	await _shot("cc_menu")
	game.auto = {"at": "1e12"}
	game._reset_progress()
	for f in ["verdamia", "deserto", "nivaria", "umbra"]:
		game.frags[f] = true
		game.installed[f] = true
	game.fragments = 4
	game.modules["arpao"] = true
	game.menu.visible = false
	game.hud.visible = true
	game.load_level("camara", Vector2(700, 0), false)
	await _frames(30)
	var c: Camara = game.level.camara
	await _put(Vector2(900, 0))
	await _shot("cc_corredor")
	await _put(Vector2(2200, 0))
	await _put(c.soquetes[0].global_position + Vector2(-30, 0))
	c.instalar(c.soquetes[0])
	await create_timer(0.62).timeout
	await _shot("cc_instalar_daymon")
	await create_timer(0.6).timeout
	c.soquetes[2].encaixar("deserto", false)
	await _put(Vector2(2200, 0))
	await _frames(40)
	await _shot("cc_instalacao")
	c.soquetes[1].encaixar("nivaria", false)
	c.soquetes[3].encaixar("umbra", false)
	# Cena do despertar: o anel abre, a IRIS fala, o Eco sai e a câmera fecha nele
	c._maquina_liga()
	await create_timer(3.4).timeout
	await _shot("cc_cena_despertar")
	await create_timer(4.0).timeout
	await _shot("cc_cena_eco")
	await _pular()
	await _frames(20)
	await _shot("cc_ato1_titulo")
	await create_timer(2.5).timeout
	await _put(Vector2(2300, 0))
	await _frames(40)
	await _shot("cc_ato1")
	c.eco.estado = "espelho"
	c.eco.abraco_t = 0.05
	await _frames(20)
	await _shot("cc_ato1_agarrao")
	game.auto["god"] = "1"
	await create_timer(1.2).timeout
	await _shot("cc_ato1_exposto")
	c.eco.hp = 0
	c.fim_ato(1)
	await create_timer(4.6).timeout
	await _shot("cc_cena_mundos")
	await _pular()
	await _frames(70)
	await _shot("cc_cartao_verdamia")
	for i in 4:
		if i > 0:
			c._cena_mundo(i)
			await _frames(70)
			await _shot("cc_cartao_" + Camara.ORDEM[i])
		await _pular()
		c.trans_t = 0.0
		game.trocar_forma(["lince", "automato", "yeti", "espectro"][i], true)
		await _put(Vector2(2250, 0))
		await _frames(80)
		await _shot("cc_ato2_" + Camara.ORDEM[i])
	c.trans_t = Camara.TRANSICAO * 0.45
	await _frames(2)
	await _shot("cc_ato2_transicao")
	c.fim_ato(2)
	await create_timer(1.6).timeout
	await _shot("cc_cena_colapso")
	await create_timer(3.5).timeout
	await _shot("cc_cena_poco")
	await _pular()
	await _frames(20)
	game.trocar_forma("lince", true)
	await _put(Vector2(2560, -1300))
	c.vazio_y = -900.0
	await _shot("cc_poco_verdamia")
	game.trocar_forma("automato", true)
	await _put(Vector2(2600, -2300))
	c.vazio_y = -1950.0
	await _shot("cc_poco_ferrumgrado")
	game.trocar_forma("espectro", true)
	await _put(Vector2(2650, -3200))
	c.vazio_y = 1e9
	await _shot("cc_poco_umbra")
	await _put(Vector2(2500, -3700))
	await _frames(60)
	await _shot("cc_colosso")
	await _put(Vector2(2600, -4075))
	c._chegou_topo()
	await create_timer(2.2).timeout
	await _shot("cc_cena_queda")
	await _pular()
	await _frames(60)
	await _shot("cc_golpe_final")
	c._golpe_final_pronto()
	await _put(c.alavanca.global_position + Vector2(-40, 0))
	c.fase = "fim_luta"
	c.inversao()
	await create_timer(0.55).timeout
	await _shot("cc_alavanca")
	await create_timer(1.05).timeout
	await _shot("cc_agarrado")
	await create_timer(1.3).timeout
	await _shot("cc_agarra")
	var f: CcFinal = null
	for n in game.get_children():
		if n is CcFinal:
			f = n
	f._passa("espelho")
	f.et = 1.6
	await _frames(6)
	await _shot("cc_espelho")
	f._passa("dividida")
	f.barra = 0.7
	f.fala = 2
	await _frames(4)
	await _shot("cc_inversao")
	f._passa("mao")
	f.et = 0.9
	await _frames(4)
	await _shot("cc_mao")
	f._passa("toque")
	f.et = 1.0
	await _frames(4)
	await _shot("cc_toque_pintado")
	f.et = 3.4
	await _frames(4)
	await _shot("cc_toque")
	for i in 4:
		f._passa("montagem")
		f.et = 1.5 + i * 3.0
		await _frames(4)
		await _shot("cc_montagem_%d" % i)
	f._passa("epilogo")
	f.et = 3.6
	await _frames(4)
	await _shot("cc_epilogo_1")
	f.et = 9.0
	await _frames(4)
	await _shot("cc_epilogo_2")
	f._passa("creditos")
	f.cred_y = 600.0
	await _frames(4)
	await _shot("cc_creditos")
	f._passa("sinal")
	f.et = 4.0
	await _frames(10)
	await _shot("cc_sinal")
	quit()
