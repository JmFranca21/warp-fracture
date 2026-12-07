class_name CcFinal
extends CanvasLayer
## A Inversão e o fim (roteiro 7.4 Final, cenas C8 e C9). Cena interativa, sem derrota:
##   1. o Eco agarra Daymon pelas costas · 2. tela dividida: segurar E enche a barra (soltar só pausa) e o Eco fala
##   3. "Estender a mão" (E, a única opção) · 4. as mãos se tocam: o Eco vira fumaça e entra nas faixas do traje
##   (violeta por um segundo, depois ciano) · 5. montagem dos quatro universos se curando e os portais fechando
##   6. epílogo no Hélix de manhã, IRIS reinicia · 7. créditos com o tema completo · 8. "quinto sinal detectado".
## Salva "jogo_completo" e libera o Modo Fratura. Agarrar, espelho e dissolução com as folhas EC107 (células de
## 768 × 512, pivô (384, 496), a 0,55× na tela); a mão do Daymon com a CC60. Quadros de história: o toque e os
## quatro mundos se curando (CC71, e a UM54 para Umbra), o epílogo, os créditos e o quinto sinal (CC72).

const FALAS := ["Se você fechar, eu fico sozinho de novo.", "Eu lembro de tudo que você lembra.", "Eu sou o que ficou do lado de lá."]
const BARRA_T := 12.0
const CREDITOS := [
	["WARP FRACTURE", 40], ["", 20],
	["Criação, direção e design", 18], ["João Marcelo França Batista", 26], ["", 18],
	["Fase de Nivária", 18], ["Caio", 26], ["", 18],
	["Direção de arte", 18], ["Diretor de arte do projeto (padrões DA-01 a DA-04)", 22], ["", 18],
	["Programação, roteiro das fases 4 e final, som e música", 18], ["Claude (Anthropic)", 22], ["", 18],
	["Feito com Godot Engine", 18], ["", 30],
	["Daymon voltou para casa.", 24], ["O Eco também.", 24], ["", 40],
	["Obrigado por jogar.", 28],
]

var main
var camara
var tela: Control
var est := "agarra"
var t := 0.0
var et := 0.0
var barra := 0.0
var fala := -1
var segura := false
var cred_y := 0.0
var rapido := false
const DISSOLVER_MS := [150, 95, 200, 200, 200, 200, 200, 170, 130, 390]     # EC107: 1.935 ms ao todo
const CENA := 0.55          # fator das folhas EC107 na tela (cinema), sobre o original


func _ready() -> void:
	layer = 9
	process_mode = Node.PROCESS_MODE_PAUSABLE
	tela = Control.new()
	tela.set_anchors_preset(Control.PRESET_FULL_RECT)
	tela.mouse_filter = Control.MOUSE_FILTER_IGNORE
	tela.draw.connect(_draw_tela)
	add_child(tela)
	main.state = "final"
	main.hud.visible = false
	camara.fase = "inversao"
	AudioMgr.music("")
	AudioMgr.sfx("eco_agarra", Vector2.INF, 0.0, 0.0)
	main.add_shake(10.0)


func _passa(novo: String) -> void:
	est = novo
	et = 0.0


func _physics_process(dt: float) -> void:
	t += dt
	et += dt
	var e_press := Input.is_action_pressed("interact")
	var e_just := Input.is_action_just_pressed("interact")
	var conf := Input.is_action_just_pressed("confirm")
	match est:
		"agarra":
			if et > 1.6:
				_passa("espelho")
				AudioMgr.music("final_piano")
		"espelho":
			# o quadro da tela dividida (CC71, quadro 1) antes da parte jogável
			if et > 3.5 or (conf and et > 0.8):
				_passa("dividida")
		"dividida":
			segura = e_press
			if segura:
				barra = minf(1.0, barra + dt / BARRA_T)
			var nf := mini(2, int(barra * 3.0))
			if barra > 0.02 and nf > fala:
				fala = nf
				AudioMgr.sfx("eco_dobra", Vector2.INF, -14.0, 0.0)
			if barra >= 1.0:
				_passa("mao")
		"mao":
			if e_just and et > 0.4:
				_passa("toque")
				AudioMgr.sfx("cura", Vector2.INF, 0.0, 0.0)
				AudioMgr.sfx("eco_dobra", Vector2.INF, -4.0, 0.0)
		"toque":
			if et > 6.2:
				_passa("montagem")
				AudioMgr.sfx("portal", Vector2.INF, -4.0, 0.0)
		"montagem":
			if int((et - dt) / 3.0) != int(et / 3.0) and et < 12.5:
				AudioMgr.sfx("portal_abre", Vector2.INF, -10.0, 0.0)
			if et > 14.0:
				_passa("epilogo")
				AudioMgr.music("")
		"epilogo":
			if et > 11.0 or (conf and et > 2.0):
				_passa("creditos")
				_salva()
				camara.fase = "creditos"
				cred_y = 0.0
		"creditos":
			if conf:
				rapido = not rapido
			cred_y += dt * (52.0 if not rapido else 220.0)
			if cred_y > CREDITOS.size() * 44.0 + 820.0:
				_passa("sinal")
				camara.parar_musica()
				AudioMgr.sfx("bolhas", Vector2.INF, 0.0, 0.0)
		"sinal":
			if int((et - dt) * 1.2) != int(et * 1.2) and et < 6.0:
				AudioMgr.sfx("bolhas", Vector2.INF, -6.0, 0.1)
			if et > 3.0 and conf:
				_sair()
	tela.queue_redraw()


