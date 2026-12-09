class_name Camara
extends Node2D
## Câmara Central, a fase final (roteiro, seção 7): o Hélix tomado pelas fraturas, a instalação dos quatro fragmentos,
## o Seletor de Dobra, a luta contra o Eco em três atos e a Inversão. Montada pelo código, com arte provisória até os
## lotes EC e CC chegarem.
##   corredor → instalação (4 soquetes; cada um soma um instrumento) → Ato I (Espelho) → Ato II (Quatro Mundos)
##   → Ato III (Colapso: o Poço da Máquina, com o vazio subindo) → golpe final humano → a Inversão (CcFinal).
## Cada ato é um ponto de retorno: os eventos "eco_ato1/2/3" guardam o que já foi vencido.

const CX := 2560.0                                   # centro da arena
const ARENA := Rect2(1760, -900, 1600, 900)
const ANEL := Vector2(CX, -480)                      # Máquina de Dobra: anel vertical de ~700 px
const ANEL_R := 320.0
const ECO_TOPO := Vector2(2230, -4070)
const ECO_CAIDO := Vector2(2330, -4070)
const POCO_INICIO := Vector2(2560, -960)
const ORDEM := ["verdamia", "deserto", "nivaria", "umbra"]
const COR := {"verdamia": Color("b6ff5a"), "deserto": Color("ffb347"), "nivaria": Color("ff8fd0"), "umbra": Color("9d6bff")}
const NOME := {"verdamia": "VERDÂMIA", "deserto": "FERRUMGRADO", "nivaria": "NIVÁRIA", "umbra": "UMBRA"}
const STEMS := {"base": "final_base", "verdamia": "final_verd", "deserto": "final_def", "nivaria": "final_niv", "umbra": "final_umb"}
const DOBRA_T := 14.0
const DOBRA_RAPIDA := 11.0
const TRANSICAO := 0.8
const VAZIO_VEL := 90.0
# Poço da Máquina (Ato III): começo de cada trecho, de baixo para cima, e a forma que ele pede
const SECOES := [[Vector2(2560, -960), "verdamia", "Lince: salto na parede entre os cogumelos"],
	[Vector2(2870, -1760), "deserto", "Autômato: o ímã puxa de um trilho ao outro (F)"],
	[Vector2(2870, -2480), "nivaria", "Yeti: pesado, não cai com as bolas de neve; ganchos de gelo (F)"],
	[Vector2(2800, -3200), "umbra", "Espectro: inverta para cair para cima (K)"]]

var level: Level
var main
var t := 0.0
var fase := "corredor"
var soquetes: Array = []
var eco: EcoFinal
var stems := {}
var stem_vol := {}
var portao: StaticBody2D = null
var alavanca: CcAlavanca = null
var anel_k := 0.0            # máquina ligada (0–1)
var rasgo_k := 0.0           # rasgo no centro do anel
var pisca := 0.0             # soquetes piscando (fim do Ato I)
# Ato II
var dobra_i := 0
var dobra_t := 0.0
var trans_t := 0.0
var voltas := 0
var duplas := false
var costura := CX
var spore_t := 0.0
var gelo_t := 0.0
var prensa_t := 0.0
var escuro: CanvasModulate
var escuro_on := false
var frente: Node2D           # o vazio do Ato III, desenhado na frente dos personagens
var luzes: Array = []        # PointLight2D das Lâmpadas e do Farol (dobra de Umbra)
var luz_jog: PointLight2D
var farol: PointLight2D
var eclipse_c := Vector2.INF
var eclipse_t := 0.0
# Ato III
var vazio_y := INF
var secao := 0
var seletor_travado := false
var _soq_t := [-1.0, -1.0, -1.0, -1.0]      # quando cada soquete do anel acendeu (CC51, ignição de 6 quadros)
var _inv_t := -1.0                          # começo da Inversão do anel (CC51, 10 quadros)
var final_n := 0
## Fundos de cada universo na dobra (Ato II) e no Poço (Ato III): a arte das próprias fases.
const FUNDOS := {
	"verdamia": ["res://assets/verdamia/fundo/bg_distante.png", "res://assets/verdamia/fundo/bg_intermediario.png"],
	"deserto": ["res://assets/deserto/fundo/DF202_fabrica.png"],
	"nivaria": ["res://assets/nivaria/Cenario 1.png"],
	"umbra": ["res://assets/umbra/UM50_vazio.webp", "res://assets/umbra/UM51_ilhas.webp"]}
static var _fundos := {}


# ------------------------------------------------------------------ layout
static func layout() -> Dictionary:
	var solids := [
		Rect2(-300, 0, 3780, 300),          # chão do corredor e da arena
		Rect2(-300, -440, 2000, 60),        # teto do corredor
		Rect2(1700, -960, 60, 800),         # parede esquerda da arena (a entrada fica em y −160 a 0)
		Rect2(1700, -960, 1780, 60),        # teto da arena (é o chão do Poço)
		Rect2(3360, -960, 120, 960),        # parede direita
		Rect2(1760, -560, 140, 20),         # poleiros (o Eco-Lince pousa neles; o Lince alcança)
		Rect2(3220, -560, 140, 20),
		# Poço da Máquina (Ato III): 900 × 3.600, quatro trechos
		Rect2(2050, -4600, 60, 3640),       # paredes
		Rect2(3010, -4600, 60, 3640),
		Rect2(2110, -1760, 364, 800),       # Verdâmia: chaminé de cogumelos (172 px: o Lince sobe saltando de parede em parede)
		Rect2(2646, -1760, 364, 800),
		Rect2(2600, -3490, 300, 30),        # Umbra: lajes soltas (290 px entre elas: só invertendo)
		Rect2(2250, -3780, 300, 30),
		Rect2(2110, -4070, 600, 40),        # topo: a máquina e a alavanca
		Rect2(2050, -4600, 1020, 60),       # teto do Poço
	]
	# beirais de mão única (o puxão do gancho atravessa por baixo e o corpo pousa em cima)
	var beirais := [
		Rect2(1990, -300, 260, 24),         # plataformas suspensas da arena: o Arpão puxa por baixo (gancho em cima)
		Rect2(2870, -300, 260, 24),
		Rect2(2400, -1940, 180, 20),        # Ferrumgrado: beirais sob os trilhos magnéticos
		Rect2(2740, -2120, 180, 20),
		Rect2(2400, -2300, 180, 20),
		Rect2(2740, -2480, 270, 20),
		Rect2(2370, -2660, 230, 20),        # Nivária: beirais de gelo (mais largos: o Yeti chega com embalo)
		Rect2(2720, -2840, 230, 20),
		Rect2(2370, -3020, 230, 20),
		Rect2(2600, -3200, 410, 24),
	]
	var hooks := [[Vector2(2120, -390)], [Vector2(3000, -390)]]      # ganchos sobre as plataformas da arena
	for h in [Vector2(2490, -2030), Vector2(2830, -2210), Vector2(2490, -2390), Vector2(2830, -2570),
			Vector2(2490, -2750), Vector2(2830, -2930), Vector2(2490, -3110), Vector2(2820, -3290)]:
		hooks.append([h])
	return {
		"theme": "camara", "form": "human", "name": "CÂMARA CENTRAL", "sub": "O Hélix fraturado",
		"bounds": Rect2(-300, -4700, 3780, 5000), "kill_y": 600.0,
		"spawn": Vector2(150, 0), "arrival_rift": Vector2(60, 0), "seletor": true,
		"solids": solids, "hazards": [], "hooks": hooks, "enemies": [], "terminals": [], "checkpoints": [],
		"benches": [Vector2(760, 0)],
		"signs": [
			[Vector2(420, 0), "O corredor da fuga do Eco, tomado pelas fraturas.\nA Câmara Central fica no fim."],
			[Vector2(1500, 0), "A Máquina de Dobra: quatro soquetes,\num para cada fragmento."],
			[Vector2(1840, 0), "Dois soquetes ficam nas plataformas:\nArpão de Fase (F) nos ganchos acima delas."],
		],
		"pickups": [["registro", Vector2(1180, -20), "log_17"]],
		"rooms": [["corredor", Rect2(-300, -440, 2000, 740), "Hélix fraturado"], ["camara", Rect2(1700, -960, 1780, 1260), "Câmara Central"],
			["poco", Rect2(2050, -4600, 1020, 3640), "Poço da Máquina"]],
		"camara": {
			"beirais": beirais,
			"soquetes": [Vector2(2330, 0), Vector2(2790, 0), Vector2(2120, -300), Vector2(3000, -300)],
			"alavanca": Vector2(2170, -4070),
			"lampadas": [Vector2(2120, -420), Vector2(3000, -420)],
		},
	}


