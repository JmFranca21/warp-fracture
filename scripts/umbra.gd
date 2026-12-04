class_name Umbra
extends Node2D
## Umbra, Fase 4 (roteiro: docs/fases/umbra_final/roteiro_fase4_e_final.md). A fase está em cena
## (scenes/fases/umbra.tscn, montada = true: os objetos são nós e _ligar() refaz as listas); layout() e _montar()
## continuam aqui para gerar a cena (tools/gerar_cenas_finais.gd) e para LevelData.sem_cena. Arte do lote UM
## (HANDOFF, seção 21): Margem do Vazio, Jardim de Faróis, Salão Torto, o Instante e o Coração de Umbra.
##
## Regra do universo (Exposição, roteiro 3.3): a luz direta enche o medidor (0,85/s); a sombra esvazia (1,2/s);
## cheio = 1 de dano, volta a 0,4. A luz é calculada por raio contra os sólidos (camada 1), não pelos pixels.
## Eclipse: por 4 s, nenhum ponto a até 360 px do centro conta como iluminado.

const EXPO_SOBE := 0.85
const EXPO_DESCE := 1.2
const ECLIPSE_R := 360.0
const ECLIPSE_T := 4.0
const G := 700.0              # altura do chão das ilhas principais

var level: Level
var main
var t := 0.0
var eclipse_c := Vector2.INF
var eclipse_t := 0.0
var luzes: Array = []         # nós com lit(pt) -> float e soon(pt) -> bool
var _iris_luz := false
var _iris_sombra := false
var motes: Node2D
var correntes: Array = []
var terreno: UmTerreno
@export var montada := false        # true na cena: os objetos já estão na fase (scenes/fases/umbra.tscn)
@export var cfg: Dictionary = {}     # o que fica em dados: Correntes e o Coração (Eco, Dobras, Membranas e Lâmpadas dele)
var amb: Texture2D