func _salva() -> void:
	main.events["jogo_completo"] = true
	main.events["modo_fratura"] = true
	main.checkpoint_level = "lab"
	main.checkpoint_pos = Vector2(6470, 680)
	main.save_now()


func _sair() -> void:
	main.hud.visible = true
	main.state = "level"
	main.show_menu()
	queue_free()


# ------------------------------------------------------------------ desenho
func _draw_tela() -> void:
	var sz := tela.get_viewport_rect().size
	match est:
		"agarra":
			var a := clampf(et / 1.4, 0.0, 1.0)
			tela.draw_rect(Rect2(Vector2.ZERO, sz), Color(0, 0, 0, 0.6 + 0.3 * a))
			tela.draw_rect(Rect2(Vector2.ZERO, sz), Color(EcoFinal.MAGENTA, 0.25 * (1.0 - a)))
			_ec107(sz, "EC107_agarrar", mini(5, int(et / 1.4 * 6.0)), 6, Vector2(sz.x * 0.5, sz.y * 0.8), false)
			_texto(sz, sz.y * 0.14, "O Eco agarra Daymon pelas costas.", 22, Color(1, 0.85, 0.95, a))
		"espelho":
			var a := clampf(minf(et / 0.6, (3.5 - et) / 0.4), 0.0, 1.0)
			tela.draw_rect(Rect2(Vector2.ZERO, sz), Color(0, 0, 0))
			UmArt.quadro(tela, "CC71_painel_1", sz, et / 3.5, [Vector2(960, 540), 1.04], [Vector2(960, 560), 1.1], a)
			_texto(sz, sz.y * 0.9, "Daymon na luz da máquina. O Eco, do outro lado do espelho.", 20, Color(0.9, 0.95, 1.0, a))
		"dividida", "mao":
			_dividida(sz)
		"toque":
			_toque(sz)
		"montagem":
			_montagem(sz)
		"epilogo":
			_epilogo(sz)
		"creditos":
			_creditos(sz)
		"sinal":
			_sinal(sz)


## Legenda dos quadros: faixa escura translúcida atrás do texto (o céu de Ferrumgrado é claro).
func _legenda(sz: Vector2, s: String) -> void:
	tela.draw_rect(Rect2(0, sz.y * 0.1 - 30.0, sz.x, 44.0), Color(0, 0, 0, 0.45))
	_texto(sz, sz.y * 0.1, s, 22, Color(1, 1, 1, 0.95))


func _texto(sz: Vector2, y: float, s: String, tam: int, c: Color) -> void:
	Art.text(tela, Vector2(0, y), s, tam, c, HORIZONTAL_ALIGNMENT_CENTER, sz.x, 4)


## Célula q de uma folha EC107 com o pivô (384, 496) em pos, a CENA × altura da tela / 720; espelhada se flip.
func _ec107(sz: Vector2, nome: String, q: int, cols: int, pos: Vector2, flip: bool) -> void:
	var e := CENA * sz.y / 720.0
	tela.draw_set_transform(pos, 0.0, Vector2(-1.0 if flip else 1.0, 1.0))
	UmArt.draw_cell(tela, nome, q, 768, 512, cols, Rect2(-Vector2(384, 496) * e, Vector2(768, 512) * e))
	tela.draw_set_transform(Vector2.ZERO, 0.0, Vector2.ONE)