@export var montada := false        # true na cena (scenes/fases/camara.tscn): os nós já estão na fase
@export var cfg: Dictionary = {}     # dados da Câmara (Soquetes, Beirais, Lâmpadas, alavanca); a cena refaz o que tem nó


# ------------------------------------------------------------------ montagem
func _ready() -> void:
	main = level.main
	z_index = -8
	if montada:
		_ligar()
	else:
		cfg = level.data["camara"]
		_montar()
	for i in 4:
		if main.events.has("cc_soq_%d" % i):
			soquetes[i].encaixar(String(main.events["cc_soq_%d" % i]), false)
	_stems()
	frente.draw.connect(_draw_vazio)
	if main.events.has("jogo_completo"):
		fase = "fim"
		anel_k = 1.0
		return
	if main.events.has("cc_instalado"):
		anel_k = 1.0
		rasgo_k = 1.0
		_fecha_portao()
		_retoma.call_deferred()
	queue_redraw()


## Montagem pelo código (sem a cena, ou para gerar scenes/fases/camara.tscn em tools/gerar_cenas_finais.gd).
func _montar() -> void:
	var d: Dictionary = cfg
	for i in d["soquetes"].size():
		var s := CcSoquete.new()
		s.main = main
		s.camara = self
		s.idx = i
		s.theme = "camara"
		s.position = d["soquetes"][i]
		s.name = "Soquete_%d" % (i + 1)
		level.objects.add_child(s)
		soquetes.append(s)
	var nb := 0
	for r: Rect2 in d["beirais"]:
		var sb := StaticBody2D.new()
		sb.collision_layer = Player.ONEWAY_LAYER
		sb.collision_mask = 0
		var cs := CollisionShape2D.new()
		var rs := RectangleShape2D.new()
		rs.size = r.size
		cs.shape = rs
		cs.position = r.get_center()
		cs.one_way_collision = true
		cs.one_way_collision_margin = 8.0
		cs.name = "Colisao"
		sb.add_child(cs)
		nb += 1
		sb.name = "Beiral_%02d" % nb
		level.add_child(sb)
	escuro = CanvasModulate.new()
	escuro.color = Color.WHITE
	escuro.name = "Escuridao"
	add_child(escuro)
	var tex := _luz_tex()
	for c in d["lampadas"]:
		var l := PointLight2D.new()
		l.texture = tex
		l.texture_scale = 1.6
		l.energy = 1.3
		l.color = Color(1.0, 0.92, 0.7)
		l.position = c
		l.enabled = false
		l.name = "Lampada_%02d" % (luzes.size() + 1)
		add_child(l)
		luzes.append(l)
	farol = PointLight2D.new()
	farol.texture = _cone_tex()
	farol.energy = 1.1
	farol.color = Color(1.0, 0.9, 0.65)
	farol.position = Vector2(CX, -880)
	farol.offset = Vector2(0, 256)
	farol.enabled = false
	farol.name = "Farol"
	add_child(farol)
	luz_jog = PointLight2D.new()
	luz_jog.texture = tex
	luz_jog.texture_scale = 0.8
	luz_jog.energy = 0.7
	luz_jog.color = Color(0.5, 0.9, 1.0)
	luz_jog.enabled = false
	luz_jog.name = "LuzDoJogador"
	add_child(luz_jog)
	frente = Node2D.new()
	frente.z_index = 30
	frente.z_as_relative = false
	frente.name = "Frente"
	add_child(frente)
	eco = EcoFinal.new()
	eco.level = level
	eco.main = main
	eco.camara = self
	eco.visible = false
	eco.position = ANEL
	eco.name = "Eco"
	level.entities.add_child.call_deferred(eco)


## Cena pronta (montada = true): acha os nós da Câmara e refaz, a partir deles, o que o desenho lê dos dados
## (posições dos Soquetes, Beirais e Lâmpadas), para o que for mexido no editor valer também no desenho.
func _ligar() -> void:
	var soq := []
	for c in level.objects.get_children():
		if c is CcSoquete:
			soq.append(c)
	soq.sort_custom(func(a, b): return a.idx < b.idx)
	soquetes = soq
	cfg["soquetes"] = soq.map(func(x): return x.position)
	var beirais := []
	for c in level.get_children():
		if c is StaticBody2D and String(c.name).begins_with("Beiral"):
			var cs: CollisionShape2D = c.get_child(0)
			var sz: Vector2 = (cs.shape as RectangleShape2D).size
			beirais.append(Rect2(c.position + cs.position - sz / 2.0, sz))
	cfg["beirais"] = beirais
	escuro = get_node("Escuridao")
	farol = get_node("Farol")
	luz_jog = get_node("LuzDoJogador")
	# as texturas das luzes são geradas no código (não ficam guardadas na cena)
	var tex := _luz_tex()
	farol.texture = _cone_tex()
	luz_jog.texture = tex
	frente = get_node("Frente")
	luzes.clear()
	for c in get_children():
		if c is PointLight2D and String(c.name).begins_with("Lampada"):
			c.texture = tex
			luzes.append(c)
	cfg["lampadas"] = luzes.map(func(x): return x.position)
	for c in level.entities.get_children():
		if c is EcoFinal:
			eco = c
			eco.camara = self
	level.data["camara"] = cfg


## Volta ao ato em que o jogador estava (morte ou save no meio da luta).
func _retoma() -> void:
	await get_tree().create_timer(0.8, false).timeout
	if not main.events.has("eco_ato1"):
		_ato(1)
	elif not main.events.has("eco_ato2"):
		_ato(2)
	elif not main.events.has("eco_ato3"):
		_ato(3)
	else:
		_ato(3)
		_golpe_final_pronto()


func _stems() -> void:
	for k in STEMS:
		var ap := AudioStreamPlayer.new()
		ap.bus = "Musica"
		var path := AudioMgr.MUS_DIR + String(STEMS[k]) + ".ogg"
		if not ResourceLoader.exists(path):
			continue
		var st: AudioStream = load(path)
		if st is AudioStreamOggVorbis:
			(st as AudioStreamOggVorbis).loop = true
		ap.stream = st
		ap.volume_db = -80.0
		add_child(ap)
		stems[k] = ap
		stem_vol[k] = -80.0
	for k in stems:
		stems[k].play()


## Volume de cada camada do tema (dB), conforme a fase.
func _mix() -> Dictionary:
	var v := {"base": -6.0}
	for u in ORDEM:
		v[u] = -80.0
	match fase:
		"corredor", "instalacao":
			for s in soquetes:
				if s.universo != "":
					v[s.universo] = -3.0
			v["base"] = -10.0 if _instalados() == 0 else -5.0
		"ato1":
			v["base"] = -2.0
			for u in ORDEM:
				v[u] = -8.0
		"ato2":
			v["base"] = -2.0
			for u in ORDEM:
				v[u] = -20.0
			var a: String = dobra_em(CX - 1.0) if not duplas else String(ORDEM[dobra_i])
			if a != "":
				v[a] = 0.0
			if duplas:
				v[ORDEM[(dobra_i + 1) % 4]] = -2.0
		"ato3", "golpe":
			v["base"] = 0.0
			for u in ORDEM:
				v[u] = -2.0
		"inversao", "fim":
			v["base"] = -80.0
		"creditos":
			v["base"] = 0.0
			for u in ORDEM:
				v[u] = -1.0
	return v