# ------------------------------------------------------------------ layout
## Dicionário da fase (mesmo formato das outras); os objetos próprios de Umbra vão em "umbra".
static func layout() -> Dictionary:
	var solids := [
		Rect2(-300, G, 820, 160),          # I0 chegada
		Rect2(600, G, 440, 160),           # I1 Lâmpada sobre o caminho (A1)
		Rect2(980, 150, 820, 90),          # teto do vão (A2): só passa invertendo
		Rect2(1780, G, 820, 160),          # I2 Membrana (A3)
		Rect2(1900, 300, 120, 100),        # rocha sobre a Membrana (não dá para pular por cima)
		Rect2(2180, 400, 300, 36),         # beiral do Núcleo 1
		Rect2(2120, 60, 460, 50),          # teto sobre o beiral
		Rect2(2610, G, 800, 160),          # I3 Sombra e Lâmpada (A4); frestas entre ilhas menores que o corpo
		Rect2(3425, G, 375, 160),          # I4 começo do Jardim
		Rect2(3470, 330, 330, 40),         # teto sobre o Olho Farol: chega-se por ele (roteiro, B3)
		Rect2(3980, 380, 90, 60),          # torre do Farol 1
		Rect2(3880, 720, 120, 50),         # ilhotas sob o Farol 1
		Rect2(4080, 700, 120, 50),
		Rect2(4280, 720, 120, 50),
		Rect2(3900, 560, 80, 40),          # rochas que fazem sombra
		Rect2(4290, 560, 90, 40),
		Rect2(4400, G, 80, 160),           # pilar antes da Ponte
		Rect2(4790, 200, 80, 50),          # rocha de onde o Farol 2 pende
		Rect2(5180, G, 1200, 160),         # I6 Espelho de Fase e a Porta (B4)
		Rect2(6260, 330, 110, 170),        # rocha sobre a Porta (não se passa por cima)
		Rect2(6380, G, 920, 160),          # I8 corredor dos Rasgos
		Rect2(7020, 350, 200, 40),         # teto sobre o segundo Olho Farol
		# Salão Torto (B5): 900 × 900, entrada embaixo à esquerda, saída no alto à direita
		Rect2(7300, G, 900, 160),          # chão
		Rect2(7240, -200, 60, 780),        # parede esquerda (deixa a entrada em y 580–700)
		Rect2(8200, -80, 60, 940),         # parede direita (deixa a saída em y −200 a −80)
		Rect2(7240, -260, 1080, 60),       # teto
		Rect2(8260, -80, 560, 40),         # beiral de saída
		# O Instante (zona C): a explosão do Hélix parada no ar; o chão das salas fica mais baixo
		Rect2(8900, 300, 360, 160),        # entrada (Relógio)
		Rect2(9260, 300, 500, 40),         # C1 chão da Sala do Relógio
		Rect2(9760, -120, 240, 40),        # C1 beiral alto (Ponteiro)
		Rect2(10700, -120, 900, 40),       # C2/C3 depois do vão da bancada; memórias
		Rect2(11600, -120, 800, 40),       # C4 Sombras e a lâmpada do passado
		Rect2(13600, -120, 700, 40),       # C5 fim da Contagem
		# Coração de Umbra (zona D): o ponto zero e o corredor da perseguição (teto contínuo, chão com vãos)
		Rect2(14300, -120, 700, 40),       # D1 ponto zero
		Rect2(15000, -470, 2300, 50),      # teto do corredor (y −420 embaixo)
		Rect2(15000, -120, 500, 40),       # chão A
		Rect2(15800, -120, 500, 40),       # chão B
		Rect2(16600, -120, 700, 40),       # chão C (a fenda de volta no fim)
	]
	var cells := [Vector2(300, 670), Vector2(820, 670), Vector2(1200, 290), Vector2(1400, 290), Vector2(1600, 290),
		Vector2(2080, 670), Vector2(2900, 670), Vector2(3580, 670), Vector2(4140, 660), Vector2(4700, 660),
		Vector2(5000, 660), Vector2(5400, 670), Vector2(6600, 670), Vector2(7500, 670), Vector2(7340, 250),
		Vector2(8160, 0), Vector2(8500, -110), Vector2(9100, 270), Vector2(9500, 270), Vector2(10350, -150),
		Vector2(11150, -150), Vector2(12200, -150), Vector2(13000, -260), Vector2(13900, -150), Vector2(15650, -390),
		Vector2(16450, -390), Vector2(16900, -150)]
	var pickups := []
	for i in cells.size():
		pickups.append(["cell", cells[i], "um_c%d" % i])
	pickups.append(["nucleo", Vector2(2208, 370), "um_nucleo1"])
	pickups.append(["nucleo", Vector2(7750, 160), "um_nucleo2"])
	pickups.append(["nucleo", Vector2(12236, -598), "um_nucleo3"])
	pickups.append(["registro", Vector2(11290, -420), "log_15"])
	pickups.append(["registro", Vector2(13760, -150), "log_16"])
	pickups.append(["registro", Vector2(3300, 660), "log_14"])
	return {
		"theme": "umbra", "form": "espectro", "name": "UMBRA", "sub": "O Avesso",
		"bounds": Rect2(-300, -700, 17700, 1800), "kill_y": 1050.0, "return_rift": Vector2(17200, -125),
		"spawn": Vector2(110, 690), "arrival_rift": Vector2(40, 690),
		"solids": solids, "hazards": [], "hooks": [], "enemies": [], "terminals": [], "checkpoints": [],
		"signs": [
			[Vector2(470, 690), "Em Umbra a luz machuca.\nNa sombra, os inimigos perdem você de vista."],
			[Vector2(940, 690), "K / clique direito: Inversão (o teto vira chão).\nUma no ar; recarrega ao pousar."],
			[Vector2(1860, 690), "Shift: Atravessar. Passa pelas Membranas\ne não sente a luz enquanto dura."],
			[Vector2(5440, 690), "E no Espelho de Fase: grava 5 s.\nA gravação repete o que você fez e segura a placa."],
			[Vector2(7180, 690), "Salão Torto: a gravidade daqui puxa para os lados.\nInverta para entrar."],
			[Vector2(8660, -90), "Lá embaixo, o Instante: o segundo da explosão,\nparado no ar."],
			[Vector2(9020, 290), "E no Relógio: A / D voltam e avançam o tempo.\nOs destroços andam pela trajetória."],
			[Vector2(10500, -130), "Com o Ponteiro: segure E para voltar o tempo.\nO destroço onde você está volta junto."],
			[Vector2(12420, -130), "A Contagem: no fim, o clarão.\nFique atrás de um destroço ou volte o tempo."],
			[Vector2(14150, -130), "O ponto zero. Aqui a explosão começou."],
		],
		"pickups": pickups,
		"rooms": [["margem", Rect2(-300, -400, 3725, 1500), "Margem do Vazio"], ["jardim", Rect2(3425, -400, 3815, 1500), "Jardim de Faróis"],
			["torto", Rect2(7240, -700, 1660, 1800), "Salão Torto"], ["instante", Rect2(8900, -700, 5400, 1800), "O Instante"],
			["coracao", Rect2(14300, -700, 3100, 1800), "Coração de Umbra"]],
		"umbra": {
			"lampadas": [Vector2(820, 625), Vector2(3060, 620)],      # na altura da cabeça: o Toque alcança
			"farois": [
				{"pos": Vector2(4025, 360), "modo": "gira", "periodo": 8.0, "alcance": 720.0, "abertura": 7.0, "fase": 0.15},
				{"pos": Vector2(4830, 268), "modo": "pendulo", "periodo": 7.0, "alcance": 560.0, "abertura": 6.0, "amplitude": 52.0, "pendurado": true},
			],
			"membranas": [Rect2(1960, 400, 24, 300), Rect2(2240, 110, 24, 290)],
			"pontes": [Rect2(4480, G, 700, 22)],
			"lanternas": [Vector2(3390, G), Vector2(5300, G), Vector2(8380, -80), Vector2(10800, -120), Vector2(13960, -120),
				Vector2(14400, -120)],
			"sombras": [[Vector2(2520, G), 1.0], [Vector2(2760, G), 1.5], [Vector2(6480, G), 1.0],
				[Vector2(11720, -120), 1.0], [Vector2(11960, -120), 1.5]],      # [posição, atraso em s]
			"olhos": [{"pos": Vector2(3640, 432), "base": 100.0}, {"pos": Vector2(7120, 452), "base": 95.0},
				{"pos": Vector2(9450, -330), "base": 90.0}],
			"espelhos": [Vector2(5560, G)],
			"placas": [{"pos": Vector2(5820, G), "id": "b4"}],
			"portas": [{"rect": Rect2(6290, 500, 50, 200), "id": "b4"}],
			"rasgos": [{"pos": Vector2(6700, G), "dir": Vector2.UP}, {"pos": Vector2(7300, 200), "dir": Vector2.RIGHT},
				{"pos": Vector2(15600, -420), "dir": Vector2.DOWN}, {"pos": Vector2(16900, -120), "dir": Vector2.UP}],
			# Correntes laterais (M6): retângulo e o "para baixo" da zona
			"correntes": [[Rect2(7300, 100, 900, 300), Vector2.LEFT], [Rect2(7300, -200, 900, 300), Vector2.RIGHT]],
			# O Instante: salas com o tempo próprio; destroços [tipo, p0 (t = 0), p1 (t = 1), tamanho]
			"instante": [
				{"id": "c1", "modo": "relogio", "rect": Rect2(8900, -700, 1100, 1300), "zero": Vector2(9560, 40), "t0": 1.0,
					"relogio": Vector2(9180, 300),
					"destrocos": [["laje", Vector2(9380, 200), 0.4, Vector2(-140, -300)], ["bancada", Vector2(9510, 100), 0.4, Vector2(230, -330)],
						["monitor", Vector2(9640, 0), 0.4, Vector2(-260, -160)], ["porta", Vector2(9880, 150), 0.4, Vector2(260, 160)]]},
				{"id": "c2", "modo": "ponteiro", "rect": Rect2(10000, -700, 1600, 1300), "zero": Vector2(11400, -300), "t0": 1.0,
					"ponteiro": Vector2(9900, -120),
					"memorias": [[Vector2(11080, -120), "tecnico"], [Vector2(11200, -120), "tecnico"], [Vector2(11480, -120), "iris"]],
					"destrocos_abs": [["bancada", Vector2(10590, -120), Vector2(10002, -120), Vector2(110, 22)],
						["porta", Vector2(11240, -410), Vector2(11240, -170), Vector2(120, 26)]]},
				{"id": "c4", "modo": "ponteiro", "rect": Rect2(11600, -700, 800, 1300), "zero": Vector2(12000, -500), "t0": 1.0,
					"lampada_passado": [Vector2(11800, -230), 0.35],
					"destrocos_abs": [["monitor", Vector2(12190, -230), Vector2(12190, -570), Vector2(96, 26)]]},
				{"id": "c5", "modo": "contagem", "rect": Rect2(12400, -700, 1200, 1300), "zero": Vector2(13560, -260), "t0": 0.0,
					"memorias": [[Vector2(13720, -120), "daymon"]],
					"destrocos_abs": [["laje", Vector2(13470, -210), Vector2(12330, -210), Vector2(120, 24)],      # passa acima da cabeça de quem espera na beira
						["parede", Vector2(13470, -360), Vector2(12720, -300), Vector2(130, 26)],
						["bancada", Vector2(13440, -20), Vector2(12980, -60), Vector2(110, 22)],
						["tubo", Vector2(13480, -470), Vector2(13230, -330), Vector2(110, 22)],
						["porta", Vector2(13460, 60), Vector2(13420, -40), Vector2(120, 24)]]},
			],
			# Coração: fragmento no ponto zero, paradas do Eco, Dobras forçadas, Membranas e Lâmpadas que ele liga
			"coracao": {"fragmento": Vector2(14760, -165), "paradas": [15960.0, 16750.0, 17050.0], "fim": 17050.0,
				"dobras": [[Rect2(15380, -420, 100, 300), -1.0], [Rect2(15820, -420, 100, 300), 1.0],
					[Rect2(16180, -420, 100, 300), -1.0], [Rect2(16620, -420, 100, 300), 1.0]],
				"membranas": [Rect2(15700, -420, 24, 300), Rect2(16420, -420, 24, 300)],
				"lampadas": [Vector2(16050, -230), Vector2(16780, -300)]},
		},
	}