## Célula q de uma folha CC60 (Daymon, 384 × 512, apoio (192, 472)) com os pés em pos, na mesma escala da EC107.
func _cc60(sz: Vector2, nome: String, q: int, pos: Vector2) -> void:
	var e := CENA * sz.y / 720.0
	UmArt.draw_cell(tela, nome, q, 384, 512, 4, Rect2(pos - CcDaymon.APOIO * e, Vector2(384, 512) * e))


## Pivôs de Daymon e do Eco espelhado para as mãos se encontrarem no eixo da tela (EC107: X − 134 s e X + 114 s).
func _pares(sz: Vector2, afasta: float) -> Array:
	var e := CENA * sz.y / 720.0
	var x := sz.x / 2.0
	var y := sz.y * 0.8
	return [Vector2(x - 134.0 * e - afasta, y), Vector2(x + 114.0 * e + afasta, y)]


func _dividida(sz: Vector2) -> void:
	var meio := sz.x / 2.0
	# esquerda: Daymon na luz da máquina · direita: o Eco no escuro, espelhado
	tela.draw_rect(Rect2(0, 0, meio, sz.y), Color("1b2a3e"))
	tela.draw_circle(Vector2(meio * 0.35, sz.y * 0.3), sz.y * 0.5, Color(0.45, 0.85, 1.0, 0.12))
	tela.draw_rect(Rect2(meio, 0, meio, sz.y), Color("07040c"))
	tela.draw_line(Vector2(meio, 0), Vector2(meio, sz.y), Color(1, 1, 1, 0.5), 2.0)
	if est == "dividida":
		var par := _pares(sz, 150.0 * (1.0 - barra) + 30.0)
		_cc60(sz, "CC60_mao", 0 if barra < 0.5 else 1, par[0])
		_ec107(sz, "EC107_espelho", int(t * 8.0) % 6, 6, par[1], true)
	else:
		# "Estender a mão": elevar e estender (quadros 1–5) e parar perto do contato
		var q := mini(4, 1 + int(et / 0.18))
		var par := _pares(sz, 30.0 * (1.0 - clampf(et / 0.7, 0.0, 1.0)))
		_cc60(sz, "CC60_mao", q, par[0])
		_ec107(sz, "EC107_mao", 6 + q, 6, par[1], true)
	if fala >= 0:
		_texto(sz, sz.y * 0.16, "ECO: \"" + FALAS[fala] + "\"", 22, Color(1.0, 0.8, 0.95, 0.95))
	var w := 420.0
	var r := Rect2((sz.x - w) / 2.0, sz.y - 70.0, w, 12.0)
	tela.draw_rect(r, Color(0, 0, 0, 0.7))
	tela.draw_rect(Rect2(r.position, Vector2(w * barra, r.size.y)), Color(0.45, 0.85, 1.0))
	tela.draw_rect(r, Color(1, 1, 1, 0.5), false, 1.0)
	if est == "dividida":
		var s := "Segure E" if not segura else "Segurando a alavanca..."
		_texto(sz, sz.y - 82.0, s, 18, Color(1, 1, 1, 0.65 + 0.35 * sin(t * 4.0)))
	else:
		_texto(sz, sz.y - 82.0, "[E] Estender a mão", 22, Color(1, 1, 1, 0.75 + 0.25 * sin(t * 5.0)))


## O toque: contato (quadro 6 das duas fileiras da mão) e a dissolução da EC107 — a fumaça do Eco entra no
## Traje Âncora, as faixas ficam violetas (quadros 3–7) e voltam ao ciano (8–10).
func _toque(sz: Vector2) -> void:
	# o toque pintado (CC71, quadro 2) por 2 s; depois a dissolução da EC107 no escuro que clareia
	const PINTADO := 2.0
	var meio := sz.x / 2.0
	var d := et - PINTADO
	var k := clampf(d / 1.2, 0.0, 1.0)
	tela.draw_rect(Rect2(Vector2.ZERO, sz), Color("120c1e").lerp(Color("1b2a3e"), k))
	var ea := clampf(1.0 - (d - 1.2) / 1.2, 0.0, 1.0)
	if ea > 0.0:
		tela.draw_rect(Rect2(meio, 0, meio, sz.y), Color("07040c", ea))
	if d > 0.0:
		var par := _pares(sz, 0.0)
		var ms := d * 1000.0
		var q := 0
		while q < DISSOLVER_MS.size() - 1 and ms > DISSOLVER_MS[q]:
			ms -= DISSOLVER_MS[q]
			q += 1
		_ec107(sz, "EC107_dissolver", q, 10, par[0], false)
	var pa := clampf(1.0 - (et - PINTADO) / 0.5, 0.0, 1.0)
	if pa > 0.0:
		UmArt.quadro(tela, "CC71_painel_2", sz, et / PINTADO, [Vector2(960, 470), 1.08], [Vector2(960, 470), 1.16], pa)
		tela.draw_rect(Rect2(Vector2.ZERO, sz), Color(1, 1, 1, clampf(0.6 - et * 2.0, 0.0, 0.6)))
	if et > 4.8:
		_texto(sz, sz.y * 0.18, "A máquina inverte.", 22, Color(0.85, 0.95, 1.0, clampf(et - 4.8, 0.0, 1.0)))


