class_name Cena
extends CanvasLayer
## Cutscene curta dentro da fase: faixas pretas, câmera guiada, falas na faixa de baixo e um título opcional.
## O jogador fica parado. Segurar E pula a cena inteira (as etapas "chama" rodam mesmo assim, na ordem,
## para o estado do jogo nunca depender de ver a cena). Uso:
##   Cena.tocar(main, [
##       {"cam": Vector2(2560, -480), "zoom": 1.0, "t": 1.2},       # leva a câmera até lá em t s
##       {"fala": "IRIS: \"...\""},                                    # espera E, pulo ou 4 s
##       {"espera": 0.6},
##       {"chama": func(): ...},                                       # roda na hora (ou ao pular)
##       {"titulo": ["ATO II", "Quatro Mundos"]},
##       {"tremor": 12.0}, {"lento": 0.3, "t": 0.8},                    # câmera lenta por t s (tempo real)
##       {"quadro": "CC70_painel_1", "t": 6.0, "de": [Vector2(957, 542), 1.04], "para": [Vector2(898, 566), 1.09],
##        "fala": "..."},                                              # quadro de história na tela inteira
##   ], func(): ...)                                                   # ao terminar

signal terminou

const FAIXA := 0.11          # altura de cada faixa preta, em fração da tela
const PULAR_T := 0.9         # segurar E por isso pula a cena

var main
var etapas: Array = []
var i := -1
var et := 0.0
var cam_pos := Vector2.INF
var cam_de := Vector2.ZERO
var cam_para := Vector2.ZERO
var cam_dur := 0.0
var zoom_de := 1.0
var zoom_para := 1.0
var zoom_alvo := -1.0
var fala := ""
var fala_t := 0.0
var titulo: Array = []
var titulo_t := -1.0
var faixa_k := 0.0
var pular_t := 0.0
var saindo := false
var tela: Control
var lento_t := 0.0
var quadro := ""             # quadro de história em tela (some com um esmaecimento quando a etapa acaba)
var quadro_e: Dictionary = {}
var quadro_t := 0.0
var quadro_a := 0.0


static func tocar(m, lista: Array, ao_fim := Callable()) -> Cena:
	var c := Cena.new()
	c.main = m
	c.etapas = lista
	if ao_fim.is_valid():
		c.terminou.connect(ao_fim)
	m.add_child(c)
	return c


func _ready() -> void:
	layer = 8
	process_mode = Node.PROCESS_MODE_PAUSABLE
	tela = Control.new()
	tela.set_anchors_preset(Control.PRESET_FULL_RECT)
	tela.mouse_filter = Control.MOUSE_FILTER_IGNORE
	tela.draw.connect(_draw_tela)
	add_child(tela)
	main.cena = self
	if main.cam != null:
		cam_pos = main.cam.position
		zoom_alvo = main.cam.zoom.x
	_trava(true)
	_proxima()


var _travado_antes := false


## Trava o jogador durante a cena e devolve, no fim, o estado de antes (quem já estava travado continua travado).
func _trava(on: bool) -> void:
	var p = main.player
	if p != null and is_instance_valid(p):
		if on:
			_travado_antes = p.controls_locked
			p.controls_locked = true
			p.velocity.x = 0.0
		else:
			p.controls_locked = _travado_antes
	main.hud.visible = not on


func _proxima() -> void:
	i += 1
	et = 0.0
	fala = ""
	if i >= etapas.size():
		_fim()
		return
	var e: Dictionary = etapas[i]
	if e.has("cam"):
		cam_de = main.cam.position if main.cam != null else e["cam"]
		cam_para = e["cam"]
		cam_dur = float(e.get("t", 1.0))
		zoom_de = main.cam.zoom.x if main.cam != null else 1.0
		zoom_para = float(e.get("zoom", zoom_de))
	elif e.has("quadro"):
		quadro = e["quadro"]
		quadro_e = e
		quadro_t = 0.0
		fala = String(e.get("fala", ""))
		fala_t = 0.0
		AudioMgr.sfx("modulo", Vector2.INF, -12.0, 0.0)
	elif e.has("fala"):
		fala = e["fala"]
		fala_t = 0.0
	elif e.has("chama"):
		(e["chama"] as Callable).call()
		_proxima()
	elif e.has("titulo"):
		titulo = e["titulo"]
		titulo_t = 0.0
		_proxima()
	elif e.has("tremor"):
		main.add_shake(float(e["tremor"]))
		_proxima()
	elif e.has("lento"):
		Engine.time_scale = float(e["lento"])
		lento_t = float(e.get("t", 0.6))
		_proxima()
	elif e.has("som"):
		AudioMgr.sfx(e["som"], Vector2.INF, float(e.get("db", 0.0)), 0.0)
		_proxima()