func _instalados() -> int:
	var n := 0
	for s in soquetes:
		if s.universo != "":
			n += 1
	return n


## Ponto do anel ligado ao soquete i (o feixe sai do soquete até ele).
func anel_ponto(i: int) -> Vector2:
	var ang: float = [PI * 0.72, PI * 0.28, PI * 0.98, PI * 0.02][i]
	return ANEL + Vector2(cos(ang), sin(ang)) * ANEL_R


func _luz_tex() -> Texture2D:
	var g := Gradient.new()
	g.set_color(0, Color(1, 1, 1, 1))
	g.set_color(1, Color(1, 1, 1, 0))
	var gt := GradientTexture2D.new()
	gt.gradient = g
	gt.width = 256
	gt.height = 256
	gt.fill = GradientTexture2D.FILL_RADIAL
	gt.fill_from = Vector2(0.5, 0.5)
	gt.fill_to = Vector2(0.5, 0.0)
	return gt


## Cone do Farol (512 × 512, a ponta em cima no centro): imagem gerada uma vez.
func _cone_tex() -> Texture2D:
	var img := Image.create(256, 512, false, Image.FORMAT_RGBA8)
	for y in 512:
		for x in 256:
			var dx := absf(x - 128.0)
			var w := 6.0 + y * 0.22
			var a := clampf(1.0 - dx / w, 0.0, 1.0) * clampf(1.0 - y / 512.0, 0.0, 1.0) * 1.4
			img.set_pixel(x, y, Color(1, 1, 1, clampf(a, 0.0, 1.0)))
	return ImageTexture.create_from_image(img)


# ------------------------------------------------------------------ instalação
## C7 · Daymon instala o fragmento (CC60, 8 quadros): fica de frente para o soquete, a mão encaixa no quadro 6.
var _instalando := false


func instalar(s: CcSoquete) -> void:
	if fase not in ["corredor", "instalacao"] or _instalando:
		return
	var p: Player = main.player
	if p == null or p.form != "human":
		_encaixa(s)
		return
	_instalando = true
	p.facing = 1 if s.global_position.x >= p.global_position.x else -1
	p.global_position.x = s.global_position.x - 27.5 * p.facing     # a mão do quadro 6 no encaixe (62 px acima do piso)
	p.velocity = Vector2.ZERO
	p.controls_locked = true
	CcDaymon.tocar(p, "CC60_instalar", func(q: int):
		if q == 5:
			_encaixa(s), func():
		_instalando = false
		if main.cena == null and fase in ["corredor", "instalacao"]:
			p.controls_locked = false)


func _encaixa(s: CcSoquete) -> void:
	var u: String = ORDEM[_instalados()]
	s.encaixar(u, true)
	main.events["cc_soq_%d" % s.idx] = u
	AudioMgr.sfx("modulo", Vector2.INF, 0.0, 0.0)
	AudioMgr.sfx("forma_" + ENCAIXE_FORMA[u], Vector2.INF, -4.0, 0.0)
	main.add_shake(6.0)
	Fx.ring(level.fx, s.global_position + Vector2(0, -62), COR[u], 90, 0.5, 5)
	main.hud.show_banner("%s · %d/4" % [NOME[u], _instalados()], ["Flautas de Verdâmia", "Percussão de Ferrumgrado",
		"Sinos de vidro de Nivária", "O coral de Umbra"][ORDEM.find(u)])
	if _instalados() == 4:
		_maquina_liga()


const ENCAIXE_FORMA := {"verdamia": "lince", "deserto": "automato", "nivaria": "yeti", "umbra": "espectro"}
const FORMA_TXT := {"human": "Humano", "lince": "Lince", "automato": "Autômato", "yeti": "Yeti", "espectro": "Espectro"}


## Quarto fragmento: a máquina liga, o anel abre um rasgo e o Eco sai dele (C7).
func _maquina_liga() -> void:
	main.events["cc_instalado"] = true
	await get_tree().create_timer(0.8, false).timeout
	Cena.tocar(main, [
		{"cam": ANEL + Vector2(0, 60), "zoom": 0.95, "t": 1.2},
		{"chama": func():
			AudioMgr.sfx("portal_abre", Vector2.INF, 0.0, 0.0)
			main.add_shake(10.0)
			var tw := create_tween()
			tw.tween_property(self, "anel_k", 1.0, 1.4)
			tw.tween_property(self, "rasgo_k", 1.0, 1.0)},
		{"fala": "IRIS: \"Os quatro fragmentos estão na máquina. Ela está ligando...\"", "t": 2.6},
		{"espera": 0.4},
		{"chama": func():
			AudioMgr.sfx("eco_dobra", Vector2.INF, 0.0, 0.0)
			eco.visible = true
			eco.global_position = ANEL + Vector2(0, 20)
			var tw2 := create_tween()
			tw2.tween_property(eco, "global_position", Vector2(CX + 300.0, 0.0), 1.4).set_trans(Tween.TRANS_SINE)},
		{"tremor": 12.0},
		{"cam": Vector2(CX + 200.0, -200.0), "zoom": 1.25, "t": 1.4},
		{"fala": "ECO: \"Eu tenho a sua mente, Daymon. Só me falta o resto.\""},
		{"fala": "IRIS: \"Ele copia os seus movimentos e devolve os seus tiros. Atirar nele agora não adianta.\""},
		{"fala": "IRIS: \"Quando ele avançar para te agarrar, escape. Se ele errar, cai com o núcleo aberto.\""},
		{"cam": Vector2(CX, -400), "zoom": 0.78, "t": 0.9},
		{"chama": func():
			eco.global_position = Vector2(CX + 300.0, 0.0)
			rasgo_k = 1.0
			anel_k = 1.0
			_fecha_portao()},
		{"titulo": ["O ECO", "Ato I: Reflexo"]},
		{"espera": 1.6},
	], func(): _ato(1))


func _fecha_portao() -> void:
	if portao != null:
		return
	portao = StaticBody2D.new()
	portao.collision_layer = 1
	var cs := CollisionShape2D.new()
	var r := RectangleShape2D.new()
	r.size = Vector2(60, 160)
	cs.shape = r
	cs.position = Vector2(1730, -80)
	portao.add_child(cs)
	level.add_child(portao)


# ------------------------------------------------------------------ atos
func _ato(n: int) -> void:
	fase = "ato%d" % n
	eco.visible = true
	main.checkpoint_level = level.id
	main.checkpoint_pos = Vector2(2200, -10) if n < 3 else POCO_INICIO + Vector2(0, -10)
	main.save_now()
	level.boss = eco
	level.boss_active = true
	eco.comecar_ato(n)
	match n:
		1:
			level.boss_cam = Vector2(CX, -400)
			eco.global_position = Vector2(CX + 300.0, 0.0)
			seletor_travado = true
			if is_instance_valid(main.player) and main.player.form != "human":
				main.trocar_forma("human", true)
			main.hud.set_objetivo("Escape do agarrão e atire quando o Eco cair")
		2:
			level.boss_cam = Vector2(CX, -400)
			seletor_travado = false
			main.events["seletor"] = true
			_cena_mundo(0)
		3:
			_poco()


