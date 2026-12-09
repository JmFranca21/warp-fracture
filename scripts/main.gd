extends Node
## Gerenciador do jogo: menu, fases, transições, câmera, checkpoints.

const VIGNETTE := """
shader_type canvas_item;
void fragment() {
	vec2 uv = UV - vec2(0.5);
	uv.x *= 1.35;
	float d = length(uv);
	COLOR = vec4(0.0, 0.0, 0.02, smoothstep(0.36, 0.92, d) * 0.88);
}
"""

var state := "menu"
const MUSIC := {"lab": "laboratorio", "verd": "verdamia", "deserto": "deserto", "nivaria": "menu", "umbra": "umbra",
	"camara": ""}   # Nivária: trilha própria no lote 2; a Câmara Central toca as camadas do tema final (camara.gd)
## Seletor de Dobra (Câmara Central, roteiro 7.3): as cinco formas, na ordem das teclas 1–5.
const FORMAS := ["human", "lince", "automato", "yeti", "espectro"]
const FORMA_COR := {"human": Color(0.4, 0.9, 1.0), "lince": Color(0.72, 1.0, 0.35), "automato": Color(1.0, 0.68, 0.25),
	"yeti": Color(1.0, 0.55, 0.8), "espectro": Color(0.62, 0.42, 1.0)}
const FORMA_NOME := {"human": "HUMANO", "lince": "LINCE-VAGALUME", "automato": "AUTÔMATO", "yeti": "YETI", "espectro": "ESPECTRO"}
const SELETOR_CD := 0.8
var world: Node2D
var level: Level
var player: Player
var cam: Camera2D
var hud: Hud
var menu: MainMenu
var calib: Calibration
var dest_select: DestSelect
var bench_panel: BenchPanel
var log_panel: LogPanel
var fade_rect: ColorRect

var cells := 0
var deaths := 0
var play_time := 0.0
var fragments := 0       # contagem mostrada no HUD; sempre igual a frags.size()
var frags := {}          # fragmentos já recuperados, por fase ("verdamia")
var terminals := {}
var collected := {}
var boss_done := {}
var visited := {}        # salas exploradas ("lab:A") — usadas pelo mapa
var modules := {}        # módulos da arma conquistados ("arpao")
var upgrades := {}       # melhorias compradas na bancada
var events := {}         # eventos únicos já vividos ("fuga_lab")
var installed := {}      # fragmentos instalados no Receptáculo da Máquina ("verdamia")
var portal_cal := {}     # destinos já calibrados no Arco do Hélix ("verdamia", "deserto")
var checkpoint_level := "lab"
var checkpoint_pos := Vector2.ZERO
var interact_target: Node = null
var shake := 0.0
var transitioning := false
var calib_portal: Node = null
var _hitstop := false
var seletor_cd := 0.0     # recarga do Seletor de Dobra
var cena: Cena = null      # cutscene em andamento (Cena): a câmera segue ela, não o jogador
var seletor_t := 0.0      # tempo desde a última troca (flash e roda do HUD)

# Automação de testes (argumentos depois de "--")
var auto := {}
var preview := false      # "Prévia de Umbra" do menu: joga sem tocar no save
var auto_t := 0.0
var _auto_pressed := {}


## Sair do jogo (menu ou X da janela): para a música e os efeitos, espera o servidor de áudio soltar o
## que estava tocando e só então fecha. Fechar com a música do menu tocando deixava a mensagem
## "2 resources still in use at exit" (menu.ogg e o OggPacketSequence dela) no console.
func quit_game() -> void:
	if AudioMgr.inst != null:
		AudioMgr.inst.shutdown()
	for i in 3:
		await get_tree().process_frame
	get_tree().quit()


func _notification(what: int) -> void:
	if what == NOTIFICATION_WM_CLOSE_REQUEST:
		quit_game()


## Ao fechar o jogo, solta as texturas e materiais guardados em variáveis estáticas (brilho, caches de
## arte). Sem isso o Godot avisava "2 resources still in use at exit" (Art._glow e Art._add).
func _exit_tree() -> void:
	Art._glow = null
	Art._add = null
	EnergyField._cache.clear()
	FxAnim._cache.clear()
	DFArt._cache.clear()
	NvArt._cache.clear()
	Props._cache.clear()
	LevelData._cache.clear()


