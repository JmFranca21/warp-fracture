class_name CcFinal
extends CanvasLayer
## A Inversão e o fim (roteiro 7.4 Final, cenas C8 e C9). Cena interativa, sem derrota:
##   1. o Eco agarra Daymon pelas costas · 2. tela dividida: segurar E enche a barra (soltar só pausa) e o Eco fala
##   3. "Estender a mão" (E, a única opção) · 4. as mãos se tocam: o Eco vira fumaça e entra nas faixas do traje
##   (violeta por um segundo, depois ciano) · 5. montagem dos quatro universos se curando e os portais fechando
##   6. epílogo no Hélix de manhã, IRIS reinicia · 7. créditos com o tema completo · 8. "quinto sinal detectado".
## Salva "jogo_completo" e libera o Modo Fratura. Agarrar, espelho, mão e dissolução com as folhas EC107
## (células de 768 × 512, pivô (384, 496), a 0,55× na tela); montagem, epílogo e créditos provisórios até CC70–CC72.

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
				_passa("dividida")
				AudioMgr.music("final_piano")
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
			if et > 4.2:
				_passa("montagem")
				AudioMgr.sfx("portal", Vector2.INF, -4.0, 0.0)
		"montagem":
			if int((et - dt) / 3.0) != int(et / 3.0) and et < 12.5:
				AudioMgr.sfx("portal_abre", Vector2.INF, -10.0, 0.0)
			if et > 14.0:
				_passa("epilogo")
				AudioMgr.music("")
		"epilogo":
			if et > 9.0 or (conf and et > 2.0):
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


func _texto(sz: Vector2, y: float, s: String, tam: int, c: Color) -> void:
	Art.text(tela, Vector2(0, y), s, tam, c, HORIZONTAL_ALIGNMENT_CENTER, sz.x, 4)


## Célula q de uma folha EC107 com o pivô (384, 496) em pos, a CENA × altura da tela / 720; espelhada se flip.
func _ec107(sz: Vector2, nome: String, q: int, cols: int, pos: Vector2, flip: bool) -> void:
	var e := CENA * sz.y / 720.0
	tela.draw_set_transform(pos, 0.0, Vector2(-1.0 if flip else 1.0, 1.0))
	UmArt.draw_cell(tela, nome, q, 768, 512, cols, Rect2(-Vector2(384, 496) * e, Vector2(768, 512) * e))
	tela.draw_set_transform(Vector2.ZERO, 0.0, Vector2.ONE)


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
		_ec107(sz, "EC107_mao", 0 if barra < 0.5 else 1, 6, par[0], false)
		_ec107(sz, "EC107_espelho", int(t * 8.0) % 6, 6, par[1], true)
	else:
		# "Estender a mão": elevar e estender (quadros 1–5) e parar perto do contato
		var q := mini(4, 1 + int(et / 0.18))
		var par := _pares(sz, 30.0 * (1.0 - clampf(et / 0.7, 0.0, 1.0)))
		_ec107(sz, "EC107_mao", q, 6, par[0], false)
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
	var meio := sz.x / 2.0
	var k := clampf(et / 1.2, 0.0, 1.0)
	tela.draw_rect(Rect2(Vector2.ZERO, sz), Color("120c1e").lerp(Color("1b2a3e"), k))
	var ea := clampf(1.0 - (et - 1.2) / 1.2, 0.0, 1.0)
	if ea > 0.0:
		tela.draw_rect(Rect2(meio, 0, meio, sz.y), Color("07040c", ea))
	var par := _pares(sz, 0.0)
	if et < 0.12:
		_ec107(sz, "EC107_mao", 5, 6, par[0], false)
		_ec107(sz, "EC107_mao", 11, 6, par[1], true)
	else:
		var ms := (et - 0.12) * 1000.0
		var q := 0
		while q < DISSOLVER_MS.size() - 1 and ms > DISSOLVER_MS[q]:
			ms -= DISSOLVER_MS[q]
			q += 1
		_ec107(sz, "EC107_dissolver", q, 10, par[0], false)
	if et > 2.8:
		_texto(sz, sz.y * 0.18, "A máquina inverte.", 22, Color(0.85, 0.95, 1.0, clampf(et - 2.8, 0.0, 1.0)))