func fim_ato(n: int) -> void:
	main.events["eco_ato%d" % n] = true
	level.boss_active = false
	main.hud.set_objetivo("")
	match n:
		1:
			pisca = 3.0
			Cena.tocar(main, [
				{"cam": ANEL, "zoom": 0.95, "t": 0.8},
				{"tremor": 14.0},
				{"som": "rainha_ruge"},
				{"fala": "IRIS: \"A máquina está perdendo o controle! Os soquetes...\""},
				{"chama": func(): trans_t = 1.0},
				{"fala": "ECO: \"Você quebrou quatro mundos para chegar aqui. Eu vou te mostrar cada um deles.\""},
				{"fala": "IRIS: \"Ele está puxando os mundos para dentro da Câmara. Daymon, o Seletor liberou!\""},
				{"fala": "IRIS: \"Teclas 1 a 5 (ou a roda do mouse) trocam de forma na hora. Em cada mundo, só a forma de lá fere o Eco.\"", "t": 5.0},
				{"cam": Vector2(CX, -400), "zoom": 0.78, "t": 0.8},
			], func():
				if fase == "ato1":
					_ato(2))
		2:
			_luzes(false)
			Cena.tocar(main, [
				{"cam": Vector2(CX, -300), "zoom": 0.8, "t": 0.6},
				{"tremor": 16.0},
				{"som": "desaba"},
				{"fala": "IRIS: \"A Máquina está se abrindo para cima. Daymon, o chão!\"", "t": 2.4},
				{"chama": func():
					if fase == "ato2":
						_poco()},
			])
		3:
			fase = "fim_luta"
			main.save_now()
			Cena.tocar(main, [
				{"lento": 0.25, "t": 1.0},
				{"tremor": 20.0},
				{"cam": eco.center(), "zoom": 1.35, "t": 0.9},
				{"espera": 0.8},
				{"fala": "ECO: \"Se você fechar a máquina... eu fico sozinho de novo.\""},
				{"cam": Vector2(2560, -4200), "zoom": 0.95, "t": 0.9},
				{"chama": _golpe_final_pronto},
			])
## Ato III: o chão da arena se desfaz; Daymon sobe pelo Poço com o vazio subindo atrás.
func _poco() -> void:
	fase = "ato3"
	main.transitioning = true
	await main._fade_to(Color(0.9, 0.85, 1.0, 1.0), 0.5)
	var p: Player = main.player
	if is_instance_valid(p):
		if p.spec != null:
			p.spec.reset_gravity()
		p.global_position = POCO_INICIO
		p.velocity = Vector2.ZERO
	level.boss_cam = Vector2.INF
	eco.global_position = ECO_TOPO
	eco.comecar_ato(3)
	eco.visible = true
	level.boss_active = true
	secao = 0
	vazio_y = INF
	_luzes(false)
	main.cam.position = POCO_INICIO + Vector2(0, -200)
	main.cam.reset_smoothing()
	await main._fade_to(Color(0.9, 0.85, 1.0, 0.0), 0.7)
	main.transitioning = false
	# a câmera sobe o Poço inteiro até o colosso no topo e volta para Daymon
	Cena.tocar(main, [
		{"cam": POCO_INICIO + Vector2(0, -200), "zoom": 0.7, "t": 0.3},
		{"cam": ECO_TOPO + Vector2(170, -60), "zoom": 0.7, "t": 3.2},
		{"tremor": 10.0},
		{"fala": "ECO: \"Suba, Daymon. Venha buscar o que é seu.\""},
		{"cam": POCO_INICIO + Vector2(0, -165), "zoom": 0.95, "t": 1.4},
		{"fala": "IRIS: \"O vazio está subindo atrás de você! Cada trecho do Poço é um mundo: use a forma de cada um.\"", "t": 4.5},
		{"titulo": ["O ECO", "Ato III: Colapso"]},
		{"espera": 0.8},
	], func():
		vazio_y = POCO_INICIO.y + 420.0
		_aviso_secao(0))


func _aviso_secao(i: int) -> void:
	var s: Array = SECOES[i]
	var forma: String = ENCAIXE_FORMA[s[1]]
	main.hud.notice("%s  ·  %s" % [NOME[s[1]], s[2]])
	main.hud.set_objetivo("Suba o Poço  ·  %s: %s (tecla %d)" % [NOME[s[1]], FORMA_TXT[forma], main.FORMAS.find(forma) + 1])
## Topo do Poço: o Eco cai sobre a máquina, o Seletor volta para a forma humana e a máquina carrega a energia.
func _chegou_topo() -> void:
	if fase == "golpe":
		return
	fase = "golpe"
	vazio_y = INF
	seletor_travado = false
	main.trocar_forma("human", true)
	seletor_travado = true
	main.checkpoint_pos = Vector2(2600, -4080)
	main.save_now()
	Cena.tocar(main, [
		{"chama": eco.cair},
		{"cam": ECO_CAIDO + Vector2(120, -150), "zoom": 1.1, "t": 0.6},
		{"espera": 0.9},
		{"tremor": 18.0},
		{"fala": "IRIS: \"Ele caiu sobre a máquina! O núcleo está exposto.\""},
		{"fala": "IRIS: \"O Estabilizador aguenta as quatro cores. Tiro carregado, Daymon: a máquina te dá a energia.\""},
		{"cam": Vector2(2560, -4200), "zoom": 0.95, "t": 0.7},
	], func():
		main.hud.set_objetivo("Tiros carregados no núcleo do Eco (K ou clique direito)")
		main.hud.show_tip("Tiro carregado: K ou clique direito  ·  a máquina recarrega a energia"))
## Tiros carregados do golpe final: cada um com a arte da cor do próximo universo (EC106 Tiro, 1, 2, 3, 4, 1, 2).
func _veste_tiros() -> void:
	for b in level.fx.get_children():
		if b is Bullet and b.big and not b.has_meta("cc_tiro"):
			b.set_meta("cc_tiro", true)
			var linha := final_n % 4
			UmArt.efeito(b, "EC106_tiro", linha, 4, 512, 512, 4, Vector2(256, 256), UmArt.K, 1000.0 / 65.0, Vector2.ZERO,
				b.dir.angle(), 0, true)
			if b.g != null:
				b.g.modulate = Color(COR[ORDEM[linha]], 0.7)


## Cada tiro carregado no núcleo ganha a cor de um universo.
func tiro_final(n: int) -> void:
	final_n = n
	var u: String = ORDEM[(n - 1) % 4]
	Fx.ring(level.fx, eco.center(), COR[u], 140, 0.5, 6)
	Fx.burst(level.fx, eco.center(), COR[u], 26, 420, 0.6, 0.08, 200)
	AudioMgr.sfx("forma_" + ENCAIXE_FORMA[u], Vector2.INF, -3.0, 0.0)
	main.add_shake(10.0 + n * 2.0)
	# câmera lenta curta e um "soco" de zoom a cada acerto
	if main.cam != null:
		main.cam.zoom *= 1.12
	Engine.time_scale = 0.3
	get_tree().create_timer(0.35, true, false, true).timeout.connect(func():
		if main.cena == null:
			Engine.time_scale = 1.0)


func _golpe_final_pronto() -> void:
	fase = "fim_luta"
	vazio_y = INF
	seletor_travado = true
	main.hud.hide_tip()
	if eco.estado != "fim":
		eco.global_position = ECO_CAIDO
		eco.estado = "fim"
		eco.ato = 3
		eco.visible = true
	level.boss_active = false
	if alavanca == null:
		alavanca = CcAlavanca.new()
		alavanca.main = main
		alavanca.camara = self
		alavanca.theme = "camara"
		alavanca.position = level.data["camara"]["alavanca"]
		level.objects.add_child(alavanca)
	main.hud.say(["IRIS: \"A alavanca de inversão. Daymon... agora.\""])


## A alavanca: começa a Inversão (cena interativa, sem derrota).
## C8 · Daymon puxa a alavanca (CC60, 6 quadros; a manopla acompanha a mão) e é agarrado pelas costas (CC60,
## 4 quadros): então a tela vira a cena da Inversão.
func inversao() -> void:
	if fase == "inversao":
		return
	fase = "inversao"
	var p: Player = main.player
	p.controls_locked = true
	p.velocity = Vector2.ZERO
	main.hud.hide_tip()
	if alavanca != null and p.form == "human":
		p.facing = 1
		p.global_position.x = alavanca.global_position.x - 58.6
		var angs := [-0.5, -0.58, -0.69, -0.8]
		CcDaymon.tocar(p, "CC60_alavanca", func(q: int):
			if q >= 2:
				alavanca.angulo = angs[q - 2], func():
			main.add_shake(8.0)
			AudioMgr.sfx("eco_agarra", Vector2.INF, -4.0, 0.0)
			CcDaymon.tocar(p, "CC60_agarrado", Callable(), func(): _abre_final(), true))
		return
	_abre_final()