func _ready() -> void:
	get_tree().auto_accept_quit = false      # o X da janela passa por quit_game()
	process_mode = Node.PROCESS_MODE_ALWAYS
	randomize()
	_setup_input()
	world = Node2D.new()
	world.process_mode = Node.PROCESS_MODE_PAUSABLE
	add_child(world)

	var vl := CanvasLayer.new()
	vl.layer = 4
	add_child(vl)
	var vr := ColorRect.new()
	vr.set_anchors_preset(Control.PRESET_FULL_RECT)
	vr.mouse_filter = Control.MOUSE_FILTER_IGNORE
	var sh := Shader.new()
	sh.code = VIGNETTE
	var sm := ShaderMaterial.new()
	sm.shader = sh
	vr.material = sm
	vl.add_child(vr)

	var am := AudioMgr.new()
	am.main = self
	add_child(am)
	Settings.load_cfg()

	var hl := CanvasLayer.new()
	hl.layer = 6
	add_child(hl)
	hud = Hud.new()
	hud.main = self
	hl.add_child(hud)

	var cl := CanvasLayer.new()
	cl.layer = 7
	add_child(cl)
	calib = Calibration.new()
	calib.main = self
	cl.add_child(calib)
	calib.done.connect(_on_calib_done)
	dest_select = DestSelect.new()
	dest_select.main = self
	cl.add_child(dest_select)
	dest_select.done.connect(_on_dest_chosen)
	bench_panel = BenchPanel.new()
	bench_panel.main = self
	cl.add_child(bench_panel)
	bench_panel.closed.connect(_on_panel_closed)
	log_panel = LogPanel.new()
	log_panel.main = self
	cl.add_child(log_panel)
	log_panel.closed.connect(_on_panel_closed)

	var ml := CanvasLayer.new()
	ml.layer = 8
	add_child(ml)
	menu = MainMenu.new()
	menu.main = self
	ml.add_child(menu)
	menu.chosen.connect(_on_menu)

	var fl := CanvasLayer.new()
	fl.layer = 10
	add_child(fl)
	fade_rect = ColorRect.new()
	fade_rect.set_anchors_preset(Control.PRESET_FULL_RECT)
	fade_rect.mouse_filter = Control.MOUSE_FILTER_IGNORE
	fade_rect.color = Color(0, 0, 0, 0)
	fl.add_child(fade_rect)

	_parse_args()
	show_menu()
	if auto.has("level"):
		_reset_progress()
		if auto.has("terminals"):
			terminals = {"A": true, "B": true}
		if auto.has("fugadone"):
			events["fuga_lab"] = true
		if auto.has("frags"):
			for f in String(auto["frags"]).split(","):
				frags[f] = true
			fragments = frags.size()
		if auto.has("installed"):
			for f in String(auto["installed"]).split(","):
				installed[f] = true
		if auto.has("cal"):
			for f in String(auto["cal"]).split(","):
				portal_cal[f] = true
		if auto.has("bossdone"):
			for f in String(auto["bossdone"]).split(","):
				boss_done[f] = true
		menu.visible = false
		hud.visible = true
		var lid: String = auto["level"]
		var p: Vector2 = LevelData.get_level(lid)["spawn"]
		if auto.has("pos"):
			var xy: PackedStringArray = String(auto["pos"]).split(",")
			p = Vector2(float(xy[0]), float(xy[1]))
		checkpoint_level = lid
		checkpoint_pos = p
		load_level(lid, p, auto.has("title"))
		if auto.has("energy"):
			player.energy = float(auto["energy"])
		if auto.has("hp"):
			player.hp = int(auto["hp"])
		if auto.has("arpao"):
			modules["arpao"] = true
		if auto.has("cells"):
			cells = int(auto["cells"])


# ---------------------------------------------------------------- entrada
func _setup_input() -> void:
	_act("left", [_k(KEY_A), _k(KEY_LEFT), _jb(JOY_BUTTON_DPAD_LEFT), _ja(JOY_AXIS_LEFT_X, -1.0)])
	_act("right", [_k(KEY_D), _k(KEY_RIGHT), _jb(JOY_BUTTON_DPAD_RIGHT), _ja(JOY_AXIS_LEFT_X, 1.0)])
	_act("up", [_k(KEY_W), _k(KEY_UP), _jb(JOY_BUTTON_DPAD_UP), _ja(JOY_AXIS_LEFT_Y, -1.0)])
	_act("down", [_k(KEY_S), _k(KEY_DOWN), _jb(JOY_BUTTON_DPAD_DOWN), _ja(JOY_AXIS_LEFT_Y, 1.0)])
	_act("jump", [_k(KEY_SPACE), _jb(JOY_BUTTON_A)])
	_act("attack", [_k(KEY_J), _mb(MOUSE_BUTTON_LEFT), _jb(JOY_BUTTON_X)])
	_act("special", [_k(KEY_K), _mb(MOUSE_BUTTON_RIGHT), _jb(JOY_BUTTON_Y)])
	_act("dash", [_k(KEY_SHIFT), _k(KEY_L), _jb(JOY_BUTTON_B)])
	_act("hook", [_k(KEY_F), _mb(MOUSE_BUTTON_MIDDLE), _jb(JOY_BUTTON_RIGHT_SHOULDER)])
	_act("interact", [_k(KEY_E), _jb(JOY_BUTTON_LEFT_SHOULDER)])
	_act("pause", [_k(KEY_ESCAPE), _jb(JOY_BUTTON_START)])
	_act("confirm", [_k(KEY_ENTER), _k(KEY_KP_ENTER), _k(KEY_SPACE), _jb(JOY_BUTTON_A)])
	_act("quit_menu", [_k(KEY_Q)])
	_act("map", [_k(KEY_TAB), _k(KEY_M), _jb(JOY_BUTTON_BACK)])
	# Seletor de Dobra (só na Câmara Central): 1–5 escolhem a forma; roda do mouse e gatilhos passam para a próxima
	for i in FORMAS.size():
		_act("forma_%d" % (i + 1), [_k(KEY_1 + i), _k(KEY_KP_1 + i)])
	_act("forma_prox", [_mbw(MOUSE_BUTTON_WHEEL_DOWN), _ja(JOY_AXIS_TRIGGER_RIGHT, 1.0)])
	_act("forma_ant", [_mbw(MOUSE_BUTTON_WHEEL_UP), _ja(JOY_AXIS_TRIGGER_LEFT, 1.0)])


func _act(n: String, evs: Array) -> void:
	if InputMap.has_action(n):
		InputMap.action_erase_events(n)
	else:
		InputMap.add_action(n, 0.35)
	for e in evs:
		InputMap.action_add_event(n, e)


func _k(code: Key) -> InputEventKey:
	var e := InputEventKey.new()
	e.physical_keycode = code
	return e


func _mb(b: MouseButton) -> InputEventMouseButton:
	var e := InputEventMouseButton.new()
	e.button_index = b
	return e


func _mbw(b: MouseButton) -> InputEventMouseButton:
	var e := InputEventMouseButton.new()
	e.button_index = b
	e.pressed = true
	return e


func _jb(b: JoyButton) -> InputEventJoypadButton:
	var e := InputEventJoypadButton.new()
	e.button_index = b
	return e


func _ja(axis: JoyAxis, v: float) -> InputEventJoypadMotion:
	var e := InputEventJoypadMotion.new()
	e.axis = axis
	e.axis_value = v
	return e