func _montagem(sz: Vector2) -> void:
	var i := mini(3, int(et / 3.0))
	var k := fmod(et, 3.0) / 3.0
	var u: String = Camara.ORDEM[i]
	if et < 12.0:
		# os quatro mundos se curando (CC71, quadros 3 a 5; Umbra com o ponto zero da UM54)
		match u:
			"verdamia":
				UmArt.quadro(tela, "CC71_painel_3", sz, k, [Vector2(1050, 520), 1.04], [Vector2(1100, 500), 1.1])
				_legenda(sz, "Verdâmia: as luzes da floresta acalmam.")
			"deserto":
				UmArt.quadro(tela, "CC71_painel_4", sz, k, [Vector2(900, 560), 1.04], [Vector2(960, 600), 1.1])
				_legenda(sz, "Ferrumgrado: as fábricas param. Silêncio.")
			"nivaria":
				UmArt.quadro(tela, "CC71_painel_5", sz, k, [Vector2(900, 540), 1.04], [Vector2(760, 520), 1.1])
				_legenda(sz, "Nivária: depois da longa noite, o céu clareia.")
			"umbra":
				UmArt.quadro(tela, "UM54_coracao", sz, k, [Vector2(1600, 720), 1.0], [Vector2(1600, 700), 1.08], 1.0,
					Rect2(320, 0, 2560, 1440))
				_legenda(sz, "Umbra: só o vazio, quieto.")
		tela.draw_rect(Rect2(Vector2.ZERO, sz), Color(0, 0, 0, clampf(1.0 - k * 6.0, 0.0, 1.0) * 0.8 + clampf((k - 0.85) * 6.0, 0.0, 1.0)))
	else:
		# os portais fechando um por um
		tela.draw_rect(Rect2(Vector2.ZERO, sz), Color("04060c"))
		for j in 4:
			var cc := Vector2(sz.x * (0.2 + 0.2 * j), sz.y * 0.5)
			var fecha := clampf((et - 12.0 - j * 0.4) / 0.4, 0.0, 1.0)
			var col: Color = Camara.COR[Camara.ORDEM[j]]
			tela.draw_colored_polygon(Art.ellipse(cc, 40.0 * (1.0 - fecha) + 1.0, 70.0 * (1.0 - fecha) + 1.0, 20), Color(col, 0.7))