# ------------------------------------------------------------------ montagem
func _ready() -> void:
	main = level.main
	z_index = -5
	if montada:
		_ligar()
	else:
		cfg = level.data["umbra"]
		_montar()
	correntes = cfg.get("correntes", [])
	if cfg.has("coracao"):
		_coracao(cfg["coracao"])
	var cl := CanvasLayer.new()
	cl.layer = -10
	cl.follow_viewport_enabled = false
	add_child(cl)
	var fundo := UmFundo.new()
	fundo.umbra = self
	cl.add_child(fundo)
	# molduras de câmera (UM57) e primeiro plano (UM58): na frente do mundo, atrás do HUD
	var cf := CanvasLayer.new()
	cf.layer = 2
	add_child(cf)
	var mold := UmMoldura.new()
	mold.umbra = self
	cf.add_child(mold)
	motes = Node2D.new()
	motes.z_index = 25
	motes.draw.connect(_draw_motes)
	add_child(motes)
	queue_redraw()


## Montagem pelo código (sem a cena, ou para gerar scenes/fases/umbra.tscn em tools/gerar_cenas_finais.gd).
func _montar() -> void:
	var d: Dictionary = cfg
	for c in d["lampadas"]:
		var l := UmLampada.new()
		l.umbra = self
		l.position = c
		l.name = "Lampada_%02d" % (d["lampadas"].find(c) + 1)
		level.objects.add_child(l)
		luzes.append(l)
	for f in d["farois"]:
		var fr := UmFarol.new()
		fr.umbra = self
		fr.cfg = f
		fr.position = f["pos"]
		fr.name = "Farol_%02d" % (d["farois"].find(f) + 1)
		level.objects.add_child(fr)
		luzes.append(fr)
	for r in d["membranas"]:
		var m := UmMembrana.new()
		m.rect = r
		m.name = "Membrana_%02d" % (d["membranas"].find(r) + 1)
		level.objects.add_child(m)
	for r in d["pontes"]:
		var pt := UmPonte.new()
		pt.umbra = self
		pt.rect = r
		pt.name = "PonteDeSombra_%02d" % (d["pontes"].find(r) + 1)
		level.add_child(pt)
	for c in d["lanternas"]:
		var ln := UmLanterna.new()
		ln.main = main
		ln.umbra = self
		ln.theme = "umbra"
		ln.position = c
		ln.name = "LanternaNegra_%02d" % (d["lanternas"].find(c) + 1)
		level.objects.add_child(ln)
	for c in d["sombras"]:
		var s := UmSombra.new()
		s.level = level
		s.umbra = self
		s.position = c[0]
		s.atraso = c[1]
		s.name = "Sombra_%02d" % (d["sombras"].find(c) + 1)
		level.entities.add_child.call_deferred(s)
	for c in d.get("espelhos", []):
		var es := UmEspelho.new()
		es.main = main
		es.umbra = self
		es.theme = "umbra"
		es.position = c
		es.name = "EspelhoDeFase"
		level.objects.add_child(es)
	for pl in d.get("placas", []):
		var pc := UmPlaca.new()
		pc.umbra = self
		pc.pid = pl["id"]
		pc.position = pl["pos"]
		pc.name = "PlacaDePressao_" + pc.pid
		level.objects.add_child(pc)
	for pt in d.get("portas", []):
		var po := UmPorta.new()
		po.umbra = self
		po.pid = pt["id"]
		po.rect = pt["rect"]
		po.name = "PortaDeSombra_" + po.pid
		level.objects.add_child(po)
	for rg in d.get("rasgos", []):
		var rv := UmRasga.new()
		rv.level = level
		rv.umbra = self
		rv.dir = rg["dir"]
		rv.position = rg["pos"]
		rv.name = "RasgaVao_%02d" % (d["rasgos"].find(rg) + 1)
		level.entities.add_child.call_deferred(rv)
	for sd in d.get("instante", []):
		_sala(sd)
	for o in d["olhos"]:
		var e := UmOlho.new()
		e.level = level
		e.umbra = self
		e.base_deg = o["base"]
		e.position = o["pos"]
		e.name = "OlhoFarol_%02d" % (d["olhos"].find(o) + 1)
		level.entities.add_child.call_deferred(e)
		luzes.append(e)
	# fundos de sala presos ao mundo: o Instante (UM53, ponto zero da pintura em (800, 353)) com o anel do
	# ponto zero de cada sala, e o Coração (UM54, canto em (13.960,5; −503,5))
	for sd in d.get("instante", []):
		if sd["id"] == "c4":
			continue
		var bg := Sprite2D.new()
		bg.texture = UmArt.tex("UM53_instante")
		bg.centered = false
		bg.position = sd["zero"] - Vector2(800, 353)
		bg.z_index = -4
		bg.material = _borda_suave()
		bg.name = "FundoInstante_" + sd["id"]
		add_child(bg)
	for sd in d.get("instante", []):
		if sd["id"] == "c4":          # a sala c4 fica dentro do fundo da c2: um anel só
			continue
		var an := AnimatedSprite2D.new()
		an.sprite_frames = SpriteFrames.new()
		an.sprite_frames.remove_animation("default")
		UmArt.add_anim(an.sprite_frames, "anel", "UM53_anel", 4, 1600, 1600, 2, 5.0, true)
		an.position = sd["zero"]
		an.scale = Vector2.ONE * (0.5 / UmArt.IMPORT)
		an.z_index = -3
		an.modulate = Color(1, 1, 1, 0.85)
		an.autoplay = "anel"
		an.play("anel")
		an.name = "AnelPontoZero_" + sd["id"]
		add_child(an)
	if d.has("coracao"):
		var co := Sprite2D.new()
		co.texture = UmArt.tex("UM54_coracao")
		co.centered = false
		co.position = Vector2(13960.5, -503.5)
		co.z_index = -4
		co.material = _borda_suave()
		co.name = "FundoCoracao"
		add_child(co)
	terreno = UmTerreno.new()
	terreno.blocos = level.data["solids"]
	terreno.z_index = 1
	terreno.name = "Terreno"
	add_child(terreno)