func _unhandled_input(event: InputEvent) -> void:
	match state:
		"menu":
			if not transitioning:
				menu.handle(event)
		"level":
			if transitioning:
				return
			if bench_panel.active:
				bench_panel.handle(event)
				return
			if log_panel.active:
				log_panel.handle(event)
				return
			if hud.map_open:
				if event.is_action_pressed("map") or event.is_action_pressed("pause"):
					close_map()
				return
			if get_tree().paused and hud.paused_shown:
				match hud.pause_input(event):
					"resume":
						toggle_pause()
					"map":
						hud.paused_shown = false
						open_map()
					"logs":
						hud.paused_shown = false
						paused_for_logs = true
						log_panel.show_archive()
					"menu":
						save_now()
						show_menu()
				return
			if event.is_action_pressed("pause"):
				toggle_pause()
			elif event.is_action_pressed("map"):
				open_map()
			elif event is InputEventMouseButton and event.pressed and seletor_ativo():
				# a roda do mouse não passa pelo "just_pressed" (aperta e solta no mesmo quadro): trata o evento aqui
				if event.button_index == MOUSE_BUTTON_WHEEL_DOWN:
					_forma_passo(1)
				elif event.button_index == MOUSE_BUTTON_WHEEL_UP:
					_forma_passo(-1)
		"victory":
			if event.is_action_pressed("confirm"):
				close_victory()
			elif event.is_action_pressed("pause"):
				save_now()
				show_menu()


# ---------------------------------------------------------------- fluxo
func _on_menu(action: String) -> void:
	match action:
		"new":
			SaveGame.erase()
			start_game(false)
		"continue":
			start_game(true)
		"preview_umbra":
			start_preview()
		"preview_camara":
			start_preview("camara")
		"quit":
			quit_game()


var paused_for_logs := false


func open_bench() -> void:
	if transitioning:
		return
	get_tree().paused = true
	hud.set_prompt("")
	bench_panel.open()


func read_log(id: String) -> void:
	get_tree().paused = true
	log_panel.show_log(id)
	save_now()


func _on_panel_closed() -> void:
	if paused_for_logs:
		paused_for_logs = false
		hud.open_pause()
		hud.paused_shown = true
		return
	get_tree().paused = false
	if interact_target != null and is_instance_valid(interact_target) and interact_target.player_near:
		hud.set_prompt(interact_target.prompt)


func apply_upgrades() -> void:
	if is_instance_valid(player):
		var new_max := 5 + Upgrades.extra_hp(self)
		player.hp += new_max - player.max_hp
		player.max_hp = new_max


func save_now() -> void:
	if preview or (not auto.is_empty() and not auto.has("save")):
		return
	SaveGame.write(self)


func open_map() -> void:
	hud.map_open = true
	get_tree().paused = true
	AudioMgr.sfx("ui_ok", Vector2.INF, -3.0, 0.0)


func close_map() -> void:
	hud.map_open = false
	get_tree().paused = false
	AudioMgr.sfx("ui_volta", Vector2.INF, -3.0, 0.0)


func _track_rooms() -> void:
	if level == null or not is_instance_valid(player):
		return
	var pp := player.global_position + Vector2(0, -20)
	for r in level.data.get("rooms", []):
		if (r[1] as Rect2).has_point(pp):
			var key := level.id + ":" + String(r[0])
			if not visited.has(key):
				visited[key] = true


func _reset_progress() -> void:
	visited = {}
	modules = {}
	upgrades = {}
	events = {}
	installed = {}
	portal_cal = {}
	cells = 0
	deaths = 0
	play_time = 0.0
	fragments = 0
	frags = {}
	terminals = {}
	collected = {}
	boss_done = {}


func show_menu() -> void:
	state = "menu"
	menu.refresh()
	AudioMgr.music("menu")
	get_tree().paused = false
	Engine.time_scale = 1.0
	_clear_world()
	hud.visible = false
	hud.reset()
	menu.visible = true
	fade_rect.color = Color(0, 0, 0, 0)
	transitioning = false


func start_game(from_save := false) -> void:
	if transitioning:
		return
	transitioning = true
	preview = false
	_reset_progress()
	checkpoint_level = "lab"
	checkpoint_pos = LevelData.get_level("lab")["spawn"]
	var d := SaveGame.read() if from_save else {}
	if not d.is_empty():
		checkpoint_level = String(d.get("level", "lab"))
		var pz: Array = d.get("pos", [checkpoint_pos.x, checkpoint_pos.y])
		checkpoint_pos = Vector2(float(pz[0]), float(pz[1]))
		terminals = SaveGame.to_set(d.get("terminals", []))
		collected = SaveGame.to_set(d.get("collected", []))
		boss_done = SaveGame.to_set(d.get("boss_done", []))
		visited = SaveGame.to_set(d.get("visited", []))
		modules = SaveGame.to_set(d.get("modules", []))
		upgrades = d.get("upgrades", {})
		frags = SaveGame.fragment_set(d)   # saves antigos: deduz de boss_done + fragments
		events = SaveGame.to_set(d.get("events", []))
		# saves de antes da v0.7: quem já saiu do laboratório não revive a Fuga do Eco
		if checkpoint_level != "lab" or not frags.is_empty():
			events["fuga_lab"] = true
		fragments = frags.size()
		installed = SaveGame.to_set(d.get("installed", []))
		portal_cal = SaveGame.portal_cal_set(d, frags)
		cells = int(d.get("cells", 0))
		deaths = int(d.get("deaths", 0))
		play_time = float(d.get("play_time", 0.0))
	await _fade_to(Color(0, 0, 0, 1), 0.5)
	menu.visible = false
	hud.visible = true
	hud.reset()
	load_level(checkpoint_level, checkpoint_pos, true)
	await _fade_to(Color(0, 0, 0, 0), 0.9)
	transitioning = false