func _epilogo(sz: Vector2) -> void:
	# 1 · o Hélix de manhã (CC72, quadro 1): Daymon na luz, erguendo o olhar (CC60, monitor) · 2 · no terminal da IRIS
	const TROCA := 4.6
	tela.draw_rect(Rect2(Vector2.ZERO, sz), Color(0, 0, 0))
	if et < TROCA + 0.5:
		var a1 := clampf(minf(et / 1.2, (TROCA + 0.5 - et) / 0.5), 0.0, 1.0)
		var m: Array = UmArt.quadro(tela, "CC72_painel_1", sz, et / TROCA, [Vector2(960, 535), 1.04], [Vector2(983, 515), 1.06], a1)
		var q := 0
		var ms := (et - 1.0) * 1000.0
		while q < 3 and ms > float(CcDaymon.MS["CC60_monitor"][q]):
			ms -= float(CcDaymon.MS["CC60_monitor"][q])
			q += 1
		var e: float = 1.42 * float(m[1])
		var pes: Vector2 = (Vector2(600, 930) - (m[0] as Vector2)) * float(m[1])
		UmArt.draw_cell(tela, "CC60_monitor", q, 384, 512, 4, Rect2(pes - CcDaymon.APOIO * e, Vector2(384, 512) * e),
			Color(1, 1, 1, a1))
		if et > 1.4:
			Art.text(tela, Vector2(60, 80), "IRIS: \"Sistemas estáveis.\"", 20, Color(0.85, 0.96, 1.0, clampf((et - 1.4) / 0.6, 0.0, 1.0) * a1),
				HORIZONTAL_ALIGNMENT_LEFT, -1, 4)
	if et > TROCA:
		var e2 := et - TROCA
		var a2 := clampf(e2 / 0.6, 0.0, 1.0)
		var m2: Array = UmArt.quadro(tela, "CC72_painel_2", sz, e2 / 6.0, [Vector2(950, 540), 1.05], [Vector2(975, 555), 1.09], a2)
		var caixa := Vector2(134, 140) - (m2[0] as Vector2)
		var linhas := ["IRIS: \"Daymon... o traje registra uma assinatura a mais.\"", "IRIS: \"Ela é sua.\""]
		for i in linhas.size():
			var la := clampf((e2 - 0.8 - i * 2.4) / 0.6, 0.0, 1.0)
			if la > 0.0:
				Art.text(tela, caixa * float(m2[1]) + Vector2(0, i * 34), linhas[i], 20, Color(0.85, 0.96, 1.0, la),
					HORIZONTAL_ALIGNMENT_LEFT, -1, 4)


func _creditos(sz: Vector2) -> void:
	# a Máquina desligada (CC72): a rolagem corre na faixa escura do meio, (536, 76)–(1.384, 992) da imagem
	var fim := CREDITOS.size() * 44.0 + 820.0
	var m: Array = UmArt.quadro(tela, "CC72_creditos", sz, cred_y / fim, [Vector2(965, 540), 1.04], [Vector2(970, 550), 1.06])
	var e: float = m[1]
	var topo := (76.0 - (m[0] as Vector2).y) * e
	var base := (992.0 - (m[0] as Vector2).y) * e
	var cx := (680.0 - (m[0] as Vector2).x) * e       # à esquerda da Máquina (eixo em x 1.358 da imagem)
	var y := base + 40.0 - cred_y
	for l in CREDITOS:
		if y > topo and y < base:
			var borda := clampf(minf(y - topo, base - y) / 60.0, 0.0, 1.0)
			var cor := Color(0.85, 0.92, 1.0) if int(l[1]) >= 22 else Color(0.55, 0.65, 0.78)
			Art.text(tela, Vector2(cx - 330.0, y), String(l[0]), int(l[1]), Color(cor, borda), HORIZONTAL_ALIGNMENT_CENTER, 660.0, 4)
		y += 44.0
	Art.text(tela, Vector2(0, sz.y - 20), "ENTER: acelerar", 13, Color(1, 1, 1, 0.35), HORIZONTAL_ALIGNMENT_RIGHT, sz.x - 20)


func _sinal(sz: Vector2) -> void:
	# o vidro do terminal de perto (CC72, quadro 3), com as bolhas; o aviso no centro do vidro
	var a := clampf(et / 0.8, 0.0, 1.0)
	tela.draw_rect(Rect2(Vector2.ZERO, sz), Color(0, 0, 0))
	var m: Array = UmArt.quadro(tela, "CC72_painel_3", sz, et / 6.0, [Vector2(960, 540), 1.04], [Vector2(960, 540), 1.06], a)
	var centro: Vector2 = (Vector2(960, 503) - (m[0] as Vector2)) * float(m[1])
	if fmod(t, 1.0) < 0.7 and et > 0.8:
		Art.text(tela, Vector2(0, centro.y + 8.0), "QUINTO SINAL DETECTADO", 26, Color(0.4, 1.0, 0.85), HORIZONTAL_ALIGNMENT_CENTER, sz.x, 4)
	for i in 10:
		var q := centro + Vector2(-200.0 + fmod(i * 71.0, 400.0), 150.0 - fmod(et * 40.0 + i * 37.0, 300.0))
		tela.draw_arc(q, 4.0 + i % 3, 0, TAU, 12, Color(0.6, 0.95, 1.0, 0.45 * a), 1.5, true)
	if et > 3.0:
		_texto(sz, sz.y - 60.0, "FIM  ·  Modo Fratura liberado  ·  ENTER volta ao menu", 18, Color(1, 1, 1, 0.6 + 0.3 * sin(t * 3.0)))