func _abre_final() -> void:
	var f := CcFinal.new()
	f.main = main
	f.camara = self
	main.hud.get_parent().get_parent().add_child(f)


# ------------------------------------------------------------------ Ato II: dobras
## Universo da arena no ponto x ("" durante a transição ou fora do Ato II).
func dobra_em(_x: float) -> String:
	if fase != "ato2" or trans_t > 0.0:
		return ""
	return ORDEM[dobra_i]


const DICA_MUNDO := {
	"verdamia": "Raízes sobem do chão e o Eco-Lince mergulha do poleiro. Suba ao poleiro com o pulo na parede, ou acerte-o quando cair.",
	"deserto": "A esteira empurra para a prensa e os martelos caem do teto. O ímã do Autômato arranca a placa do peito dele.",
	"nivaria": "O chão é gelo e a bola de neve vem rolando. O chute do Yeti devolve a bola nele.",
	"umbra": "Ele some na sombra e ataca por trás. A luz e o Eclipse do Espectro o revelam.",
}


## Cada mundo do Ato II começa com uma cena curta: a dobra, o nome do mundo e a forma que fere.
func _cena_mundo(i: int) -> void:
	dobra_i = i
	var u: String = ORDEM[i]
	var forma: String = ENCAIXE_FORMA[u]
	var tecla: int = main.FORMAS.find(forma) + 1
	eco.estado = "ciclo"
	eco.est_t = 99.0
	eco.exposto = 0.0
	trans_t = TRANSICAO * 2.0
	AudioMgr.sfx("eco_dobra", Vector2.INF, -2.0, 0.0)
	main.add_shake(8.0)
	main.hud.set_objetivo("%s: vire %s (tecla %d) e acerte o núcleo exposto do Eco" % [NOME[u], FORMA_TXT[forma], tecla])
	Cena.tocar(main, [
		{"cam": Vector2(CX, -400), "zoom": 0.78, "t": 0.4},
		{"espera": 0.9},
		{"titulo": [NOME[u], "Forma que fere: %s  ·  tecla %d" % [main.FORMA_NOME[forma], tecla]]},
		{"fala": "IRIS: \"" + DICA_MUNDO[u] + "\"", "t": 5.5},
	], func():
		if fase == "ato2" and dobra_i == i:
			eco.est_t = 0.6)


## Um acerto no Eco no Ato II: a cada HP_MUNDO acertos, o mundo seguinte.
func acerto_mundo(hp_restante: int) -> void:
	if fase != "ato2":
		return
	var feito := EcoFinal.HP_ATO[2] - hp_restante
	var mundo_novo := mini(3, floori(float(feito) / EcoFinal.HP_MUNDO))
	if mundo_novo > dobra_i:
		Fx.ring(level.fx, eco.center(), COR[ORDEM[dobra_i]], 140, 0.6, 6)
		_cena_mundo(mundo_novo)


func _ato2(dt: float, p: Player) -> void:
	trans_t = maxf(0.0, trans_t - dt)
	if main.cena != null:
		return
	if trans_t > 0.0:
		_luzes(false)
		return
	var u_p := dobra_em(p.global_position.x)
	_luzes(ORDEM[dobra_i] == "umbra" and not duplas)
	# esporos de Verdâmia: caem em arco
	spore_t -= dt
	if spore_t <= 0.0:
		spore_t = 1.3
		for u in _ativos():
			if u == "verdamia":
				var x := _x_em("verdamia")
				var eb := EnemyBullet.new()
				eb.position = Vector2(x, -870)
				eb.vel = Vector2(randf_range(-90, 90), 60)
				eb.grav = 380.0
				eb.delay = 0.6
				eb.radius = 9.0
				eb.sprite = "esporo_verde"
				eb.color = COR["verdamia"]
				eb.life = 4.0
				level.add_fx(eb)
			elif u == "nivaria":
				var x2 := _x_em("nivaria")
				var st := EnemyBullet.new()
				st.position = Vector2(x2, -880)
				st.vel = Vector2.ZERO
				st.grav = 1500.0
				st.delay = 0.75
				st.radius = 10.0
				st.color = Color(0.8, 0.9, 1.0)
				st.life = 2.0
				level.add_fx(st)
	# prensa no fim da esteira (Ferrumgrado)
	prensa_t -= dt
	if prensa_t <= 0.0 and dobra_em(3300.0) == "deserto":
		prensa_t = 3.2
		var g := CcGolpe.new()
		g.tipo = "prensa"
		g.rect = Rect2(3230, -900, 130, 900)
		g.aviso = 0.7
		g.dura = 0.5
		g.cor = COR["deserto"]
		level.add_fx(g)
	# esteira (empurra para a prensa) e gelo (escorrega): o Autômato não é empurrado; o Yeti não escorrega
	if p.is_on_floor() and p.global_position.y > -6.0:
		if u_p == "deserto" and p.form != "automato" and p.dash_t <= 0.0 and p.hook == null:
			p.position.x += 150.0 * dt
	p.accel_ground = 650.0 if (u_p == "nivaria" and p.form != "yeti") else (1700.0 if p.form == "yeti" else 4200.0)


func _ativos() -> Array:
	return [ORDEM[dobra_i], ORDEM[(dobra_i + 1) % 4]] if duplas else [ORDEM[dobra_i]]


## Um x aleatório dentro da metade da arena que é o universo u.
func _x_em(u: String) -> float:
	var a := ARENA.position.x + 40.0
	var b := ARENA.end.x - 40.0
	if duplas:
		if u == ORDEM[dobra_i]:
			b = maxf(a + 40.0, costura - 20.0)
		else:
			a = minf(b - 40.0, costura + 20.0)
	return randf_range(a, b)


func raizes(da_esquerda: bool) -> void:
	for i in 14:
		var x := ARENA.position.x + 20.0 + i * 112.0
		if not da_esquerda:
			x = ARENA.end.x - 132.0 - i * 112.0
		var g := CcGolpe.new()
		g.tipo = "raiz"
		g.rect = Rect2(x, -120, 112, 120)
		g.aviso = 0.5 + i * 0.09
		g.dura = 0.4
		g.cor = COR["verdamia"]
		level.add_fx(g)
	AudioMgr.sfx("raiz", Vector2.INF, -4.0, 0.0)


func esporos(c: Vector2) -> void:
	for i in 6:
		var eb := EnemyBullet.new()
		eb.position = c + Vector2(0, -20)
		var a := -PI * (0.15 + 0.7 * i / 5.0)
		eb.vel = Vector2(cos(a), sin(a)) * 420.0
		eb.grav = 700.0
		eb.radius = 8.0
		eb.sprite = "esporo_verde"
		eb.color = COR["verdamia"]
		eb.life = 2.5
		level.add_fx(eb)


func martelo(x: float) -> void:
	x = clampf(x, ARENA.position.x + 70.0, ARENA.end.x - 70.0)
	var g := CcGolpe.new()
	g.tipo = "martelo"
	g.rect = Rect2(x - 65.0, -900, 130, 900)
	g.aviso = 0.65
	g.dura = 0.35
	g.cor = COR["deserto"]
	level.add_fx(g)
	AudioMgr.sfx("martelo_carga", Vector2(x, -400), -4.0, 0.0)


func estacas(da_esquerda: bool, px: float) -> void:
	for i in 6:
		var x := px - 300.0 + i * 120.0 if da_esquerda else px + 300.0 - i * 120.0
		x = clampf(x, ARENA.position.x + 10.0, ARENA.end.x - 110.0)
		var g := CcGolpe.new()
		g.tipo = "estaca"
		g.rect = Rect2(x, -150, 100, 150)
		g.aviso = 0.45 + i * 0.16
		g.dura = 0.45
		g.cor = COR["nivaria"].lerp(Color.WHITE, 0.5)
		level.add_fx(g)