## Prévias do menu, sem ler nem gravar o save: Umbra (com os três primeiros fragmentos) e a Câmara Central
## (com os quatro instalados no Receptáculo). Existem enquanto Nivária (Caio) não liga a campanha até o fim.
func start_preview(lid := "umbra") -> void:
	if transitioning:
		return
	transitioning = true
	_reset_progress()
	preview = true
	var fs := ["verdamia", "deserto", "nivaria"] if lid == "umbra" else ["verdamia", "deserto", "nivaria", "umbra"]
	for f in fs:
		frags[f] = true
		installed[f] = true
		portal_cal[f] = true
	fragments = frags.size()
	modules["arpao"] = true
	events["fuga_lab"] = true
	for f in ["forma_automato", "forma_espectro", "forma_yeti"]:
		if lid == "camara":
			events[f] = true
	checkpoint_level = lid
	checkpoint_pos = LevelData.get_level(lid)["spawn"]
	await _fade_to(Color(0, 0, 0, 1), 0.5)
	menu.visible = false
	hud.visible = true
	hud.reset()
	load_level(lid, checkpoint_pos, true)
	_form_banner()
	await _fade_to(Color(0, 0, 0, 0), 0.9)
	transitioning = false


func _clear_world() -> void:
	if cena != null and is_instance_valid(cena):
		cena.queue_free()          # uma cena não atravessa a troca de fase
		cena = null
		Engine.time_scale = 1.0
		hud.visible = true
	for c in world.get_children():
		world.remove_child(c)
		c.queue_free()
	level = null
	player = null
	cam = null
	interact_target = null


func load_level(id: String, pos: Vector2, show_title: bool) -> void:
	_clear_world()
	var d: Dictionary = LevelData.get_level(id)
	var arq := LevelData.scene_path(id)
	level = load(arq).instantiate() if arq != "" else Level.new()   # Laboratório e Verdâmia: cenas prontas
	level.main = self
	level.id = id
	level.data = d
	if level.montada:
		level.preparar()      # referências e estado salvo, antes de os nós da cena ficarem prontos
	world.add_child(level)
	player = Player.new()
	player.main = self
	player.level = level
	player.form = d["form"]
	player.position = pos
	level.add_player(player)
	cam = Camera2D.new()
	var b: Rect2 = d["bounds"]
	cam.limit_left = int(b.position.x)
	cam.limit_top = int(b.position.y)
	cam.limit_right = int(b.end.x)
	cam.limit_bottom = int(b.end.y)
	world.add_child(cam)
	cam.zoom = Vector2(1.1, 1.1)
	cam.ignore_rotation = false
	cam.make_current()
	cam.position = _cam_target()
	cam.reset_smoothing()
	state = "level"
	AudioMgr.music(MUSIC.get(String(d["theme"]), "laboratorio"))
	hud.set_prompt("")
	hud.hide_tip()
	if show_title:
		hud.show_title(d["name"], d["sub"])


func _cam_target() -> Vector2:
	if cena != null and is_instance_valid(cena) and cena.cam_pos != Vector2.INF:
		return cena.cam_pos
	if player == null:
		return Vector2.ZERO
	var look := 0.0
	if player.is_on_floor() and Input.is_action_pressed("down") and absf(player.velocity.x) < 5.0:
		look = 140.0
	var tg := player.global_position + Vector2(player.facing * 70.0, -165.0 + look)
	if player.spec != null and player.spec.down != Vector2.DOWN:
		# Espectro invertido ou numa Corrente lateral: a câmera segue o referencial dele
		# (invertido, o corpo pende do teto e a câmera espelha: mostra o teto e o chão lá embaixo)
		tg = player.global_position - player.spec.down * 165.0 + player.spec.side() * player.facing * 70.0
	if level != null and level.boss_active:
		if level.boss_cam != Vector2.INF:
			return level.boss_cam
		tg.x = 4380.0
	return tg


func _process(delta: float) -> void:
	if state == "level" and not get_tree().paused:
		play_time += delta
		_track_rooms()

	if cam != null and is_instance_valid(player):
		cam.position = cam.position.lerp(_cam_target(), 1.0 - exp(-delta * 6.0))
		# Correntes laterais de Umbra: a câmera gira para o "para baixo" da zona ficar embaixo na tela
		var rot_alvo: float = player.spec.cam_angle() if player.spec != null else 0.0
		cam.rotation = lerp_angle(cam.rotation, rot_alvo, 1.0 - exp(-delta * 7.0))
		cam.offset = Vector2(randf_range(-1, 1), randf_range(-1, 1)) * shake
	shake = move_toward(shake, 0.0, delta * 45.0)
	_auto_process(delta)


func toggle_pause() -> void:
	var p := not get_tree().paused
	if p:
		hud.open_pause()
	AudioMgr.sfx("ui_ok" if p else "ui_volta", Vector2.INF, 0.0, 0.0)
	get_tree().paused = p
	hud.paused_shown = p


func _fade_to(c: Color, dur: float) -> void:
	var tw := create_tween()
	tw.tween_property(fade_rect, "color", c, dur)
	await tw.finished


func add_shake(v: float) -> void:
	if not Settings.shake:
		return
	shake = maxf(shake, v)


func hitstop(d: float) -> void:
	if _hitstop:
		return
	_hitstop = true
	Engine.time_scale = 0.05
	await get_tree().create_timer(d, true, false, true).timeout
	Engine.time_scale = 1.0
	_hitstop = false


# ---------------------------------------------------------------- eventos de jogo
func on_player_hurt() -> void:
	AudioMgr.sfx("dano")
	hud.damage()
	add_shake(11.0)
	hitstop(0.09)


func on_player_died() -> void:
	if transitioning:
		return
	transitioning = true
	deaths += 1
	AudioMgr.sfx("morte")
	await get_tree().create_timer(1.0).timeout
	await _fade_to(Color(0, 0, 0, 1), 0.6)
	load_level(checkpoint_level, checkpoint_pos, false)
	hud.notice("Daymon se recompõe na Estação de Recarga...")
	await _fade_to(Color(0, 0, 0, 0), 0.7)
	transitioning = false