func _process(dt: float) -> void:
	# dt real (a câmera lenta não atrasa a própria cena)
	var real := dt / maxf(Engine.time_scale, 0.05)
	et += real
	faixa_k = move_toward(faixa_k, 0.0 if saindo else 1.0, real * 3.0)
	if titulo_t >= 0.0:
		titulo_t += real
		if titulo_t > 3.2:
			titulo_t = -1.0
	if lento_t > 0.0:
		lento_t -= real
		if lento_t <= 0.0:
			Engine.time_scale = 1.0
	if saindo:
		if faixa_k <= 0.0:
			queue_free()
		tela.queue_redraw()
		return
	# segurar E pula tudo
	if Input.is_action_pressed("interact"):
		pular_t += real
		if pular_t >= PULAR_T:
			_pular()
			return
	else:
		pular_t = 0.0
	var em_quadro := i < etapas.size() and (etapas[i] as Dictionary).has("quadro")
	quadro_a = move_toward(quadro_a, 1.0 if em_quadro else 0.0, real * 2.5)
	if quadro_a <= 0.0 and not em_quadro:
		quadro = ""
	if i < etapas.size():
		var e: Dictionary = etapas[i]
		if e.has("quadro"):
			quadro_t += real
			fala_t += real
			var dur := float(e.get("t", 5.0))
			var avanca2 := Input.is_action_just_pressed("jump") or Input.is_action_just_pressed("confirm")
			if quadro_t >= dur or (avanca2 and quadro_t > 0.6):
				_proxima()
		elif e.has("cam"):
			var k := clampf(et / maxf(cam_dur, 0.01), 0.0, 1.0)
			var s := k * k * (3.0 - 2.0 * k)
			cam_pos = cam_de.lerp(cam_para, s)
			zoom_alvo = lerpf(zoom_de, zoom_para, s)
			if k >= 1.0:
				_proxima()
		elif e.has("fala"):
			fala_t += real
			var avanca := Input.is_action_just_pressed("jump") or Input.is_action_just_pressed("confirm")
			if (avanca and fala_t > 0.4) or fala_t > float(e.get("t", 4.0)):
				_proxima()
		elif e.has("espera"):
			if et >= float(e["espera"]):
				_proxima()
	if main.cam != null and zoom_alvo > 0.0:
		main.cam.zoom = Vector2(zoom_alvo, zoom_alvo)
	tela.queue_redraw()


func _pular() -> void:
	# roda o que muda o estado (chama) e larga o resto
	for k in range(i + 1, etapas.size()):
		var e: Dictionary = etapas[k]
		if e.has("chama"):
			(e["chama"] as Callable).call()
	i = etapas.size()
	_fim()


func _fim() -> void:
	if saindo:
		return
	saindo = true
	Engine.time_scale = 1.0
	fala = ""
	titulo_t = -1.0
	if main.cena == self:
		main.cena = null
	_trava(false)
	terminou.emit()


func _draw_tela() -> void:
	var sz := tela.get_viewport_rect().size
	if quadro != "" and quadro_a > 0.0:
		tela.draw_rect(Rect2(Vector2.ZERO, sz), Color(0, 0, 0, quadro_a))
		var dur := float(quadro_e.get("t", 5.0))
		UmArt.quadro(tela, quadro, sz, quadro_t / dur, quadro_e.get("de", [Vector2(960, 540), 1.04]),
			quadro_e.get("para", [Vector2(960, 540), 1.08]), quadro_a)
	var h := sz.y * FAIXA * faixa_k
	tela.draw_rect(Rect2(0, 0, sz.x, h), Color(0, 0, 0))
	tela.draw_rect(Rect2(0, sz.y - h, sz.x, h), Color(0, 0, 0))
	if fala != "":
		var a := clampf(fala_t / 0.25, 0.0, 1.0)
		var cor := Color(0.88, 0.96, 1.0, a)
		if fala.begins_with("ECO"):
			cor = Color(1.0, 0.78, 0.95, a)
		# quebra em linhas dentro da faixa de baixo (falas longas não são cortadas)
		var f := Art.font()
		var larg := sz.x * 0.76
		var alt := f.get_multiline_string_size(fala, HORIZONTAL_ALIGNMENT_CENTER, larg, 20).y
		var y0 := sz.y - h + maxf(4.0, (h - alt) * 0.5) + f.get_ascent(20)
		tela.draw_multiline_string_outline(f, Vector2(sz.x * 0.12, y0), fala, HORIZONTAL_ALIGNMENT_CENTER, larg, 20, 3, 4,
			Color(0, 0, 0, 0.8 * a))
		tela.draw_multiline_string(f, Vector2(sz.x * 0.12, y0), fala, HORIZONTAL_ALIGNMENT_CENTER, larg, 20, 3, cor)
	if titulo_t >= 0.0 and titulo.size() > 0:
		var ta := clampf(minf(titulo_t / 0.4, (3.2 - titulo_t) / 0.5), 0.0, 1.0)
		# faixa escura atrás do cartão: o título se lê por cima de qualquer cenário
		tela.draw_rect(Rect2(0, sz.y * 0.4 - 50, sz.x, 116), Color(0.01, 0.01, 0.03, 0.6 * ta))
		Art.text(tela, Vector2(0, sz.y * 0.4), titulo[0], 44, Color(1, 1, 1, ta), HORIZONTAL_ALIGNMENT_CENTER, sz.x, 6)
		if titulo.size() > 1:
			Art.text(tela, Vector2(0, sz.y * 0.4 + 48), titulo[1], 20, Color(0.85, 0.9, 1.0, ta * 0.9), HORIZONTAL_ALIGNMENT_CENTER, sz.x, 4)
	if not saindo:
		var dica := "Segure E para pular" if pular_t <= 0.0 else "Pulando..."
		Art.text(tela, Vector2(sz.x - 260, h * 0.35 + 4), dica, 13, Color(1, 1, 1, 0.45), HORIZONTAL_ALIGNMENT_RIGHT, 240, 0)
		if pular_t > 0.0:
			var c := Vector2(sz.x - 14, h * 0.35 + 12)
			tela.draw_arc(c, 7.0, -PI / 2, -PI / 2 + TAU * pular_t / PULAR_T, 20, Color(1, 1, 1, 0.8), 2.0, true)