## Ato III: o Eco joga um destroço no jogador (sombra de aviso no chão).
func destroco(p: Player) -> void:
	var eb := EnemyBullet.new()
	eb.position = Vector2(p.global_position.x + p.velocity.x * 0.3, p.global_position.y - 520.0)
	eb.vel = Vector2.ZERO
	eb.grav = 1400.0
	eb.delay = 0.7
	eb.radius = 15.0
	eb.color = EcoFinal.MAGENTA
	eb.life = 3.0
	level.add_fx(eb)
	eco.arremessar()
	# aviso no ponto de impacto (EC106 Aviso): pulsa enquanto o destroço espera os 0,7 s para cair
	var av := UmArt.efeito(level.fx, "EC106_aviso", 0, 4, 512, 512, 4, Vector2(256, 256), UmArt.K, 1000.0 / 150.0,
		Vector2(eb.position.x, p.global_position.y), 0.0, 3, true)
	get_tree().create_timer(1.1).timeout.connect(av.queue_free)


# ------------------------------------------------------------------ luz (dobra de Umbra)
func _luzes(on: bool) -> void:
	escuro_on = on
	for l in luzes:
		l.enabled = on
	farol.enabled = on
	luz_jog.enabled = on


## O ponto está numa luz (Lâmpadas, Farol, Eclipse não conta)?
func na_luz(pt: Vector2) -> bool:
	if not farol.enabled and not (duplas and fase == "ato2"):
		return true
	for l in luzes:
		if pt.distance_to(l.position) < 200.0:
			return true
	var d := pt - farol.position
	var ang := Vector2.DOWN.rotated(farol.rotation)
	return d.length() < 950.0 and d.normalized().dot(ang) > cos(deg_to_rad(9.0))


## O Espectro pergunta a "umbra" da fase pelas Correntes e pelo Eclipse: na Câmara não há Correntes.
func corrente_at(_pt: Vector2) -> Vector2:
	return Vector2.DOWN


func eclipse(c: Vector2) -> void:
	eclipse_c = c
	eclipse_t = 4.0
	AudioMgr.sfx("eclipse", Vector2.INF, -2.0, 0.0)
	Fx.ring(level.fx, c, Color(UmArt.VAZIO[2], 0.9), 360, 0.45, 8)
	eco.eclipse_perto(c)


func on_forma(_f: String) -> void:
	pass


# ------------------------------------------------------------------ ciclo
func _physics_process(dt: float) -> void:
	t += dt
	pisca = maxf(0.0, pisca - dt)
	eclipse_t = maxf(0.0, eclipse_t - dt)
	var p: Player = level.player
	if p == null or not is_instance_valid(p) or p.dead:
		return
	if p.form == "human" and p.energy < 99.0 and fase in ["golpe", "fim_luta"]:
		p.energy = minf(99.0, p.energy + 40.0 * dt)          # a máquina recarrega o Estabilizador
	if fase == "golpe":
		_veste_tiros()
	match fase:
		"corredor":
			if p.global_position.x > ARENA.position.x + 30.0 and p.global_position.y > -920.0:
				fase = "instalacao"
				level.boss_cam = Vector2(CX, -400)
				main.hud.say(["IRIS: \"A Câmara Central. Quatro soquetes, quatro fragmentos.\"",
					"IRIS: \"O sinal do Eco está dentro da máquina, Daymon. Quando ela ligar, ele sai.\""])
		"instalacao":
			if p.global_position.x < ARENA.position.x - 40.0:
				fase = "corredor"
				level.boss_cam = Vector2.INF
		"ato2":
			_ato2(dt, p)
		"ato3":
			_ato3(dt, p)
	luz_jog.position = p.spec.center() if p.spec != null else p.global_position + Vector2(0, -30)
	if farol.enabled:
		farol.rotation = sin(t * 0.7) * 0.75


func _ato3(dt: float, p: Player) -> void:
	var y := p.global_position.y
	var s := 0
	for i in SECOES.size():
		if y <= SECOES[i][0].y + 6.0:
			s = i
	if s > secao:
		secao = s
		_aviso_secao(s)
	# o vazio sobe 90 px/s; perto do jogador, mais devagar (não pune quem está aprendendo)
	var gap := vazio_y - y
	var v := VAZIO_VEL if gap > 260.0 else VAZIO_VEL * 0.45
	vazio_y -= v * dt
	if y > vazio_y - 8.0 and not main.transitioning:
		var volta: Vector2 = SECOES[secao][0]
		p.hurt(p.global_position, 1)
		if p.hp > 0:
			vazio_y = volta.y + 420.0
			p.last_safe = volta
			if p.spec != null:
				p.spec.reset_gravity()
			main.hazard_respawn(volta)
	if y <= -4060.0 and p.global_position.x < 2700.0 and p.is_on_floor() and (p.spec == null or p.spec.gs > 0.0):
		_chegou_topo()


func _process(dt: float) -> void:
	# câmera: aberta na arena, normal no corredor e no Poço (numa cena, quem manda é a Cena)
	if main.cam != null and main.cena == null:
		var z := 1.1
		if level.boss_cam != Vector2.INF:
			z = 0.78
		elif fase in ["ato3", "golpe", "fim_luta", "inversao"]:
			z = 0.95
		main.cam.zoom = main.cam.zoom.lerp(Vector2(z, z), 1.0 - exp(-dt * 3.0))
	escuro.color = escuro.color.lerp(Color(0.16, 0.12, 0.26) if escuro_on else Color.WHITE, 1.0 - exp(-dt * 4.0))
	if frente != null:
		frente.queue_redraw()
	var mix := _mix()
	for k in stems:
		stem_vol[k] = move_toward(stem_vol[k], mix.get(k, -80.0), dt * 30.0)
		stems[k].volume_db = stem_vol[k]
	queue_redraw()


func parar_musica() -> void:
	for k in stems:
		stems[k].stop()


# ------------------------------------------------------------------ desenho (provisório até CC50–CC55)
func _draw() -> void:
	_draw_corredor()
	_draw_arena()
	_draw_poco()
	for r: Rect2 in level.data["solids"]:
		if r.position.y < -960.0 and not (r.position.y <= -4600.0 and r.size.x > 900.0):
			continue          # Poço (CC53): paredes, chaminé, lajes e patamar são arte; só o teto fica em bloco
		if r.end.x <= 1700.0 and r.position.y < -300.0:
			continue          # teto do corredor (CC54)
		_bloco(r)
	_draw_corredor_frente()
	_draw_poco_frente()
	for r: Rect2 in level.data["camara"]["beirais"]:
		if r.position.y < -960.0:
			continue          # beirais do Poço: peças da CC53
		var c2: Color = COR["deserto"] if r.position.y > -2560.0 else COR["nivaria"].lerp(Color.WHITE, 0.5)
		if r.position.y > -960.0:
			c2 = Color(0.45, 0.85, 1.0, 0.8)          # aço do Hélix na arena
		draw_rect(r, Color("1e2233"))
		draw_line(r.position, Vector2(r.end.x, r.position.y), c2, 3.0)
	if portao != null:
		var a := 0.55 + 0.2 * sin(t * 6.0)
		draw_rect(Rect2(1700, -160, 60, 160), Color(EcoFinal.MAGENTA, 0.25 * a))
		for i in 6:
			var y := -160.0 + i * 28.0 + fmod(t * 40.0, 28.0)
			draw_line(Vector2(1704, y), Vector2(1756, y), Color(EcoFinal.MAGENTA, a), 2.0)


## Universo da faixa do Poço em que y está ("" fora do Poço).
static func faixa_poco(y: float) -> String:
	if y >= -960.0:
		return ""
	if y >= -1760.0:
		return "verdamia"
	if y >= -2560.0:
		return "deserto"
	if y >= -3280.0:
		return "nivaria"
	return "umbra"