func hazard_respawn(pos: Vector2) -> void:
	if transitioning:
		return
	transitioning = true
	player.controls_locked = true
	await get_tree().create_timer(0.15).timeout
	await _fade_to(Color(0, 0, 0, 1), 0.25)
	if is_instance_valid(player):
		player.global_position = pos
		player.velocity = Vector2.ZERO
		player.knock_t = 0.0
		cam.position = _cam_target()
		cam.reset_smoothing()
	await _fade_to(Color(0, 0, 0, 0), 0.3)
	if is_instance_valid(player):
		player.controls_locked = false
	transitioning = false


func set_checkpoint(pos: Vector2) -> void:
	checkpoint_level = level.id
	checkpoint_pos = pos + Vector2(0, -10)
	player.hp = player.max_hp
	AudioMgr.sfx("estacao")
	save_now()
	hud.notice("Integridade restaurada · Ponto de retorno salvo")


func add_cells(n: int) -> void:
	cells += n
	hud.pulse_cells()


func open_calibration(portal: Node, pattern := "verdamia") -> void:
	if transitioning:
		return
	calib_portal = portal
	state = "calib"
	get_tree().paused = true
	hud.set_prompt("")
	calib.open(pattern)


func _on_calib_done(ok: bool) -> void:
	get_tree().paused = false
	state = "level"
	if ok:
		AudioMgr.sfx("calibra_ok")
	if not is_instance_valid(calib_portal):
		return
	if ok and calib.pattern in ["deserto", "nivaria", "umbra"]:
		# D02 passo 9: o diafragma abre, mas só o último E começa a viagem
		portal_cal[calib.pattern] = true
		calib_portal.arm(calib.pattern)
		if calib.pattern == "deserto":
			hud.say(["IRIS: \"Sinal travado. O Deserto está do outro lado. Quando estiver pronto, atravesse.\""])
		elif calib.pattern == "umbra":
			hud.say(["IRIS: \"Travado. Não tem chão do outro lado, Daymon. Tem um avesso.\"",
				"IRIS: \"O traje vai fazer o que puder. Fique longe de qualquer luz.\""])
		else:
			hud.say(["IRIS: \"Sinal travado. Do outro lado faz quarenta graus negativos. O traje vai se adaptar.\""])
		save_now()
	elif ok:
		portal_cal[calib_portal.target] = true
		calib_portal.activate()
		await get_tree().create_timer(0.7).timeout
		enter_portal(calib_portal.target, calib_portal.global_position)
	else:
		calib_portal.refresh_state()
		if calib_portal.player_near:
			hud.set_prompt(calib_portal.prompt)


# ---------------------------------------------------------------- Arco de Dobra (D02)
## O que o Arco do Hélix faz agora: destino mostrado, estado visual e texto do E.
func portal_action() -> Dictionary:
	if not frags.has("verdamia"):
		return {"target": "verdamia", "state": "sinal", "prompt": "[E] Calibrar o portal"}
	if installed.is_empty():
		return {"target": "verdamia", "state": "bloqueado", "prompt": "[E] Portal sem energia"}
	var tg := "verdamia"
	if not frags.has("deserto"):
		tg = "deserto"
	elif installed.has("deserto") and not frags.has("nivaria"):
		tg = "nivaria"
	elif installed.has("nivaria") and not frags.has("umbra"):
		tg = "umbra"
	return {"target": tg, "state": "sinal", "prompt": "[E] Escolher destino"}


func portal_interact(portal: Portal) -> void:
	if transitioning:
		return
	if not frags.has("verdamia"):
		open_calibration(portal)
	elif installed.is_empty():
		hud.say(["IRIS: \"Sem energia para outra travessia. Instale o fragmento no Receptáculo, ao lado do portal.\""])
	else:
		calib_portal = portal
		state = "dest"
		get_tree().paused = true
		hud.set_prompt("")
		var items := [{"id": "verdamia", "nome": "Verdâmia", "status": "estável"}]
		items.append({"id": "deserto", "nome": "Deserto de Ferrugem",
			"status": "calibrado" if portal_cal.has("deserto") else "sinal fraco · calibração necessária"})
		var pick := 1 if not frags.has("deserto") else 0
		if installed.has("deserto"):
			items.append({"id": "nivaria", "nome": "Nivária",
				"status": "calibrado" if portal_cal.has("nivaria") else "sinal frio · calibração necessária"})
			if not frags.has("nivaria"):
				pick = 2
		if installed.has("nivaria"):
			items.append({"id": "umbra", "nome": "Umbra",
				"status": "calibrado" if portal_cal.has("umbra") else "sinal invertido · calibração necessária"})
			if not frags.has("umbra"):
				pick = 3
		dest_select.open(items, pick)


func _on_dest_chosen(choice: String) -> void:
	get_tree().paused = false
	state = "level"
	var portal: Portal = calib_portal
	if choice == "" or not is_instance_valid(portal):
		if is_instance_valid(portal):
			portal.refresh_state()
		return
	if choice in ["deserto", "nivaria", "umbra"] and not portal_cal.has(choice):
		portal.target = choice
		open_calibration(portal, choice)
		return
	portal.arm(choice)
	if choice == "verdamia":
		# Verdâmia é estável: atravessa direto
		await get_tree().create_timer(0.5).timeout
		enter_portal("verdamia", portal.global_position)


## Fragmento recuperado e ainda não instalado ("" se nenhum).
func pending_install() -> String:
	for f in Receptacle.ORDER:
		if frags.has(f) and not installed.has(f):
			return f
	return ""


