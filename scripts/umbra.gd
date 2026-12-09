class_name Umbra
extends Node2D
## Umbra, Fase 4 (roteiro: docs/fases/umbra_final/roteiro_fase4_e_final.md). A fase está em cena
## (scenes/fases/umbra.tscn, montada = true: os objetos são nós e _ligar() refaz as listas); layout() e _montar()
## continuam aqui para gerar a cena (tools/gerar_cenas_finais.gd) e para LevelData.sem_cena. Arte do lote UM
## (HANDOFF, seção 21).
##
## Umbra 2.0 (docs/fases/umbra_final/reformulacao.md): oito capítulos, uma coisa nova por vez. Cada lição começa
## numa sala segura (a luz não chega a ferir) com as falas da IRIS; a linha de objetivo do HUD diz o que fazer;
## cada capítulo tem o seu ambiente (UmArt.CAPITULOS) e termina numa Lanterna Negra.
##
## Regra do universo (Exposição, roteiro 3.3): a luz direta enche o medidor (0,85/s); a sombra esvazia (1,2/s);
## cheio = 1 de dano, volta a 0,4. A luz é calculada por raio contra os sólidos (camada 1), não pelos pixels.
## Eclipse: por 4 s, nenhum ponto a até 360 px do centro conta como iluminado.