func _bloco(r: Rect2) -> void:
	var poco := r.position.y < -960.0
	var base := Color("141c28") if not poco else Color("161427")
	draw_rect(r, base)
	if poco and r.size.x > 60.0 and r.size.y > 60.0:
		# paredes do Poço: a rocha do próprio mundo, bem mais escura que o fundo da faixa
		var u := faixa_poco(r.get_center().y)
		if u != "":
			var janela := Rect2(2110, r.position.y, 900, r.size.y)
			for cam in FUNDOS[u]:
				_cobrir(_fundo_tex(cam), r, Color(0.26, 0.25, 0.3), janela)
			draw_line(Vector2(r.position.x, r.position.y), Vector2(r.position.x, r.end.y), Color(COR[u], 0.25), 2.0)
			draw_line(Vector2(r.end.x, r.position.y), r.end, Color(COR[u], 0.25), 2.0)
	draw_rect(Rect2(r.position, Vector2(r.size.x, minf(8.0, r.size.y))), Color("2c3e55") if not poco else Color("2c2650"))
	var borda := Color(0.45, 0.85, 1.0, 0.8) if not poco else Color(UmArt.BORDA, 0.8)
	draw_line(r.position, Vector2(r.end.x, r.position.y), borda, 2.0)
	if r.size.y <= 40.0:
		draw_line(Vector2(r.position.x, r.end.y), r.end, Color(borda, 0.4), 2.0)


## Corredor do Hélix fraturado (CC54, a 2×, importado a 0,5): parede em módulos de 512 px (faixa de 380 px de
## altura), fraturas diante dela e as ilhas de Umbra flutuando (±10 px). Teto, piso, porta e Receptáculo vêm na
## frente dos blocos (_draw_corredor_frente).
func _draw_corredor() -> void:
	draw_rect(Rect2(-300, -380, 2000, 380), Color("0a1220"))
	_repete_x(UmArt.tex("CC54_parede"), -300.0, 1700.0, -380.0, Rect2(0, 0, 512, 380))
	for q in [Vector2(170, -393), Vector2(725, -393), Vector2(1245, -393)]:
		_peca(UmArt.tex("CC54_fratura"), q, Vector2(128, 10))
	var ilhas := [["CC54_ilha_p", 300.0], ["CC54_ilha_m", 680.0], ["CC54_ilha_g", 1060.0], ["CC54_ilha_p", 1440.0]]
	for k in ilhas.size():
		var y := -230.0 + sin(t * 0.6 + k * 1.7) * 10.0
		_peca(UmArt.tex(ilhas[k][0]), Vector2(ilhas[k][1], y), Vector2(128, 120))


func _draw_corredor_frente() -> void:
	# teto: o topo do sólido (y −440) no eixo y 32 da peça; piso: apoio y 12 em y 0
	_repete_x(UmArt.tex("CC54_teto"), -300.0, 1700.0, -472.0, Rect2(0, 0, 512, 256))
	_repete_x(UmArt.tex("CC54_piso"), -300.0, 1700.0, -12.0, Rect2(0, 0, 512, 256))
	_peca(UmArt.tex("CC54_receptaculo"), Vector2(970, 0), Vector2(95, 221))
	_peca(UmArt.tex("CC54_porta"), Vector2(1730, 0), Vector2(128, 244))


## Repete a região src da textura na horizontal de x0 a x1, com o topo em y (corta a última cópia).
func _repete_x(tx: Texture2D, x0: float, x1: float, y: float, src: Rect2) -> void:
	if tx == null:
		return
	var x := x0
	while x < x1:
		var w := minf(src.size.x, x1 - x)
		draw_texture_rect_region(tx, Rect2(x, y, w, src.size.y), Rect2(src.position, Vector2(w, src.size.y)))
		x += src.size.x


## Uma peça inteira com o pivô (em px da textura importada) no ponto do mundo.
func _peca(tx: Texture2D, em: Vector2, pivo: Vector2, esc := 1.0, mod := Color.WHITE) -> void:
	if tx != null:
		draw_texture_rect(tx, Rect2(em - pivo * esc, tx.get_size() * esc), false, mod)


func _draw_arena() -> void:
	var r := ARENA
	# fundo da Câmara (CC50): pintado sobre o retângulo da arena a 0,5; no Ato III, a mesma sala escurecida
	var cc := "CC50_ato_iii" if fase in ["ato3", "golpe", "fim_luta", "inversao", "creditos", "fim"] else "CC50_camara"
	draw_texture_rect(UmArt.tex(cc), r, false)
	var u_bg := ""
	if fase == "ato2" and trans_t <= 0.0:
		u_bg = ORDEM[dobra_i]
	if u_bg != "":
		if duplas:
			_mundo(Rect2(r.position, Vector2(costura - r.position.x, r.size.y)), ORDEM[dobra_i])
			_mundo(Rect2(Vector2(costura, r.position.y), Vector2(r.end.x - costura, r.size.y)), ORDEM[(dobra_i + 1) % 4])
			draw_line(Vector2(costura, r.position.y), Vector2(costura, r.end.y), Color(1, 1, 1, 0.7), 3.0)
		else:
			_mundo(r, u_bg)
	# a Máquina de Dobra ao fundo (CC51): apoios, anel, os quatro soquetes e o rasgo no centro
	_maquina(ANEL, 1.0)
	if trans_t > 0.0 and fase == "ato2":
		# a dobra trocando de mundo (EC106 Dobra): as fendas nascem nas duas paredes e se encontram no meio
		var q := clampi(int((1.0 - trans_t / TRANSICAO) * 8.0), 0, 7)
		var meio_y := r.position.y + r.size.y * 0.5
		UmArt.draw_cell(self, "EC106_dobra", q, 1800, 1440, 8, Rect2(r.position.x, meio_y - 360.0, 900, 720))
		draw_set_transform(Vector2(r.end.x, 0), 0.0, Vector2(-1, 1))
		UmArt.draw_cell(self, "EC106_dobra", q, 1800, 1440, 8, Rect2(0, meio_y - 360.0, 900, 720))
		draw_set_transform(Vector2.ZERO)


static func _fundo_tex(caminho: String) -> Texture2D:
	if not _fundos.has(caminho):
		_fundos[caminho] = load(caminho)
	return _fundos[caminho]


## Cobre r com a textura sem distorcer (recorta o que sobra), presa embaixo e no centro: o "cover" do CSS.
## janela é o retângulo que a textura inteira ocupa (por padrão, a própria arena ou faixa).
func _cobrir(tx: Texture2D, r: Rect2, mod := Color.WHITE, janela := Rect2()) -> void:
	if tx == null:
		return
	var alvo := janela if janela.size != Vector2.ZERO else r
	var ts := tx.get_size()
	var esc := maxf(alvo.size.x / ts.x, alvo.size.y / ts.y)
	var tam := ts * esc
	var canto := Vector2(alvo.position.x + (alvo.size.x - tam.x) * 0.5, alvo.end.y - tam.y)
	var vis := Rect2(canto, tam).intersection(r)
	if vis.size.x <= 0.0 or vis.size.y <= 0.0:
		return
	draw_texture_rect_region(tx, vis, Rect2((vis.position - canto) / esc, vis.size / esc), mod)


## A arte de fundo do universo u sobre r (as camadas na ordem de FUNDOS).
func _fundo_mundo(r: Rect2, u: String, mod: Color, janela := Rect2()) -> void:
	draw_rect(r, Color(0.02, 0.02, 0.04))
	for cam in FUNDOS[u]:
		_cobrir(_fundo_tex(cam), r, mod, janela)