func install_fragment(f: String, rec: Node) -> void:
	installed[f] = true
	AudioMgr.sfx("modulo", Vector2.INF, 0.0, 0.0)
	add_shake(7.0)
	checkpoint_level = level.id
	checkpoint_pos = rec.global_position + Vector2(-60, -10)
	if is_instance_valid(player):
		player.hp = player.max_hp
	if level.portal != null:
		level.portal.refresh_state()
	if f == "verdamia":
		hud.show_banner("FRAGMENTO INSTALADO · 1/4", "O Arco de Dobra ganhou energia para outra travessia")
		hud.say(["IRIS: \"Com um fragmento na máquina, consigo separar os sinais...\"",
			"IRIS: \"Há um segundo: calor, metal, ferrugem. E uma fábrica que ainda funciona sozinha.\"",
			"IRIS: \"Escolha o destino no portal. O sinal do Deserto é fraco: vamos ter de calibrar.\""])
		collected["log_09"] = true
		hud.notice("Registro novo: Análise de IRIS — segundo sinal (Pausa → Registros)")
	elif f == "deserto":
		hud.show_banner("FRAGMENTO INSTALADO · 2/4", "A Máquina de Dobra está mais estável")
		hud.say(["IRIS: \"Dois fragmentos. O terceiro sinal é frio, muito frio: uma noite que não termina.\"",
			"IRIS: \"Os picos de lá estão perdendo calor para alguma coisa. Acho que é o fragmento.\"",
			"IRIS: \"Escolha Nivária no portal. Vamos ter de calibrar de novo.\""])
		collected["log_10"] = true
		hud.notice("Registro novo: Análise de IRIS — terceiro sinal (Pausa → Registros)")
	elif f == "umbra":
		hud.show_banner("FRAGMENTO INSTALADO · 4/4", "A Máquina de Dobra está completa")
		hud.say(["IRIS: \"Os quatro. A Câmara Central está liberada.\"",
			"IRIS: \"E o sinal do Eco... está lá dentro, Daymon. Esperando você.\""])
		save_now()
		await get_tree().create_timer(4.0, false).timeout
		if level != null and level.id == "lab":
			level.open_camara_rift(true)      # a fenda para a Câmara Central (fase final)
			hud.say(["IRIS: \"A Máquina rasgou um caminho até a Câmara Central. Atravesse quando estiver pronto.\""])
		return
	elif f == "nivaria":
		hud.show_banner("FRAGMENTO INSTALADO · 3/4", "A Máquina de Dobra quase completa")
		hud.say(["IRIS: \"Três fragmentos. O último sinal... não é um sinal, Daymon. É um buraco.\"",
			"IRIS: \"Fica entre os universos, por onde as fraturas passam. Chamei de Umbra.\"",
			"IRIS: \"A onda está invertida. Vamos ter de calibrar ao contrário.\""])
	else:
		hud.show_banner("FRAGMENTO INSTALADO · %d/4" % installed.size(), "A Máquina de Dobra está mais estável")
	save_now()


func enter_portal(target: String, portal_pos: Vector2) -> void:
	if transitioning:
		return
	transitioning = true
	player.controls_locked = true
	if level != null and level.fuga != null:
		level.fuga.finish()           # o Eco se desfaz; a fuga fica registrada
	player.start_warp(portal_pos + Vector2(0, -80))
	AudioMgr.sfx("portal")
	add_shake(14.0)
	await get_tree().create_timer(0.9).timeout
	await _fade_to(Color(0.85, 0.95, 1.0, 1.0), 0.45)
	var sp := arrival_point(target)
	checkpoint_level = target
	checkpoint_pos = sp
	load_level(target, sp, true)
	save_now()
	_form_banner()
	if level.arrival_rift != null and level.arrival_rift.global_position.distance_to(sp) < 260.0:
		level.arrival_rift.open_now()
		level.arrival_rift.close_anim()     # a fenda de chegada se fecha atrás do jogador
	await _fade_to(Color(0.85, 0.95, 1.0, 0.0), 1.4)
	fade_rect.color = Color(0, 0, 0, 0)
	transitioning = false
	if target == "lab" and pending_install() != "":
		hud.say(["IRIS: \"Bem-vindo de volta. Leve o fragmento até o Receptáculo da Máquina.\"",
			"IRIS: \"Sem ele, o portal não tem força para outra travessia.\""])


## Onde o jogador aparece ao atravessar para cada universo.
func arrival_point(target: String) -> Vector2:
	var d: Dictionary = LevelData.get_level(target)
	if target == "lab":
		return Vector2(6470, 680)
	if d.has("return_rift") and frags.has(target):
		return Vector2(d["return_rift"].x - 50.0, d["return_rift"].y - 10.0)
	return d["spawn"]


func _form_banner() -> void:
	if level != null and level.id == "camara":
		return            # na Câmara Central a forma é escolhida no Seletor de Dobra (o HUD mostra a roda)
	match player.form:
		"lince":
			hud.show_banner("NOVA FORMA: LINCE-VAGALUME", "Pulo duplo  ·  Salto de parede  ·  Garras  ·  Clarão")
		"inverno":
			var first := not events.has("forma_inverno")
			events["forma_inverno"] = true
			hud.show_banner("CAMADA POLAR" if first else "NIVÁRIA · CAMADA POLAR",
				"Arpão de Fase (F)  ·  Estabilizador  ·  Pulso Térmico (clique direito / K)")
			if first:
				hud.say(["IRIS: \"Temperatura externa crítica. Ativando camada polar.\"",
					"IRIS: \"Golpes de frio vão cobrir o traje de geada. Se congelar, aqueça as resistências: Pulso Térmico.\""])
		"automato":
			var first := not events.has("forma_automato")
			events["forma_automato"] = true
			hud.show_banner("NOVA FORMA: AUTÔMATO" if first else "FORMA: AUTÔMATO",
				"Ímã de Fase (F)  ·  Rebitadeira  ·  Pulso Magnético  ·  Arranque")
		"espectro":
			var first := not events.has("forma_espectro")
			events["forma_espectro"] = true
			hud.show_banner("NOVA FORMA: ESPECTRO" if first else "UMBRA · ESPECTRO",
				"Inversão (K)  ·  Atravessar (Shift)  ·  Toque Drenante (J)  ·  Eclipse (F)")
			if first:
				player.spec.play_transform()
				hud.say(["IRIS: \"Assinatura física... instável. Daymon, você está virando sombra.\"",
					"IRIS: \"Fique longe da luz. E se o chão acabar, procure o teto.\""])
		"yeti":
			var first := not events.has("forma_yeti")
			events["forma_yeti"] = true
			hud.show_banner("NOVA FORMA: YETI" if first else "FORMA: YETI",
				"Bola de neve (clique esquerdo, mira)  ·  Chute giratório (clique direito)  ·  Pesado")
		_:
			hud.show_banner("FORMA HUMANA", "Estabilizador de Fase  ·  Arpão de Fase")