## Cena pronta (montada = true): os objetos já estão na fase; refaz as listas e as ligações entre eles.
func _ligar() -> void:
	var salas := {}
	var todos := level._descendentes(level)
	for n in todos:
		if n is UmInstante:
			salas[n.rid] = n
			if n.modo == "contagem":
				luzes.append(n)
		elif n is UmLampada or n is UmFarol or n is UmOlho:
			luzes.append(n)
		elif n is UmTerreno:
			terreno = n
	for n in todos:
		if n is UmDestroco and salas.has(n.sala_id):
			salas[n.sala_id].destrocos.append(n)
		elif n is UmRelogio:
			n.sala = salas.get(n.sala_id)
		elif n is UmLampada and n.sala_id != "":
			n.sala = salas.get(n.sala_id)
	if terreno != null:
		terreno.blocos = level.data["solids"]      # segue os Solido_NN da cena
		terreno.queue_redraw()


static func _borda_suave() -> ShaderMaterial:
	var m := ShaderMaterial.new()
	m.shader = load("res://scripts/borda_suave.gdshader")
	return m


# ------------------------------------------------------------------ luz
## Intensidade da luz direta no ponto (0 = sombra). O Olho Farol travado vale 1,6.
func lit_at(pt: Vector2) -> float:
	if eclipse_t > 0.0 and pt.distance_to(eclipse_c) < ECLIPSE_R:
		return 0.0
	var best := 0.0
	for l in luzes:
		if is_instance_valid(l):
			best = maxf(best, l.lit(pt))
	return best