func _montagem(sz: Vector2) -> void:
	var i := mini(3, int(et / 3.0))
	var k := fmod(et, 3.0) / 3.0
	var u: String = Camara.ORDEM[i]
	var c: Color = Camara.COR[u]
	if et < 12.0:
		match u:
			"verdamia":
				tela.draw_rect(Rect2(Vector2.ZERO, sz), Color("0b1f1c"))
				for j in 7:
					var x := sz.x * (0.08 + 0.14 * j)
					var h := sz.y * (0.35 + 0.1 * sin(j * 1.7))
					tela.draw_rect(Rect2(x - 8, sz.y - h, 16, h), Color("173a2c"))
					tela.draw_colored_polygon(Art.ellipse(Vector2(x, sz.y - h), 60.0, 22.0, 18), Color("21543a"))
				for j in 30:
					var q := Vector2(fmod(j * 137.0, sz.x), sz.y * 0.9 - fmod(et * 30.0 + j * 41.0, sz.y * 0.7))
					tela.draw_circle(q, 3.0, Color(c, 0.6))
				_texto(sz, sz.y * 0.15, "Verdâmia: as luzes da floresta acalmam.", 22, Color(1, 1, 1, 0.85))
			"deserto":
				tela.draw_rect(Rect2(Vector2.ZERO, sz), Color("3a1d10"))
				tela.draw_circle(Vector2(sz.x * 0.7, sz.y * 0.3), 60.0, Color(1.0, 0.8, 0.5, 0.7))
				for j in 5:
					var x := sz.x * (0.1 + 0.18 * j)
					tela.draw_rect(Rect2(x, sz.y * 0.4, 50, sz.y * 0.6), Color("24120a"))
				_texto(sz, sz.y * 0.15, "Ferrumgrado: as fábricas param. Silêncio.", 22, Color(1, 1, 1, 0.85))
			"nivaria":
				tela.draw_rect(Rect2(Vector2.ZERO, sz), Color("0c1124").lerp(Color("7a8fc0"), k * 0.6))
				tela.draw_colored_polygon(PackedVector2Array([Vector2(0, sz.y), Vector2(sz.x * 0.3, sz.y * 0.45), Vector2(sz.x * 0.55, sz.y * 0.7),
					Vector2(sz.x * 0.8, sz.y * 0.4), Vector2(sz.x, sz.y * 0.6), Vector2(sz.x, sz.y)]), Color("dfe8f6"))
				_texto(sz, sz.y * 0.15, "Nivária: depois da longa noite, o céu clareia.", 22, Color(0.1, 0.12, 0.2, 0.85))
			"umbra":
				tela.draw_rect(Rect2(Vector2.ZERO, sz), Color("07060f"))
				for j in 5:
					var cc := Vector2(sz.x * (0.15 + 0.18 * j), sz.y * (0.5 + 0.1 * sin(j * 2.0)))
					tela.draw_colored_polygon(Art.ellipse(cc, 70.0, 20.0, 12), UmArt.ROCHA[0])
					tela.draw_line(cc + Vector2(-64, -4), cc + Vector2(64, -4), Color(UmArt.BORDA, 0.5), 2.0)
				_texto(sz, sz.y * 0.15, "Umbra: só o vazio, quieto.", 22, Color(1, 1, 1, 0.85))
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
	var a := clampf(et / 1.5, 0.0, 1.0)
	tela.draw_rect(Rect2(Vector2.ZERO, sz), Color("0d131d"))
	# o Hélix em silêncio, de manhã: a primeira luz natural do jogo, por uma rachadura no teto
	var topo := Vector2(sz.x * 0.62, 0)
	tela.draw_colored_polygon(PackedVector2Array([topo + Vector2(-20, 0), topo + Vector2(20, 0), Vector2(sz.x * 0.75, sz.y), Vector2(sz.x * 0.42, sz.y)]),
		Color(1.0, 0.85, 0.55, 0.22 * a))
	tela.draw_rect(Rect2(0, sz.y * 0.82, sz.x, sz.y * 0.18), Color("141c28"))
	# Daymon com o ciano de volta: o último quadro da dissolução (o Eco já está no traje)
	_ec107(sz, "EC107_dissolver", 9, 10, Vector2(sz.x * 0.55, sz.y * 0.82), false)
	var linhas := ["IRIS: \"Sistemas estáveis.\"", "IRIS: \"Daymon... o traje registra uma assinatura a mais.\"", "IRIS: \"Ela é sua.\""]
	for i in linhas.size():
		var la := clampf((et - 1.5 - i * 2.2) / 0.6, 0.0, 1.0)
		if la > 0.0:
			Art.text(tela, Vector2(60, 80 + i * 34), linhas[i], 20, Color(0.85, 0.96, 1.0, la), HORIZONTAL_ALIGNMENT_LEFT, -1, 4)


func _creditos(sz: Vector2) -> void:
	tela.draw_rect(Rect2(Vector2.ZERO, sz), Color("04060c"))
	var y := sz.y + 40.0 - cred_y
	for l in CREDITOS:
		if y > -40.0 and y < sz.y + 40.0:
			_texto(sz, y, String(l[0]), int(l[1]), Color(0.85, 0.92, 1.0) if int(l[1]) >= 22 else Color(0.55, 0.65, 0.78))
		y += 44.0
	Art.text(tela, Vector2(0, sz.y - 20), "ENTER: acelerar", 13, Color(1, 1, 1, 0.35), HORIZONTAL_ALIGNMENT_RIGHT, sz.x - 20)


func _sinal(sz: Vector2) -> void:
	tela.draw_rect(Rect2(Vector2.ZERO, sz), Color(0, 0, 0))
	var m := Rect2(sz.x / 2.0 - 220.0, sz.y / 2.0 - 110.0, 440.0, 220.0)
	tela.draw_rect(m, Color("0a1a1c"))
	tela.draw_rect(m, Color(0.3, 0.9, 0.8, 0.6), false, 2.0)
	if fmod(t, 1.0) < 0.7:
		_texto(sz, sz.y / 2.0 - 10.0, "QUINTO SINAL DETECTADO", 26, Color(0.4, 1.0, 0.85))
	for i in 12:
		var q := Vector2(m.position.x + 30.0 + fmod(i * 71.0, 380.0), m.end.y - fmod(et * 40.0 + i * 37.0, 200.0))
		tela.draw_arc(q, 4.0 + i % 3, 0, TAU, 12, Color(0.5, 0.95, 1.0, 0.6), 1.5, true)
	if et > 3.0:
		_texto(sz, sz.y - 60.0, "FIM  ·  Modo Fratura liberado  ·  ENTER volta ao menu", 18, Color(1, 1, 1, 0.6 + 0.3 * sin(t * 3.0)))