# ---------------------------------------------------------------- Seletor de Dobra (Câmara Central)
## Liberado depois que os quatro fragmentos entram na Máquina (events["seletor"]), só nas fases com "seletor".
func seletor_ativo() -> bool:
	return level != null and bool(level.data.get("seletor", false)) and events.has("seletor") \
		and is_instance_valid(player) and not player.dead and not player.warping and not transitioning \
		and not (level.camara != null and level.camara.seletor_travado)


func _forma_passo(d: int) -> void:
	var i := FORMAS.find(player.form)
	trocar_forma(FORMAS[posmod(i + d, FORMAS.size())])


## Troca instantânea de forma (roteiro 7.3): um Player novo assume o lugar do antigo com a mesma posição,
## velocidade, Integridade, energia e invulnerabilidade. Inclusive no ar: a velocidade é preservada.
func trocar_forma(nova: String, forcar := false) -> void:
	if not forcar and (not seletor_ativo() or seletor_cd > 0.0 or player.controls_locked):
		return
	if nova == player.form or not FORMAS.has(nova):
		return
	var old: Player = player
	var c := old.global_position + Vector2(0, -31)          # centro do corpo antigo
	if old.spec != null:
		c = old.spec.center()
	var np := Player.new()
	np.main = self
	np.level = level
	np.form = nova
	var h: float = {"human": 62.0, "automato": 62.0, "lince": 34.0, "yeti": 76.0, "espectro": Espectro.H}[nova]
	# os pés ficam embaixo do mesmo centro; trocando no chão, a forma nova continua apoiada no chão
	np.position = c + Vector2(0, h / 2.0)
	if old.is_on_floor() and (old.spec == null or old.spec.down == Vector2.DOWN):
		np.position = old.global_position
	level.entities.remove_child(old)
	level.add_player(np)
	np.hp = old.hp
	np.max_hp = old.max_hp
	np.energy = old.energy
	np.velocity = old.velocity
	np.facing = old.facing
	np.inv = maxf(old.inv, 0.25)
	np.last_safe = old.last_safe
	np.air_dash = old.air_dash
	np.aim = old.aim
	np.use_mouse = old.use_mouse
	player = np
	if interact_target != null and is_instance_valid(interact_target):
		hud.set_prompt(interact_target.prompt)
	old.queue_free()
	seletor_cd = SELETOR_CD
	seletor_t = 0.0
	var col: Color = FORMA_COR[nova]
	AudioMgr.sfx("forma_" + nova, Vector2.INF, -2.0, 0.0)
	# flash de troca (EC106): uma fileira por forma, centrada no corpo antigo
	UmArt.efeito(level.fx, "EC106_troca", FORMAS.find(nova), 6, 512, 512, 6, Vector2(256, 256), 0.284375, 1000.0 / 60.0, c)
	Fx.burst(level.fx, c, Color(col, 0.8), 10, 240, 0.35, 0.05, 0)
	if nova == "espectro":
		np.spec.transform_t = 0.0
	if level.camara != null:
		level.camara.on_forma(nova)


func gain_module(id: String) -> void:
	modules[id] = true
	AudioMgr.sfx("modulo", Vector2.INF, 0.0, 0.0)
	add_shake(6.0)
	if id == "arpao":
		hud.show_banner("MÓDULO OBTIDO: ARPÃO DE FASE", "F, botão do meio do mouse ou RB: se puxa até ganchos  ·  aperte de novo no ar para encadear")
	save_now()


func gain_core() -> void:
	upgrades["hp"] = int(upgrades.get("hp", 0)) + 1
	AudioMgr.sfx("modulo", Vector2.INF, 0.0, 0.0)
	if is_instance_valid(player):
		player.max_hp += 1
		player.hp = player.max_hp
	hud.show_banner("NÚCLEO DE UPGRADE", "+1 de Integridade máxima")
	save_now()


func boss_defeated() -> void:
	boss_done[level.id] = true
	hud.notice("A Rainha Micélia recua para as raízes...")


## Fragmento recuperado (D02 passo 1): sem tela de vitória. Controles travam ~3 s, o cristal
## entra no Traje, o HUD acende, o letreiro aparece e o jogo salva. Depois a fenda de retorno se abre.
func collect_fragment(at := Vector2.INF) -> void:
	var lid: String = level.id if level != null else ""
	if frags.has(lid):
		return   # um fragmento por fase: nunca conta duas vezes
	frags[lid] = true
	fragments = frags.size()
	AudioMgr.sfx("cura", Vector2.INF, 2.0)
	add_shake(10.0)
	if is_instance_valid(player):
		player.controls_locked = true
		player.velocity = Vector2.ZERO
	hud.show_banner("FRAGMENTO RECUPERADO · %d/4" % fragments, "O Traje Âncora absorveu o fragmento")
	if at != Vector2.INF:
		checkpoint_level = lid
		checkpoint_pos = at
	elif is_instance_valid(player):
		checkpoint_level = lid
		checkpoint_pos = player.global_position + Vector2(0, -10)
	save_now()
	await get_tree().create_timer(3.0, false).timeout
	if level == null or level.id != lid:
		return
	if is_instance_valid(player):
		player.controls_locked = false
	level.open_return_rift(true)
	if lid == "deserto":
		hud.say(["IRIS: \"Segundo fragmento estável. A porta da Câmara abriu, e a fenda atrás dela leva de volta ao Hélix.\"",
			"IRIS: \"Instale-o no Receptáculo: há outro sinal esperando.\""])
	elif lid == "nivaria":
		# Nivária não termina mais o jogo: o terceiro fragmento abre o caminho para Umbra (Fase 4)
		hud.say(["IRIS: \"Terceiro fragmento estável. Olhe o céu, Daymon: está clareando.\"",
			"IRIS: \"Leve-o ao Receptáculo. Falta um sinal, e ele não se parece com nenhum outro.\""])
	elif lid == "umbra":
		hud.say(["IRIS: \"Quarto fragmento. Daymon... aquilo tinha o seu rosto.\"",
			"IRIS: \"A fenda leva de volta ao Hélix. E acho que ele também está indo para lá.\""])
	else:
		hud.say(["IRIS: \"Sinal estável. O fragmento abriu um caminho de volta ao Hélix. Quando estiver pronto, atravesse.\""])