## A luz chega a pt em ~0,25 s? (aviso das Pontes de Sombra)
func lit_soon(pt: Vector2) -> bool:
	if eclipse_t > 0.25 and pt.distance_to(eclipse_c) < ECLIPSE_R:
		return false
	for l in luzes:
		if is_instance_valid(l) and l.soon(pt):
			return true
	return false


## Raio livre de sólidos (camada 1) entre a fonte e o ponto?
func clear_line(a: Vector2, b: Vector2) -> bool:
	var q := PhysicsRayQueryParameters2D.create(a, b, 1)
	var hit := get_world_2d().direct_space_state.intersect_ray(q)
	return hit.is_empty() or (hit["position"] as Vector2).distance_to(b) < 3.0


## Ponto onde o raio da fonte para (para desenhar a luz recortada pelas rochas).
func ray_end(a: Vector2, b: Vector2) -> Vector2:
	var q := PhysicsRayQueryParameters2D.create(a, b, 1)
	var hit := get_world_2d().direct_space_state.intersect_ray(q)
	return b if hit.is_empty() else hit["position"]


var eco: UmEcoFuga
var frag_roubado := false
var dobras: Array = []
var membranas_eco: Array = []        # [x, UmMembrana]: aparecem quando o Eco passa
var lampadas_eco: Array = []         # [x, UmLampada]: acendem quando o Eco passa
var frag_pos := Vector2.INF


var esfera: AnimatedSprite2D
var cristal: AnimatedSprite2D