const EXPO_SOBE := 0.85
const EXPO_DESCE := 1.2
const ECLIPSE_R := 360.0
const ECLIPSE_T := 4.0
const G := 700.0              # altura do chão das ilhas principais
const DX := 9700.0            # o Instante e o Coração vêm depois dos seis capítulos novos (Umbra 2.0)
const EXPO_SEGURA := 0.9      # numa sala segura a Exposição não passa disto (a luz não chega a ferir)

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
	var I := DX
	var solids := [
		# 1 · Chegada: andar, pular e planar
		Rect2(-300, G, 1100, 160),         # chegada
		Rect2(1000, 650, 260, 210),        # degraus
		Rect2(1450, 590, 240, 270),
		Rect2(2050, G, 1400, 160),         # depois do vão de planar (360 px: sem planar não dá); Lanterna e sala da Inversão
		# 2 · Inversão: sala com teto, abismo que só se cruza pelo teto
		Rect2(2700, 250, 2200, 130),       # o teto do capítulo (embaixo em y 380)
		Rect2(4150, G, 400, 160),          # ilha no meio do abismo
		Rect2(5000, G, 1600, 160),         # do outro lado: Lanterna e a sala da luz
		# 3 · A luz
		Rect2(6750, G, 450, 160),
		Rect2(7350, 640, 400, 220),
		Rect2(7900, G, 1900, 160),         # duas Lâmpadas juntas; Lanterna; a sala da Sombra
		# 4 · A Sombra
		Rect2(9950, G, 750, 160),          # as duas Sombras
		Rect2(10850, G, 1250, 160),        # a Lâmpada alta; Lanterna; a sala da Membrana
		# 5 · Atravessar
		Rect2(11730, 280, 160, 120),        # rocha sobre a Membrana da sala segura
		Rect2(12250, G, 1700, 160),        # Rasga-Vãos e a segunda Membrana
		Rect2(13080, 280, 160, 120),        # rocha sobre a segunda Membrana
		Rect2(13450, 300, 300, 110),        # rocha do Rasga-Vão de cima (Núcleo 2 embaixo dela, invertido)
		# 6 · Os Faróis
		Rect2(14100, G, 900, 160),         # sala segura: Lâmpada para a energia
		Rect2(15000, 900, 500, 60),        # fundo da sala (cair na Ponte não mata: volta pelo degrau)
		Rect2(15000, 780, 90, 120),        # degrau de volta
		Rect2(15190, 340, 120, 110),         # rocha do Farol da sala segura
		Rect2(15500, G, 400, 160),
		Rect2(16255, 380, 90, 60),         # torre do Farol que gira
		Rect2(16080, 560, 80, 40),         # rochas que fazem sombra na Ponte
		Rect2(16480, 560, 90, 40),
		Rect2(16800, G, 600, 160),         # ilha do Olho Farol
		Rect2(16900, 260, 400, 110),        # teto sobre o Olho (chega-se por ele)
		Rect2(17690, 140, 120, 110),         # rocha de onde o Farol pendular pende
		Rect2(18100, G, 250, 160),         # Lanterna antes do Instante
		Rect2(18350, 570, 130, 290),       # degraus até a entrada do Instante
		Rect2(18480, 440, 120, 420),
		# 7 · O Instante (a explosão do Hélix parada no ar): Relógio, Ponteiro e Contagem
		Rect2(8900 + I, 300, 360, 160),    # entrada (Relógio)
		Rect2(9260 + I, 300, 500, 40),     # chão da Sala do Relógio
		Rect2(9760 + I, -120, 240, 40),    # beiral alto (Ponteiro)
		Rect2(10700 + I, -120, 900, 40),   # depois do vão da bancada; memórias
		Rect2(11600 + I, -120, 800, 40),   # sala segura antes da Contagem
		Rect2(13600 + I, -120, 700, 40),   # fim da Contagem
		# 8 · O Coração: o ponto zero e o corredor da perseguição (teto contínuo, chão com vãos)
		Rect2(14300 + I, -120, 700, 40),
		Rect2(15000 + I, -470, 2300, 50),
		Rect2(15000 + I, -120, 500, 40),
		Rect2(15800 + I, -120, 500, 40),
		Rect2(16600 + I, -120, 700, 40),
	]
	var cells := [Vector2(1130, 620), Vector2(1570, 560), Vector2(1870, 480),
		Vector2(3000, 408), Vector2(3800, 408), Vector2(4350, 670), Vector2(4750, 408),
		Vector2(6680, 600), Vector2(7275, 560), Vector2(7825, 560),
		Vector2(10550, 670), Vector2(11700, 670),
		Vector2(12450, 670), Vector2(13400, 670),
		Vector2(14700, 670), Vector2(16300, 640), Vector2(17650, 640),
		Vector2(9100 + I, 270), Vector2(9500 + I, 270), Vector2(10350 + I, -150), Vector2(11150 + I, -150),
		Vector2(12200 + I, -150), Vector2(13000 + I, -260), Vector2(13900 + I, -150),
		Vector2(15650 + I, -390), Vector2(16450 + I, -390), Vector2(16900 + I, -150)]
	var pickups := []
	for i in cells.size():
		pickups.append(["cell", cells[i], "um_c%d" % i])
	pickups.append(["nucleo", Vector2(4880, 408), "um_nucleo1"])        # no fim do teto da Inversão
	pickups.append(["nucleo", Vector2(13720, 438), "um_nucleo2"])       # embaixo da rocha do Rasga-Vão, invertido
	pickups.append(["nucleo", Vector2(17250, 398), "um_nucleo3"])       # no teto do Olho Farol
	pickups.append(["registro", Vector2(7660, 610), "log_14"])
	pickups.append(["registro", Vector2(11290 + I, -420), "log_15"])
	pickups.append(["registro", Vector2(13760 + I, -150), "log_16"])
	return {
		"theme": "umbra", "form": "espectro", "name": "UMBRA", "sub": "O Avesso",
		"bounds": Rect2(-300, -700, 27400, 1800), "kill_y": 1050.0, "return_rift": Vector2(17200 + I, -125),
		"spawn": Vector2(110, 690), "arrival_rift": Vector2(40, 690),
		"solids": solids, "hazards": [], "hooks": [], "enemies": [], "terminals": [], "checkpoints": [],
		"signs": [
			[Vector2(500, 690), "Espaço: pular.\nSegure no ar: planar."],
			[Vector2(2780, 690), "K / clique direito: Inversão.\nUma no ar; recarrega ao pousar."],
			[Vector2(5950, 690), "J / clique: Toque Drenante.\nApaga a Lâmpada por 6 s e dá energia."],
			[Vector2(11550, 690), "Shift: Atravessar.\nPassa pelas Membranas e ignora a luz."],
			[Vector2(14200, 690), "F: Eclipse (1/3 da energia).\nApaga a luz em volta por 4 s."],
			[Vector2(9020 + I, 290), "Relógio: E para usar.\nA / D: voltar e avançar o tempo."],
			[Vector2(10500 + I, -130), "Com o Ponteiro: segure E\npara voltar o tempo."],
			[Vector2(11700 + I, -130), "A Contagem: no fim, o clarão.\nAtrás de um destroço, ou volte o tempo."],
			[Vector2(14150 + I, -130), "O ponto zero. Aqui a explosão começou."],
		],
		"pickups": pickups,
		"rooms": [["chegada", Rect2(-300, -400, 2850, 1500), "Chegada"], ["inversao", Rect2(2550, -400, 3150, 1500), "Inversão"],
			["luz", Rect2(5700, -400, 3100, 1500), "A luz"], ["sombra", Rect2(8800, -400, 2650, 1500), "A Sombra"],
			["atravessar", Rect2(11450, -400, 2600, 1500), "Atravessar"], ["farois", Rect2(14050, -400, 4550, 1500), "Os Faróis"],
			["instante", Rect2(8900 + I, -700, 5400, 1800), "O Instante"], ["coracao", Rect2(14300 + I, -700, 3100, 1800), "O Coração"]],
		"umbra": {
			# Lâmpadas: a da sala segura de cada lição e as da prova (as altas têm haste até o chão)
			"lampadas": [Vector2(6250, 625), Vector2(7000, 625), Vector2(7550, 565), Vector2(8050, 625), Vector2(8350, 625),
				Vector2(9500, 625), Vector2(11200, 470), Vector2(12000, 625), Vector2(14350, 625)],
			"farois": [
				{"pos": Vector2(15250, 468), "modo": "pendulo", "periodo": 5.0, "alcance": 420.0, "abertura": 6.0, "amplitude": 35.0, "pendurado": true},
				{"pos": Vector2(16300, 360), "modo": "gira", "periodo": 8.0, "alcance": 720.0, "abertura": 7.0, "fase": 0.15},
				{"pos": Vector2(17750, 268), "modo": "pendulo", "periodo": 7.0, "alcance": 560.0, "abertura": 6.0, "amplitude": 52.0, "pendurado": true},
			],
			"membranas": [Rect2(11800, 400, 24, 300), Rect2(13150, 400, 24, 300)],
			"pontes": [Rect2(15000, G, 500, 22), Rect2(15900, G, 900, 22), Rect2(17400, G, 700, 22)],
			"lanternas": [Vector2(2300, G), Vector2(5450, G), Vector2(8650, G), Vector2(11420, G), Vector2(13850, G),
				Vector2(18200, G), Vector2(10800 + I, -120), Vector2(13960 + I, -120), Vector2(14400 + I, -120)],
			# [posição, atraso em s, ensaio]: elas se levantam depois que o Espectro passa; a de ensaio não machuca
			"sombras": [[Vector2(9000, G), 1.0, true], [Vector2(10050, G), 1.0, false], [Vector2(10250, G), 1.6, false]],
			"olhos": [{"pos": Vector2(17100, 432), "base": 100.0}],
			"rasgos": [{"pos": Vector2(12650, G), "dir": Vector2.UP}, {"pos": Vector2(13600, 410), "dir": Vector2.DOWN},
				{"pos": Vector2(15600 + I, -420), "dir": Vector2.DOWN}, {"pos": Vector2(16900 + I, -120), "dir": Vector2.UP}],
			"correntes": [],
			# salas seguras: a luz enche a Exposição mas não chega a ferir (aprender sem perder Integridade)
			"seguras": [Rect2(2650, -100, 820, 1000), Rect2(5750, 200, 900, 700), Rect2(8800, 200, 1000, 700),
				Rect2(11450, 200, 700, 700), Rect2(14050, 200, 1450, 800), Rect2(11600 + I, -500, 800, 500)],
			# falas da IRIS por trecho: [x0, x1, id, falas, objetivo]. A fala toca uma vez; o objetivo vale no trecho.
			"falas": [
				[-300, 1900, "um_f_chegada", ["IRIS: \"Umbra, o avesso dos mundos. Aqui você é o Espectro.\"",
					"IRIS: \"Segure o pulo no ar para planar. Vamos com calma: cada coisa nova, eu explico.\""], "Siga em frente (segure o pulo para planar)"],
				[1900, 2650, "um_f_lanterna", ["IRIS: \"Uma Lanterna Negra. Ela cura, guarda o caminho e tira a luz que ficou em você. Use com E.\""],
					"Acenda a Lanterna Negra (E)"],
				[2650, 4100, "um_f_inversao", ["IRIS: \"Aqui o teto também é chão. Aperte K: a gravidade vira e você cai para cima.\"",
					"IRIS: \"K de novo volta ao normal. Uma Inversão por salto: ela recarrega quando você pousa.\""],
					"Inverta (K) e cruze o abismo pelo teto"],
				[4100, 5000, "um_f_inversao2", ["IRIS: \"O teto acaba logo ali. Saia andando e inverta no ar para cair do outro lado.\""],
					"No fim do teto, inverta no ar (K)"],
				[5000, 5750, "", [], "Descanse na Lanterna Negra (E)"],
				[5750, 6650, "um_f_luz", ["IRIS: \"Uma Lâmpada de Fase. A luz dela te desfaz: veja o olho no canto da tela encher.\"",
					"IRIS: \"Encoste e use o Toque Drenante (J). Ela apaga por seis segundos e te dá energia. Aqui é seguro: pode testar.\""],
					"Apague a Lâmpada com o Toque (J)"],
				[6650, 8450, "um_f_luz2", ["IRIS: \"Daqui em diante a luz fere de verdade. As Lâmpadas voltam a acender: apague e passe sem parar.\""],
					"Atravesse o campo de Lâmpadas"],
				[8450, 8800, "", [], "Descanse na Lanterna Negra (E)"],
				[8800, 9800, "um_f_sombra", ["IRIS: \"Uma Sombra Imitadora. Ela repete o que você faz, um segundo depois.\"",
					"IRIS: \"No escuro o Toque não pega nela. Só a luz a desfaz: passe pela Lâmpada sem parar e deixe ela vir atrás.\"",
					"IRIS: \"Esta é só um eco fraco, não machuca. As próximas machucam.\""], "Leve a Sombra até a luz"],
				[9800, 11250, "um_f_sombra2", ["IRIS: \"Duas Sombras. Se você parar, elas te alcançam. A Lâmpada está mais à frente.\""],
					"Leve as duas Sombras até a Lâmpada"],
				[11250, 11450, "", [], "Descanse na Lanterna Negra (E)"],
				[11450, 12150, "um_f_atravessar", ["IRIS: \"Uma Membrana. Andando, ela segura você.\"",
					"IRIS: \"Shift: Atravessar. Por um instante você vira sombra: passa pela Membrana, e a luz não pega.\""],
					"Atravesse a Membrana (Shift)"],
				[12150, 14050, "um_f_rasga", ["IRIS: \"Um Rasga-Vão mora naquele rasgo. Quando ele brilhar, saia da linha ou Atravesse.\"",
					"IRIS: \"Depois do bote ele fica preso uns segundos. É a hora de drenar.\""], "Passe pelos Rasga-Vãos"],
				[14050, 15500, "um_f_farol", ["IRIS: \"A Ponte de Sombra só existe onde a luz não bate. O Farol abre buracos nela.\"",
					"IRIS: \"F: Eclipse. Gasta um terço da energia e apaga toda a luz em volta por quatro segundos. Sem energia? Drene a Lâmpada.\""],
					"Use o Eclipse (F) e cruze a Ponte"],
				[15500, 16800, "um_f_farol2", ["IRIS: \"Agora não tem chão embaixo. Passe no escuro, ou faça o escuro.\""], "Cruze a Ponte sob o Farol"],
				[16800, 17400, "um_f_olho", ["IRIS: \"Um Olho Farol. De frente, ele te prende na luz. Chegue por cima, invertida no teto, e drene.\""],
					"Drene o Olho Farol por cima"],
				[17400, 18350, "", [], "Cruze a última Ponte"],
				[18350, 8900 + I, "um_f_instante", ["IRIS: \"Ali dentro é o Instante: o segundo da explosão do Hélix, parado no ar. Cada sala tem o próprio tempo.\""],
					"Entre no Instante"],
				[8900 + I, 9760 + I, "um_f_relogio", ["IRIS: \"O Relógio manda no tempo desta sala. E para usar; A e D voltam e avançam; E ou pulo para soltar.\"",
					"IRIS: \"Volte o tempo até os destroços formarem uma escada. A barra no alto mostra o tempo da sala.\""],
					"Use o Relógio (E) e monte a escada de destroços"],
				[9760 + I, 11600 + I, "um_f_ponteiro", ["IRIS: \"A bancada caiu no vão. Pegue o Ponteiro, suba nela e segure E: ela volta para onde estava e te leva junto.\""],
					"Pegue o Ponteiro e volte no tempo em cima da bancada (segure E)"],
				[11600 + I, 12400 + I, "um_f_contagem", ["IRIS: \"A gravação dos últimos dez segundos antes da explosão. Eu contava a potência... e no fim vem o clarão.\"",
					"IRIS: \"Quando a contagem chegar perto de cem, fique atrás de um destroço, ou segure E para empurrar o clarão para trás.\""],
					"Atravesse a Contagem sem pegar o clarão"],
				[12400 + I, 14300 + I, "", [], "Atravesse a Contagem sem pegar o clarão"],
				[14300 + I, 17400 + I, "", [], "Toque o fragmento no ponto zero"],
			],
			# O Instante: salas com o tempo próprio; destroços [tipo, p0 (t = 0), p1 (t = 1), tamanho]
			"instante": [
				{"id": "c1", "modo": "relogio", "rect": Rect2(8900 + I, -700, 1100, 1300), "zero": Vector2(9560 + I, 40), "t0": 1.0,
					"relogio": Vector2(9180 + I, 300),
					"destrocos": [["laje", Vector2(9380 + I, 200), 0.4, Vector2(-140, -300)], ["bancada", Vector2(9510 + I, 100), 0.4, Vector2(230, -330)],
						["monitor", Vector2(9640 + I, 0), 0.4, Vector2(-260, -160)], ["porta", Vector2(9880 + I, 150), 0.4, Vector2(260, 160)]]},
				{"id": "c2", "modo": "ponteiro", "rect": Rect2(10000 + I, -700, 1600, 1300), "zero": Vector2(11400 + I, -300), "t0": 1.0,
					"ponteiro": Vector2(9900 + I, -120),
					"memorias": [[Vector2(11080 + I, -120), "tecnico"], [Vector2(11200 + I, -120), "tecnico"], [Vector2(11480 + I, -120), "iris"]],
					"destrocos_abs": [["bancada", Vector2(10590 + I, -120), Vector2(10002 + I, -120), Vector2(110, 22)],
						["porta", Vector2(11240 + I, -410), Vector2(11240 + I, -170), Vector2(120, 26)]]},
				{"id": "c5", "modo": "contagem", "rect": Rect2(12400 + I, -700, 1200, 1300), "zero": Vector2(13560 + I, -260), "t0": 0.0,
					"memorias": [[Vector2(13720 + I, -120), "daymon"]],
					"destrocos_abs": [["laje", Vector2(13470 + I, -210), Vector2(12330 + I, -210), Vector2(120, 24)],      # passa acima da cabeça de quem espera na beira
						["parede", Vector2(13470 + I, -360), Vector2(12720 + I, -300), Vector2(130, 26)],
						["bancada", Vector2(13440 + I, -20), Vector2(12980 + I, -60), Vector2(110, 22)],
						["tubo", Vector2(13480 + I, -470), Vector2(13230 + I, -330), Vector2(110, 22)],
						["porta", Vector2(13460 + I, 60), Vector2(13420 + I, -40), Vector2(120, 24)]]},
			],
			# Coração: fragmento no ponto zero, paradas do Eco, Dobras forçadas, Membranas e Lâmpadas que ele liga
			"coracao": {"fragmento": Vector2(14760 + I, -165), "paradas": [15960.0 + I, 16750.0 + I, 17050.0 + I], "fim": 17050.0 + I,
				"fundo": Vector2(13960.5 + I, -503.5),
				"dobras": [[Rect2(15380 + I, -420, 100, 300), -1.0], [Rect2(15820 + I, -420, 100, 300), 1.0],
					[Rect2(16180 + I, -420, 100, 300), -1.0], [Rect2(16620 + I, -420, 100, 300), 1.0]],
				"membranas": [Rect2(15700 + I, -420, 24, 300), Rect2(16420 + I, -420, 24, 300)],
				"lampadas": [Vector2(16050 + I, -230), Vector2(16780 + I, -300)]},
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
		s.ensaio = c.size() > 2 and c[2]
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
		co.position = d["coracao"].get("fundo", Vector2(13960.5, -503.5))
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
		# (vale também no meio do Atravessar: antes, quem cruzava a Dobra atravessando ficava invertido)
		if (db[0] as Rect2).has_point(c) and p.spec.z == Vector2.DOWN and p.spec.gs != db[1]:
			p.spec.forcar_inversao()
	var k := lit_at(c)
	if p.dash_t > 0.0 or main.transitioning or p.spec.transform_t > 0.0:
		k = 0.0                                   # Atravessar: corpo de sombra, a luz não pega
	if k > 0.0:
		p.exposure = minf(1.0, p.exposure + EXPO_SOBE * k * dt * Upgrades.expo_mult(main))
		if int(t * 10.0) != int((t - dt) * 10.0):
			AudioMgr.sfx("exposicao", Vector2.INF, -14.0 + 8.0 * p.exposure, 0.1)
		_iris_luz = true          # Umbra 2.0: a luz é explicada na sala segura do capítulo 3
	else:
		p.exposure = maxf(0.0, p.exposure - EXPO_DESCE * dt)
	if _segura(c):
		p.exposure = minf(p.exposure, EXPO_SEGURA)
	_roteiro(c)
	if p.exposure >= 1.0:
		p.exposure = 0.4
		p.hurt(c + Vector2(-p.facing * 20.0, 0.0))
		Fx.burst(level.fx, c, Color(1, 1, 1), 18, 260, 0.4, 0.06)


func _segura(c: Vector2) -> bool:
	for r in cfg.get("seguras", []):
		if (r as Rect2).has_point(c):
			return true
	return false


var _cap := -1
var _fala := -1


## Capítulos (título na primeira vez), falas da IRIS (uma vez cada) e a linha de objetivo do trecho.
func _roteiro(c: Vector2) -> void:
	if main.cena != null:
		return            # durante uma cena, nada de falas novas (elas tocam quando a cena acaba)
	if not main.events.has("um_hist_1") and c.x < 1000.0:
		# C2 · a chegada (CC70, quadro 1): o Daymon atravessa o vazio e o traje vira manto
		main.events["um_hist_1"] = true
		Cena.tocar(main, [{"quadro": "CC70_painel_1", "t": 6.0, "de": [Vector2(957, 542), 1.04], "para": [Vector2(898, 566), 1.09],
			"fala": "IRIS: \"Umbra. Daymon, o traje está virando sombra... é assim que se anda aqui.\""}])
		return
	var cap := UmArt.capitulo(c.x)
	if cap != _cap:
		_cap = cap
		var ev := "um_cap_%d" % cap
		if cap > 0 and not main.events.has(ev):
			main.events[ev] = true
			main.hud.show_title("CAPÍTULO %d" % (cap + 1), String(UmArt.CAPITULOS[cap]["nome"]))
			AudioMgr.sfx("modulo", Vector2.INF, -10.0, 0.0)
	var falas: Array = cfg.get("falas", [])
	for i in falas.size():
		var f: Array = falas[i]
		if c.x >= float(f[0]) and c.x < float(f[1]):
			if i != _fala:
				_fala = i
				var id := String(f[2])
				if id != "" and not main.events.has(id):
					main.events[id] = true
					main.hud.say(f[3], true)
			break
	var obj := ""
	if _fala >= 0 and _fala < falas.size():
		obj = String(falas[_fala][4])
	if eco != null and is_instance_valid(eco) and frag_roubado and not main.frags.has("umbra"):
		obj = "Alcance o Eco e tome o fragmento de volta"
	elif main.frags.has("umbra") and c.x > float(cfg["coracao"]["fragmento"].x) - 200.0:
		obj = "Volte pela fenda ao Hélix"
	main.hud.set_objetivo(obj)


func on_sombra_vista() -> void:
	_iris_sombra = true       # Umbra 2.0: a Sombra é explicada na sala segura do capítulo 4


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
## Posição de uma partícula de paralaxe: base é a posição dela numa célula de 1.500 × 900 que se repete pelo
## mundo; com prof = 1 ela fica presa ao mundo, abaixo de 1 fica mais longe (anda menos que a câmera).
static func _paralaxe(base: Vector2, cam: Vector2, prof: float) -> Vector2:
	var tela := Vector2(1500, 900)
	var rel := Vector2(fposmod(base.x - cam.x * prof, tela.x), fposmod(base.y - cam.y * prof, tela.y)) - tela / 2.0
	return cam + rel


func _draw_motes() -> void:
	if main.cam == null:
		return
	var c: Vector2 = main.cam.global_position
	if amb == null:
		amb = UmArt.tex("UM59_ambiente")
	var ce := amb.get_width() / 4.0
	var tom: Color = UmArt.ambiente(c.x, "fundo")      # a poeira toma a cor do capítulo
	# partículas presas ao mundo, em camadas (paralaxe 0,8 a 1,15): a câmera passa por elas, elas não a seguem.
	# Cada uma ocupa uma célula de 1.500 × 900 que se repete; o valor de "prof" decide o quanto ela anda.
	for i in 40:
		var prof := 0.8 + 0.35 * fmod(i * 0.618, 1.0)
		var base := Vector2(fmod(i * 131.7, 1500.0), fmod(i * 71.0, 900.0) - t * (10.0 + fmod(i * 7.3, 14.0)))
		var pos := _paralaxe(base, c, prof) + Vector2(sin(t * 0.5 + i) * 10.0, 0)
		var q := (i % 4) + 4 * (0 if i % 3 else (2 if i % 2 else 1))       # poeira, e às vezes névoa ou fio
		var src := Rect2(Vector2(q % 4, floori(q / 4.0)) * ce, Vector2(ce, ce))
		var tam := 128.0 * prof
		motes.draw_texture_rect_region(amb, Rect2(pos - Vector2(tam, tam) / 2.0, Vector2(tam, tam)), src, Color(tom, 0.5 * prof))
	for i in 50:
		var prof2 := 0.85 + 0.3 * fmod(i * 0.381, 1.0)
		var spd := 18.0 + fmod(i * 13.7, 30.0)
		var base2 := Vector2(fmod(i * 97.13, 1500.0), fmod(i * 53.0, 900.0) - t * spd)
		var pos2 := _paralaxe(base2, c, prof2) + Vector2(sin(t * 0.7 + i) * 12.0, 0)
		var a := (0.12 + 0.18 * fmod(i * 0.37, 1.0)) * prof2
		motes.draw_circle(pos2, (1.2 + fmod(i * 0.61, 1.6)) * prof2, Color(UmArt.BORDA.lightened(0.3) * tom, a))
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