## Fim da versão atual (fragmento do Deserto): resumo por cima do jogo; ENTER continua, ESC vai ao menu.
func show_victory() -> void:
	state = "victory"
	AudioMgr.music("menu")
	if is_instance_valid(player):
		player.controls_locked = true
	hud.show_victory()


func close_victory() -> void:
	if hud.victory_t < 1.0:
		return
	hud.victory = false
	state = "level"
	if is_instance_valid(player):
		player.controls_locked = false
	if level != null:
		AudioMgr.music(MUSIC.get(String(level.data["theme"]), "laboratorio"))


# ---------------------------------------------------------------- automação (testes)
var phys_t := 0.0


func _physics_process(delta: float) -> void:
	if state == "level" and not get_tree().paused:
		# Seletor de Dobra: lido no passo da física, como os outros comandos do jogador
		seletor_cd = maxf(0.0, seletor_cd - delta)
		seletor_t += delta
		if seletor_ativo():
			for i in FORMAS.size():
				if Input.is_action_just_pressed("forma_%d" % (i + 1)):
					trocar_forma(FORMAS[i])
			if Input.is_action_just_pressed("forma_prox"):
				_forma_passo(1)
			elif Input.is_action_just_pressed("forma_ant"):
				_forma_passo(-1)
	if auto.is_empty():
		return
	phys_t += delta
	if auto.has("act"):
		for spec in String(auto["act"]).split(";"):
			var p := spec.split("@")
			if p.size() != 2:
				continue
			var rng := p[1].split("-")
			var on := phys_t >= float(rng[0]) and phys_t < float(rng[1])
			var was: bool = _auto_pressed.get(spec, false)
			if on != was:
				if on:
					Input.action_press(p[0])
				else:
					Input.action_release(p[0])
				var in_menu := state == "menu" or get_tree().paused
				if p[0] in ["confirm", "pause", "quit_menu", "map"] or (in_menu and p[0] in ["up", "down", "left", "right"]):
					var ev := InputEventAction.new()
					ev.action = p[0]
					ev.pressed = on
					Input.parse_input_event(ev)
			_auto_pressed[spec] = on


func _parse_args() -> void:
	for a in OS.get_cmdline_user_args():
		var kv := a.split("=", true, 1)
		if kv.size() == 2:
			auto[kv[0]] = kv[1]
		else:
			auto[a] = "1"
	if Nivaria.direct_play and auto.is_empty():
		# F6 em fases/nivaria.tscn: entra direto na fase, com o Arpão, sem salvar e sem fechar sozinho
		auto = {"level": "nivaria", "arpao": "1"}


func _auto_process(delta: float) -> void:
	if auto.is_empty():
		return
	auto_t += delta
	if auto.has("calib") and state == "level" and auto_t > 0.5 and not auto.has("_c"):
		auto["_c"] = 1
		open_calibration(level.portal)
	if auto.has("boss") and level != null and level.boss != null and not auto.has("_b") and auto_t > 0.3:
		auto["_b"] = 1
		level.start_boss()
	if auto.has("killboss") and level != null and level.boss != null and level.boss_active and not auto.has("_kb") and auto_t > float(auto["killboss"]):
		auto["_kb"] = 1
		level.boss.take_hit(999, level.boss.global_position)
	if auto.has("victory") and not auto.has("_v") and auto_t > 0.3:
		auto["_v"] = 1
		show_victory()
	if auto.has("pause") and not auto.has("_p") and auto_t > 0.3:
		auto["_p"] = 1
		toggle_pause()
	if auto.has("trigger") and level != null and not auto.has("_tr") and auto_t > 0.1:
		auto["_tr"] = 1
		level.trigger(String(auto["trigger"]))
	if auto.has("visitall") and level != null:
		for r in level.data.get("rooms", []):
			visited[level.id + ":" + String(r[0])] = true
	if auto.has("god") and is_instance_valid(player):
		player.inv = 60.0
	if auto.has("trace") and is_instance_valid(player) and int(auto_t * 20) != int((auto_t - delta) * 20):
		print("T ", snappedf(auto_t, 0.01), " pos=", player.global_position.round(), " vel=", player.velocity.round(), " hook=", player.hook != null, " cand=", player.hook_candidate() != null)
	# só fecha sozinho quando pedem (at=) ou quando é para tirar uma captura (shot=)
	if not auto.has("at") and not auto.has("shot"):
		return
	var at := float(auto.get("at", "2.0"))
	if auto_t >= at and not auto.has("_done"):
		auto["_done"] = 1
		if is_instance_valid(player):
			print("STATE pos=", player.global_position, " hp=", player.hp, "/", player.max_hp, " energy=", player.energy,
				" cells=", cells, " terminals=", terminals.keys(), " state=", state, " enemies=",
				get_tree().get_nodes_in_group("enemies").size(), " aim=", player.aim, " mouse=", player.use_mouse,
				" anim=", str(player.body_spr.animation) if player.body_spr != null else "-",
				" armrot=", snappedf(player.arm_pivot.rotation, 0.01) if player.arm_pivot != null else 0.0,
				" sons=", AudioMgr.inst.played, " faltando=", AudioMgr.inst.cache.values().count(null), " musica=", AudioMgr.inst.current_track)
		if auto.has("shot"):
			var img := get_viewport().get_texture().get_image()
			img.save_png(String(auto["shot"]))
		quit_game()