func _coracao(cd: Dictionary) -> void:
	frag_pos = cd["fragmento"]
	if not main.frags.has("umbra"):
		var sf := SpriteFrames.new()
		sf.remove_animation("default")
		UmArt.add_anim(sf, "repouso", "UM72_esfera", 6, 640, 640, 6, 6.0, true, 0)
		UmArt.add_anim(sf, "ruptura", "UM72_esfera", 6, 640, 640, 6, 10.0, false, 1)
		esfera = UmArt.anim_sprite(sf, Vector2(320, 320), 0.5 / UmArt.IMPORT)     # disco de 300 px no jogo
		esfera.position = frag_pos
		esfera.z_index = -2
		esfera.play("repouso")
		add_child(esfera)
		var cf := SpriteFrames.new()
		cf.remove_animation("default")
		UmArt.add_anim(cf, "giro", "UM72_fragmento", 8, 384, 384, 4, 8.0, true)
		cristal = UmArt.anim_sprite(cf, Vector2(192, 192))
		cristal.position = frag_pos
		cristal.play("giro")
		add_child(cristal)
	if main.frags.has("umbra"):
		frag_roubado = true          # já recuperado: o Coração fica quieto
		return
	dobras = cd["dobras"]
	for r in cd["membranas"]:
		var m := UmMembrana.new()
		m.rect = r
		m.oculta = true
		level.objects.add_child(m)
		membranas_eco.append([r.position.x, m])
	for c in cd["lampadas"]:
		var l := UmLampada.new()
		l.umbra = self
		l.off_t = 1e9                # apagada até o Eco passar
		l.position = c
		level.objects.add_child(l)
		luzes.append(l)
		lampadas_eco.append([c.x, l])
	eco = UmEcoFuga.new()
	eco.umbra = self
	eco.level = level
	eco.frag_pos = frag_pos
	eco.paradas = cd["paradas"]
	eco.fim_x = cd["fim"]
	level.entities.add_child.call_deferred(eco)


## O Eco passou deste x: fecha as Membranas e acende as Lâmpadas que ficaram para trás dele.
func eco_passou(x: float) -> void:
	for mm in membranas_eco:
		if x > mm[0] + 40.0 and mm[1].oculta:
			mm[1].revelar()
	for ll in lampadas_eco:
		if x > ll[0] + 20.0 and ll[1].off_t > 100.0:
			ll[1].off_t = 0.0
			AudioMgr.sfx("lampada_acende", ll[1].global_position, -2.0, 0.05)


## Terceiro alcance: o fragmento solta da mão do Eco e vai para o Espectro.
func eco_soltou(_at: Vector2) -> void:
	var p: Player = main.player
	if is_instance_valid(p):
		main.collect_fragment(p.global_position + Vector2(0, -10))


## Uma sala do Instante: o controle do tempo, os destroços e o que depende do tempo dela.
func _sala(sd: Dictionary) -> void:
	var sala := UmInstante.new()
	sala.umbra = self
	sala.rid = sd["id"]
	sala.rect = sd["rect"]
	sala.modo = sd["modo"]
	sala.zero = sd["zero"]
	sala.t0 = sd["t0"]
	sala.memorias = sd.get("memorias", [])
	sala.name = "SalaDoInstante_" + sala.rid
	level.add_child(sala)
	if sala.modo == "contagem":
		luzes.append(sala)
	# destroços do C1: posição da escada (com t = 0,4) e deslocamento até t = 1; a trajetória sai do ponto zero
	for dd in sd.get("destrocos", []):
		var d := UmDestroco.new()
		d.tipo = dd[0]
		d.rect_size = Vector2(110, 24)
		var escada: Vector2 = dd[1]
		var t_escada: float = dd[2]
		d.p1 = escada + dd[3]
		d.p0 = (escada - d.p1 * t_escada) / (1.0 - t_escada)
		d.t = sala.t0
		d.sala_id = sala.rid
		d.name = "Destroco_%s_%02d" % [sala.rid, sala.destrocos.size() + 1]
		level.add_child(d)
		sala.destrocos.append(d)
	for dd in sd.get("destrocos_abs", []):
		var d := UmDestroco.new()
		d.tipo = dd[0]
		d.p0 = dd[1]
		d.p1 = dd[2]
		d.rect_size = dd[3]
		d.t = sala.t0
		d.sala_id = sala.rid
		d.name = "Destroco_%s_%02d" % [sala.rid, sala.destrocos.size() + 1]
		level.add_child(d)
		sala.destrocos.append(d)
	if sd.has("relogio"):
		var r := UmRelogio.new()
		r.main = main
		r.umbra = self
		r.sala = sala
		r.theme = "umbra"
		r.position = sd["relogio"]
		r.sala_id = sala.rid
		r.name = "RelogioDoInstante_" + sala.rid
		level.objects.add_child(r)
	if sd.has("ponteiro"):
		var pt := UmPonteiro.new()
		pt.main = main
		pt.theme = "umbra"
		pt.position = sd["ponteiro"]
		pt.name = "PonteiroDoRelogio"
		level.objects.add_child(pt)
	if sd.has("lampada_passado"):
		var l := UmLampada.new()
		l.umbra = self
		l.sala = sala
		l.t_max = sd["lampada_passado"][1]
		l.position = sd["lampada_passado"][0]
		l.sala_id = sala.rid
		l.name = "LampadaDoPassado_" + sala.rid
		level.objects.add_child(l)
		luzes.append(l)


