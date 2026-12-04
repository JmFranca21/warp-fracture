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
	c.soquetes[0].encaixar("verdamia", false)
	c.soquetes[2].encaixar("deserto", false)
	await _frames(40)
	await _shot("cc_instalacao")
	c.soquetes[1].encaixar("nivaria", false)
	c.soquetes[3].encaixar("umbra", false)
	game.events["cc_instalado"] = true
	game.events["seletor"] = true
	c.anel_k = 1.0
	c.rasgo_k = 1.0
	c._fecha_portao()
	c._ato(1)
	await _put(Vector2(2300, 0))
	game.trocar_forma("lince", true)
	await _frames(60)
	await _shot("cc_ato1")
	c.eco.hp = 0
	c.fim_ato(1)
	await create_timer(2.6).timeout
	for i in 4:
		c.dobra_i = i
		c.dobra_t = 30.0
		c.trans_t = 0.0
		game.trocar_forma(["lince", "automato", "yeti", "espectro"][i], true)
		await _put(Vector2(2250, 0))
		await _frames(50)
		await _shot("cc_ato2_" + Camara.ORDEM[i])
	c.trans_t = Camara.TRANSICAO * 0.45
	await _frames(2)
	await _shot("cc_ato2_transicao")
	c.duplas = true
	c.dobra_i = 0
	await _frames(40)
	await _shot("cc_ato2_dupla")
	c.duplas = false
	c.fim_ato(2)
	await create_timer(3.2).timeout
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
	await _frames(90)
	await _shot("cc_golpe_final")
	c._golpe_final_pronto()
	c.inversao()
	await create_timer(0.9).timeout
	await _shot("cc_agarra")
	await create_timer(1.1).timeout
	var f: CcFinal = null
	for n in game.get_children():
		if n is CcFinal:
			f = n
	f.barra = 0.7
	f.fala = 2
	await _shot("cc_inversao")
	f._passa("mao")
	f.et = 0.9
	await _frames(4)
	await _shot("cc_mao")
	f._passa("toque")
	f.et = 1.8
	await _frames(20)
	await _shot("cc_toque")
	f._passa("montagem")
	f.et = 7.5
	await _frames(10)
	await _shot("cc_montagem")
	f._passa("epilogo")
	f.et = 7.0
	await _frames(10)
	await _shot("cc_epilogo")
	f._passa("sinal")
	f.et = 4.0
	await _frames(10)
	await _shot("cc_sinal")
	quit()