## O cenário de um universo dobrado sobre a arena (Ato II): a arte de fundo da própria fase, escurecida para
## os personagens e os soquetes continuarem na frente, e os perigos de cada dobra por cima.
func _mundo(r: Rect2, u: String) -> void:
	var c: Color = COR[u]
	var janela := ARENA
	match u:
		"verdamia":
			_fundo_mundo(r, u, Color(0.62, 0.66, 0.66), janela)
			draw_rect(Rect2(r.position.x, -14, r.size.x, 14), Color(c, 0.25))
		"deserto":
			_fundo_mundo(r, u, Color(0.72, 0.62, 0.58), janela)
			# esteira: setas andando para a prensa
			for i in int(r.size.x / 60.0) + 1:
				var x := r.position.x + fmod(i * 60.0 + t * 150.0, r.size.x)
				draw_colored_polygon(PackedVector2Array([Vector2(x, -12), Vector2(x + 14, -6), Vector2(x, 0)]), Color(c, 0.6))
			if r.has_point(Vector2(3300, -400)):
				draw_rect(Rect2(3230, -900, 130, 40), Color("6b3e24"))
		"nivaria":
			_fundo_mundo(r, u, Color(0.5, 0.55, 0.68), janela)
			for i in int(r.size.x / 90.0):
				var x := r.position.x + 30.0 + i * 90.0
				draw_colored_polygon(PackedVector2Array([Vector2(x - 12, -900), Vector2(x + 12, -900), Vector2(x, -860 - 10 * (i % 3))]),
					Color(0.75, 0.85, 1.0, 0.7))
			draw_rect(Rect2(r.position.x, -10, r.size.x, 10), Color(0.8, 0.9, 1.0, 0.35))
		"umbra":
			_fundo_mundo(r, u, Color(0.75, 0.75, 0.8), janela)
			for l in level.data["camara"]["lampadas"]:
				draw_circle(l, 10.0, Color(1.0, 0.92, 0.65))
				draw_line(l + Vector2(0, -10), l + Vector2(0, -60), Color("2c2650"), 3.0)
	Art.text(self, Vector2(r.position.x + 20.0, r.position.y + 40.0), NOME[u], 22, Color(c, 0.35), HORIZONTAL_ALIGNMENT_LEFT, -1, 0)


## A Máquina de Dobra (CC51) com o centro do anel em c e a escala e (1 na arena; menor no topo do Poço).
func _maquina(c: Vector2, e: float) -> void:
	_peca(UmArt.tex("CC51_apoios"), c + Vector2(0, 480.0 * e), Vector2(400, 290), e)
	var inv := fase in ["inversao", "creditos", "fim"] and e < 1.0
	if inv:
		if _inv_t < 0.0:
			_inv_t = t
		var q := clampi(int((t - _inv_t) / 0.0932), 0, 9)
		UmArt.draw_cell(self, "CC51_inversao", q, 1600, 1600, 5, Rect2(c - Vector2(400, 400) * e, Vector2(800, 800) * e))
		return
	_peca(UmArt.tex("CC51_anel"), c, Vector2(400, 400), e)
	for i in 4:
		var q2 := c + (anel_ponto(i) - ANEL) * e
		var u: String = soquetes[i].universo if i < soquetes.size() else ""
		var mod := Color.WHITE
		if pisca > 0.0 and fmod(t, 0.2) < 0.1:
			mod = Color(1.8, 1.8, 1.8)
		var d := Rect2(q2 - Vector2(64, 64) * e, Vector2(128, 128) * e)
		if u == "":
			_soq_t[i] = -1.0
			draw_texture_rect(UmArt.tex("CC51_soquete_apagado"), d, false, mod)
		else:
			if _soq_t[i] < 0.0:
				_soq_t[i] = t
			var f := clampi(int((t - _soq_t[i]) / 0.0825), 0, 5)
			UmArt.draw_cell(self, "CC51_soquete_" + String(ARTE_U.get(u, u)), f, 256, 256, 6, d, mod)
	# o rasgo: abrindo com rasgo_k (8 quadros) e depois a abertura em laço (6 quadros, 564 ms)
	if rasgo_k > 0.02:
		var dr := Rect2(c - Vector2(96, 160) * e, Vector2(192, 320) * e)
		if rasgo_k < 0.999:
			UmArt.draw_cell(self, "CC51_nucleo_rasgando", clampi(int(rasgo_k * 8.0), 0, 7), 384, 640, 8, dr)
		else:
			UmArt.draw_cell(self, "CC51_rasgo_aberto", int(t / 0.094) % 6, 384, 640, 6, dr)


## Poço da Máquina (CC53, a 2×, importado a 0,5): cada trecho repete a cada 800 px de baixo para cima, recortado no
## alto da faixa; paredes da máquina por cima, colares nas juntas.
const TRECHOS := [["verdamia", -1760.0, -960.0], ["ferrumgrado", -2560.0, -1760.0], ["nivaria", -3280.0, -2560.0], ["umbra", -4540.0, -3280.0]]
const ARTE_U := {"verdamia": "verdamia", "deserto": "ferrumgrado", "nivaria": "nivaria", "umbra": "umbra"}   # nome do mundo nas folhas CC5x


func _draw_poco() -> void:
	var r := Rect2(2110, -4540, 900, 3580)
	draw_rect(Rect2(2050, -4600, 1020, 3640), Color("0b0a16"))
	for f in TRECHOS:
		_repete_y(UmArt.tex("CC53_trecho_" + String(f[0])), 2110.0, float(f[1]), float(f[2]), Vector2(900, 800))
	_repete_y(UmArt.tex("CC53_paredes_maquina"), 2050.0, r.position.y, r.end.y, Vector2(1020, 800))


func _draw_poco_frente() -> void:
	for y in [-1760.0, -2560.0, -3280.0]:
		_peca(UmArt.tex("CC53_transicao"), Vector2(2050, y), Vector2(0, 64))
	for b: Rect2 in level.data["camara"]["beirais"]:
		if b.position.y >= -960.0:
			continue
		var nome := "CC53_beiral_ferrumgrado_%d" % roundi(b.size.x) if b.position.y > -2560.0 else "CC53_beiral_nivaria_%d" % roundi(b.size.x)
		_peca(UmArt.tex(nome), Vector2(b.get_center().x, b.position.y), Vector2(256, 24))
	for hk in level.data["hooks"]:
		var q: Vector2 = hk[0]
		if q.y > -960.0:
			continue                                  # ganchos da arena: o GrappleHook já se desenha
		_peca(UmArt.tex("CC53_trilho_magnetico" if q.y > -2560.0 else "CC53_gancho_gelo"), q, Vector2(128, 128))
	_peca(UmArt.tex("CC53_laje_umbra_chao"), Vector2(2750, -3490), Vector2(256, 26))
	_peca(UmArt.tex("CC53_laje_umbra_teto"), Vector2(2400, -3780), Vector2(256, 26))
	_peca(UmArt.tex("CC53_patamar_topo"), Vector2(2410, -4070), Vector2(320, 24))
	# a máquina do topo (CC51 a meia escala): é ela que gira na Inversão
	_maquina(Vector2(2400, -4070 - 240.0), 0.5)


## Repete a textura (tamanho tam no mundo) na vertical de baixo (y1) para cima, recortada em y0.
func _repete_y(tx: Texture2D, x: float, y0: float, y1: float, tam: Vector2) -> void:
	if tx == null:
		return
	var esc := tx.get_size() / tam
	var y := y1 - tam.y
	while y + tam.y > y0:
		var dest := Rect2(Vector2(x, y), tam)
		var vis := dest.intersection(Rect2(x, y0, tam.x, y1 - y0))
		if vis.size.y > 0.0:
			draw_texture_rect_region(tx, vis, Rect2((vis.position - dest.position) * esc, vis.size * esc))
		y -= tam.y


## O vazio subindo pelo Poço (EC106 Vazio): faixas de 900 × 720 que repetem na horizontal, com a crista
## 36 px abaixo do topo da faixa; abaixo dela, o corpo escuro até o fundo.
func _draw_vazio() -> void:
	if vazio_y == INF:
		return
	var q := int(t * 1000.0 / 150.0) % 6
	var topo := vazio_y - 36.0
	var x := 2050.0
	while x < 3070.0:
		UmArt.draw_cell(frente, "EC106_vazio", q, 1800, 1440, 6, Rect2(x, topo, 900, 720))
		x += 900.0
	frente.draw_rect(Rect2(2050, topo + 718.0, 1020, 1600), Color("07060f"))