## "Para baixo" das Correntes laterais no ponto (Vector2.DOWN fora delas).
func corrente_at(pt: Vector2) -> Vector2:
	for c in correntes:
		if (c[0] as Rect2).has_point(pt):
			return c[1]
	return Vector2.DOWN


func in_eclipse(pt: Vector2) -> bool:
	return eclipse_t > 0.0 and pt.distance_to(eclipse_c) < ECLIPSE_R


func eclipse(c: Vector2) -> void:
	eclipse_c = c
	eclipse_t = ECLIPSE_T
	AudioMgr.sfx("eclipse", Vector2.INF, -2.0, 0.0)
	Fx.ring(level.fx, c, Color(UmArt.VAZIO[2], 0.9), ECLIPSE_R, 0.45, 8)
	if not main.events.has("um_eclipse"):
		main.events["um_eclipse"] = true


# ------------------------------------------------------------------ ciclo
func _physics_process(dt: float) -> void:
	t += dt
	eclipse_t = maxf(0.0, eclipse_t - dt)
	var p: Player = level.player
	if p == null or not is_instance_valid(p) or p.dead or p.spec == null:
		return
	var c := p.spec.center()
	for db in dobras:
		# Dobras do Eco: o trecho inverte a gravidade de quem entra (setas avisam)
		if (db[0] as Rect2).has_point(c) and p.spec.z == Vector2.DOWN and p.spec.gs != db[1] and p.dash_t <= 0.0:
			p.spec.forcar_inversao()
	var k := lit_at(c)
	if p.dash_t > 0.0 or main.transitioning or p.spec.transform_t > 0.0:
		k = 0.0                                   # Atravessar: corpo de sombra, a luz não pega
	if k > 0.0:
		p.exposure = minf(1.0, p.exposure + EXPO_SOBE * k * dt * Upgrades.expo_mult(main))
		if int(t * 10.0) != int((t - dt) * 10.0):
			AudioMgr.sfx("exposicao", Vector2.INF, -14.0 + 8.0 * p.exposure, 0.1)
		if not _iris_luz:
			_iris_luz = true
			main.hud.say(["IRIS: \"Essa luz está te desfazendo. Encoste nela e puxe a energia (J / clique).\""])
	else:
		p.exposure = maxf(0.0, p.exposure - EXPO_DESCE * dt)
	if p.exposure >= 1.0:
		p.exposure = 0.4
		p.hurt(c + Vector2(-p.facing * 20.0, 0.0))
		Fx.burst(level.fx, c, Color(1, 1, 1), 18, 260, 0.4, 0.06)


func on_sombra_vista() -> void:
	if _iris_sombra:
		return
	_iris_sombra = true
	main.hud.say(["IRIS: \"Ela faz o que você faz, um segundo depois. Faça ela ir para a luz.\""])


var _ecl_era := false


func _process(_dt: float) -> void:
	if motes != null:
		motes.queue_redraw()
	if eclipse_t > 0.0 or _ecl_era:
		queue_redraw()
	_ecl_era = eclipse_t > 0.0


# ------------------------------------------------------------------ desenho
func _draw() -> void:
	for c in correntes:
		var r: Rect2 = c[0]
		draw_rect(r, Color(UmArt.MEMBRANA, 0.05))
		var pts := [r.position, Vector2(r.end.x, r.position.y), r.end, Vector2(r.position.x, r.end.y), r.position]
		for i in 4:
			_tracejado(pts[i], pts[i + 1], Color(UmArt.BORDA, 0.35))
	if esfera != null and frag_roubado and esfera.animation == "repouso":
		# a tomada pelo Eco rompe a esfera uma vez (quadros 7–12) e o cristal sai com ele
		esfera.play("ruptura")
		esfera.animation_finished.connect(esfera.hide)
		cristal.hide()
	for db in dobras:
		var r: Rect2 = db[0]
		var up: bool = db[1] < 0.0
		for i in 3:
			var cx := r.position.x + r.size.x * (0.25 + 0.25 * i)
			var cy := r.position.y + r.size.y * 0.5
			var dy := 1.0 if up else -1.0          # a ponta da seta aponta para onde a gravidade vai puxar
			draw_line(Vector2(cx, cy + 40.0 * dy), Vector2(cx, cy - 40.0 * dy), Color(UmArt.BORDA, 0.5), 3.0)
			draw_colored_polygon(PackedVector2Array([Vector2(cx - 9, cy - 30.0 * dy), Vector2(cx + 9, cy - 30.0 * dy), Vector2(cx, cy - 46.0 * dy)]), Color(UmArt.BORDA, 0.6))
	if eclipse_t > 0.0:
		var a := clampf(eclipse_t, 0.0, 1.0)
		draw_circle(eclipse_c, ECLIPSE_R, Color(UmArt.VAZIO[0], 0.28 * a))
		draw_arc(eclipse_c, ECLIPSE_R, 0, TAU, 64, Color(UmArt.BORDA, 0.25 * a), 2.0, true)


func _tracejado(a: Vector2, b: Vector2, col: Color) -> void:
	var n := int(a.distance_to(b) / 24.0)
	for i in n:
		if i % 2 == 0:
			draw_line(a.lerp(b, float(i) / n), a.lerp(b, float(i + 1) / n), col, 2.0)


## Ilha de rocha-vazio: a borda violeta-clara marca as faces onde se pousa (em cima e embaixo).
func _ilha(r: Rect2, rng: RandomNumberGenerator) -> void:
	draw_rect(r, UmArt.ROCHA[0])
	var band := minf(14.0, r.size.y * 0.3)
	draw_rect(Rect2(r.position, Vector2(r.size.x, band)), UmArt.ROCHA[1])
	draw_rect(Rect2(Vector2(r.position.x, r.end.y - band * 0.6), Vector2(r.size.x, band * 0.6)), UmArt.ROCHA[1].darkened(0.2))
	# veios e pedrinhas (planos chapados, sem textura espalhada)
	var n := int(r.size.x / 70.0)
	for i in n:
		var x := r.position.x + rng.randf_range(8, r.size.x - 8)
		var y := r.position.y + rng.randf_range(band + 6, maxf(band + 8, r.size.y - 12))
		var w := rng.randf_range(10, 30)
		draw_colored_polygon(PackedVector2Array([Vector2(x - w, y), Vector2(x, y - 4), Vector2(x + w, y + 1), Vector2(x + 2, y + 5)]), UmArt.ROCHA[0].lightened(0.06))
	var glow := Color(UmArt.BORDA, 0.22)
	draw_line(r.position + Vector2(0, 1), Vector2(r.end.x, r.position.y + 1), glow, 7.0)
	draw_line(r.position, Vector2(r.end.x, r.position.y), UmArt.BORDA, 2.5)
	draw_line(Vector2(r.position.x, r.end.y - 1), r.end - Vector2(0, 1), glow, 7.0)
	draw_line(Vector2(r.position.x, r.end.y), r.end, UmArt.BORDA, 2.5)
	draw_line(r.position, Vector2(r.position.x, r.end.y), UmArt.ROCHA[2].darkened(0.3), 2.0)
	draw_line(Vector2(r.end.x, r.position.y), r.end, UmArt.ROCHA[2].darkened(0.3), 2.0)


## Poeira que sobe (em Umbra a gravidade não é confiável): partículas em volta da câmera.
func _draw_motes() -> void:
	if main.cam == null:
		return
	var c: Vector2 = main.cam.global_position
	if amb == null:
		amb = UmArt.tex("UM59_ambiente")
	var ce := amb.get_width() / 4.0
	for i in 40:
		var sx2 := fmod(i * 131.7, 1500.0) - 750.0
		var y2 := c.y + 420.0 - fmod(t * (10.0 + fmod(i * 7.3, 14.0)) + i * 71.0, 900.0)
		var q := (i % 4) + 4 * (0 if i % 3 else (2 if i % 2 else 1))       # poeira, e às vezes névoa ou fio
		var src := Rect2(Vector2(q % 4, floori(q / 4.0)) * ce, Vector2(ce, ce))
		motes.draw_texture_rect_region(amb, Rect2(Vector2(c.x + sx2 + sin(t * 0.5 + i) * 10.0, y2) - Vector2(64, 64), Vector2(128, 128)), src, Color(1, 1, 1, 0.55))
	for i in 50:
		var sx := fmod(i * 97.13, 1500.0) - 750.0
		var spd := 18.0 + fmod(i * 13.7, 30.0)
		var y := c.y + 420.0 - fmod(t * spd + i * 53.0, 900.0)
		var x := c.x + sx + sin(t * 0.7 + i) * 12.0
		var a := 0.12 + 0.18 * fmod(i * 0.37, 1.0)
		motes.draw_circle(Vector2(x, y), 1.2 + fmod(i * 0.61, 1.6), Color(UmArt.BORDA.lightened(0.3), a))
	# setas de poeira nas Correntes: correm na direção da gravidade da zona
	for cr in correntes:
		var r: Rect2 = cr[0]
		if not r.grow(400.0).has_point(c):
			continue
		var dv: Vector2 = cr[1]
		for i in 40:
			var u := fmod(i * 0.618, 1.0)
			var w := fmod(i * 0.381 + t * 0.35, 1.0)
			var q := r.position + Vector2(r.size.x * (w if dv.x != 0.0 else u), r.size.y * (u if dv.x != 0.0 else w))
			if dv.x < 0.0:
				q.x = r.end.x - (q.x - r.position.x)
			motes.draw_line(q, q + dv * 10.0, Color(UmArt.BORDA, 0.35), 1.5)
