class_name Hud
extends Control
## Interface: Integridade, Energia de Fase, Células, fragmentos, dicas, títulos de área, pausa e vitória.

var main
var t := 0.0
var prompt := ""
var tip := ""
var tip_a := 0.0
var notice_txt := ""
var notice_t := 0.0
var title := ""
var subtitle := ""
var title_t := -1.0
var banner_a := ""
var banner_b := ""
var banner_t := -1.0
var dmg_t := 0.0
var cell_pulse := 0.0
var energy_disp := 0.0
var denied_t := 0.0
var paused_shown := false
var pause_screen := "main"
var pause_list := MenuList.new()
var map_open := false
var victory := false
var victory_t := 0.0
var victory_kind := "fim"    # "fim": fim da versão (fragmento do Deserto)
var objetivo := ""          # linha de objetivo no topo (capítulos de Umbra, atos da Câmara)
var objetivo_t := 0.0
var medidor: Array = []      # [rótulo, valor 0–1, marca (-1 = nenhuma), cor]: o tempo das salas do Instante
var medidor_vida := 0.0
var say_lines: Array = []    # falas de IRIS em fila (caixa de diálogo curta)
var say_t := 0.0
const SAY_TIME := 4.2


func _ready() -> void:
	set_anchors_preset(Control.PRESET_FULL_RECT)
	mouse_filter = Control.MOUSE_FILTER_IGNORE


func reset() -> void:
	prompt = ""
	tip = ""
	tip_a = 0.0
	notice_t = 0.0
	title_t = -1.0
	banner_t = -1.0
	paused_shown = false
	map_open = false
	victory = false
	say_lines = []
	objetivo = ""


func set_prompt(s: String) -> void:
	prompt = s


## Barra embaixo do objetivo; precisa ser renovada a cada quadro (some 0,2 s depois do último pedido).
func set_medidor(rotulo: String, v: float, marca := -1.0, cor := Color(1.0, 0.8, 0.5)) -> void:
	medidor = [rotulo, clampf(v, 0.0, 1.0), marca, cor]
	medidor_vida = 0.2


## Troca a linha de objetivo do topo da tela ("" esconde).
func set_objetivo(s: String) -> void:
	if s == objetivo:
		return
	objetivo = s
	objetivo_t = 0.0


func show_tip(s: String) -> void:
	tip = s


func hide_tip() -> void:
	tip = ""


func notice(s: String) -> void:
	notice_txt = s
	notice_t = 3.0


func show_title(a: String, b: String) -> void:
	title = a
	subtitle = b
	title_t = 0.0


func show_banner(a: String, b: String) -> void:
	banner_a = a
	banner_b = b
	banner_t = 0.0


## Fala curta na caixa de diálogo (não pausa o jogo). Cada linha fica SAY_TIME s.
func say(lines: Array, troca := false) -> void:
	if troca:
		say_lines.clear()          # a fala nova substitui o que sobrou da anterior
		say_t = 0.0
	for l in lines:
		say_lines.append(String(l))
	if say_t <= 0.0:
		say_t = SAY_TIME


func damage() -> void:
	dmg_t = 0.35


func pulse_cells() -> void:
	cell_pulse = 0.3


func energy_denied() -> void:
	denied_t = 0.4
	AudioMgr.sfx("negado", Vector2.INF, 0.0, 0.0)


func show_victory() -> void:
	victory = true
	victory_t = 0.0


func _process(dt: float) -> void:
	t += dt
	tip_a = move_toward(tip_a, 1.0 if tip != "" else 0.0, dt * 4.0)
	notice_t -= dt
	objetivo_t += dt
	medidor_vida -= dt
	if title_t >= 0.0:
		title_t += dt
		if title_t > 4.5:
			title_t = -1.0
	if banner_t >= 0.0:
		banner_t += dt
		if banner_t > 6.0:
			banner_t = -1.0
	dmg_t = maxf(0.0, dmg_t - dt)
	cell_pulse = maxf(0.0, cell_pulse - dt)
	denied_t = maxf(0.0, denied_t - dt)
	if victory:
		victory_t += dt
	if not say_lines.is_empty():
		say_t -= dt
		if say_t <= 0.0:
			say_lines.pop_front()
			say_t = SAY_TIME if not say_lines.is_empty() else 0.0
	if main != null and is_instance_valid(main.player):
		energy_disp = lerpf(energy_disp, main.player.energy, 1.0 - exp(-dt * 10.0))
	queue_redraw()


func _draw() -> void:
	var sz := get_viewport_rect().size
	if dmg_t > 0.0:
		var a := dmg_t / 0.35
		draw_rect(Rect2(Vector2.ZERO, sz), Color(1, 1, 1, 0.12 * a))
	if main == null:
		return
	var p: Player = main.player
	if p != null and is_instance_valid(p) and not victory:
		_draw_stats(p)
	if objetivo != "" and not victory and title_t < 0.0:
		_draw_objetivo(sz)
	if medidor_vida > 0.0 and not medidor.is_empty() and not victory and title_t < 0.0:
		_draw_medidor(sz)
	if title_t >= 0.0:
		_draw_title(sz)
	if banner_t >= 0.0:
		_draw_banner(sz)
	if notice_t > 0.0:
		var na := clampf(notice_t, 0.0, 1.0)
		Art.text(self, Vector2(0, sz.y * 0.2), notice_txt, 20, Color(0.85, 0.95, 1.0, na), HORIZONTAL_ALIGNMENT_CENTER, sz.x, 6)
	if tip_a > 0.01 and tip != "":
		var w := minf(820.0, sz.x - 80.0)
		var r := Rect2((sz.x - w) / 2.0, sz.y - 150.0, w, 74.0)
		draw_rect(r, Color(0.02, 0.04, 0.07, 0.72 * tip_a))
		draw_line(r.position, Vector2(r.end.x, r.position.y), Color(0.5, 0.85, 1.0, 0.6 * tip_a), 1.5)
		draw_multiline_string(Art.font(), r.position + Vector2(18, 28), tip, HORIZONTAL_ALIGNMENT_CENTER, w - 36.0, 17, 3, Color(0.88, 0.94, 1.0, tip_a))
	if not say_lines.is_empty() and not victory:
		var sw := minf(760.0, sz.x - 80.0)
		var sr := Rect2((sz.x - sw) / 2.0, sz.y - 236.0, sw, 70.0)
		var sa := clampf(minf(say_t, SAY_TIME - say_t) * 4.0, 0.0, 1.0)
		draw_rect(sr, Color(0.02, 0.04, 0.08, 0.82 * sa))
		draw_rect(Rect2(sr.position, Vector2(4, sr.size.y)), Color(0.35, 0.9, 1.0, 0.9 * sa))
		draw_multiline_string(Art.font(), sr.position + Vector2(20, 28), say_lines[0], HORIZONTAL_ALIGNMENT_LEFT, sw - 40.0, 17, 3, Color(0.88, 0.96, 1.0, sa))
	if prompt != "" and not victory:
		var pr := Rect2(sz.x / 2.0 - 190.0, sz.y - 62.0, 380.0, 36.0)
		draw_rect(pr, Color(0.02, 0.04, 0.07, 0.75))
		draw_rect(pr, Color(0.5, 0.85, 1.0, 0.5 + 0.2 * sin(t * 4.0)), false, 1.5)
		Art.text(self, pr.position + Vector2(0, 24), prompt, 18, Color(1, 1, 1), HORIZONTAL_ALIGNMENT_CENTER, pr.size.x)
	if main.level != null and main.level.boss_active and main.level.boss != null and is_instance_valid(main.level.boss):
		_draw_boss_bar(sz, main.level.boss)
	if p != null and is_instance_valid(p) and not victory and main.events.has("seletor") and main.level != null \
			and bool(main.level.data.get("seletor", false)):
		_draw_seletor(sz, p)
	if map_open:
		_draw_map(sz)
	elif paused_shown:
		_draw_pause(sz)
	if victory:
		_draw_victory(sz)


func _draw_stats(p: Player) -> void:
	var oc := Vector2(62, 64)
	var r := 32.0
	Art.poly(self, Art.circle(oc, r + 4.0, 40), Color(0.02, 0.03, 0.05, 0.85))
	var ratio := clampf(energy_disp / 99.0, 0.0, 1.0)
	if ratio > 0.01:
		var top := oc.y + r - 2.0 * r * ratio
		var pts := PackedVector2Array()
		for i in 48:
			var a := TAU * float(i) / 48.0
			var q := oc + Vector2(cos(a), sin(a)) * r
			q.y = maxf(q.y, top)
			pts.append(q)
		draw_colored_polygon(pts, Color(0.35, 0.85, 1.0, 0.85))
		draw_line(Vector2(oc.x - sqrt(maxf(0.0, r * r - pow(top - oc.y, 2))), top), Vector2(oc.x + sqrt(maxf(0.0, r * r - pow(top - oc.y, 2))), top), Color(0.85, 1.0, 1.0, 0.9), 2.0, true)
	var rim := Color(0.9, 0.95, 1.0, 0.95)
	if energy_disp >= 33.0:
		rim = Color(0.6, 1.0, 1.0, 0.8 + 0.2 * sin(t * 6.0))
	if denied_t > 0.0:
		rim = Color(1.0, 0.4, 0.3, 1.0)
	draw_arc(oc, r + 2.0, 0.0, TAU, 48, rim, 3.0, true)
	for k: int in [1, 2]:
		var yy := oc.y + r - 2.0 * r * (k / 3.0)
		draw_line(Vector2(oc.x + r - 6, yy), Vector2(oc.x + r + 2, yy), Color(1, 1, 1, 0.5), 1.5)
	for i in p.max_hp:
		var c := Vector2(122 + i * 30, 48)
		if i < p.hp:
			Art.poly(self, Art.shard(c, 1.0), Color(0.93, 0.95, 1.0))
			draw_line(c + Vector2(0, -10), c + Vector2(0, 8), Color(0.45, 0.85, 1.0, 0.8), 2.0)
		else:
			var sh := Art.shard(c, 1.0)
			sh.append(sh[0])
			draw_polyline(sh, Color(0.5, 0.6, 0.7, 0.6), 1.5, true)
	_draw_abilities(p)
	if p.form == "inverno":
		_draw_geada(p, Vector2(222, 88))
	elif p.form == "espectro":
		_draw_exposicao(p, Vector2(226, 90))
	var cc := Vector2(126, 90)
	var s := 1.0 + cell_pulse * 1.5
	Art.poly(self, PackedVector2Array([cc + Vector2(0, -8) * s, cc + Vector2(5, 0) * s, cc + Vector2(0, 8) * s, cc + Vector2(-5, 0) * s]), Color(0.55, 0.95, 1.0))
	Art.text(self, cc + Vector2(14, 7), str(main.cells), 20, Color(0.9, 0.95, 1.0), HORIZONTAL_ALIGNMENT_LEFT, -1, 4)
	var fx0 := get_viewport_rect().size.x - 40.0
	Art.text(self, Vector2(fx0 - 300, 40), "FRAGMENTOS", 14, Color(0.7, 0.8, 0.9, 0.8), HORIZONTAL_ALIGNMENT_RIGHT, 220)
	for i in 4:
		var fc := Vector2(fx0 - i * 22, 34)
		var pts2 := PackedVector2Array([fc + Vector2(0, -9), fc + Vector2(6, 0), fc + Vector2(0, 9), fc + Vector2(-6, 0)])
		if 3 - i < main.fragments:
			Art.poly(self, pts2, Color(0.75, 0.9, 1.0))
		else:
			pts2.append(pts2[0])
			draw_polyline(pts2, Color(0.5, 0.6, 0.7, 0.6), 1.5, true)


## Habilidades da forma atual, abaixo do orbe de energia: tecla, ícone e nome (revisão geral).
## O especial que custa energia acende quando há 1/3 do orbe; apagado, fica cinza.
func _draw_abilities(p: Player) -> void:
	var rows := []          # [tecla, nome, ícone, pronto]
	var pronto := energy_disp >= 32.5
	match p.form:
		"automato":
			rows = [["F", "ÍMÃ: argola ou drone", "ima", true], ["K", "PULSO MAGNÉTICO", "pulso", pronto]]
		"lince":
			rows = [["K", "CLARÃO", "pulso", pronto]]
		"espectro":
			rows = [["K", "INVERSÃO", "inversao", true], ["SHIFT", "ATRAVESSAR", "atravessar", true],
				["J", "TOQUE DRENANTE", "toque", true], ["F", "ECLIPSE", "eclipse", pronto]]
		"yeti":
			if main.modules.has("arpao"):
				rows.append(["F", "ARPÃO", "arpao", true])
			rows.append(["K", "CHUTE GIRATÓRIO", "chute", true])
		_:
			if main.modules.has("arpao"):
				rows.append(["F", "ARPÃO", "arpao", true])
			rows.append(["K", "TIRO CARREGADO", "carga", pronto])
	var y := 118.0
	for r in rows:
		var mc := Vector2(62, y)
		var on: bool = r[3]
		var col := Color(0.35, 0.92, 1.0, 0.9) if on else Color(0.5, 0.58, 0.66, 0.6)
		var white := Color(1, 1, 1, 0.95) if on else Color(0.7, 0.75, 0.8, 0.6)
		draw_circle(mc, 13.0, Color(0.02, 0.03, 0.05, 0.75))
		match r[2]:
			"arpao":
				draw_arc(mc, 11.0, 0, TAU, 24, col, 2.0, true)
				draw_line(mc + Vector2(-5, 5), mc + Vector2(4, -4), white, 2.0, true)
				draw_arc(mc + Vector2(4, -1), 4.0, -PI * 0.9, PI * 0.4, 10, white, 2.0, true)
			"ima":
				draw_arc(mc + Vector2(0, -1), 6.0, PI, TAU, 12, col, 4.0, true)
				draw_line(mc + Vector2(-6, -1), mc + Vector2(-6, 6), col, 4.0)
				draw_line(mc + Vector2(6, -1), mc + Vector2(6, 6), col, 4.0)
				draw_line(mc + Vector2(-8, 6), mc + Vector2(-4, 6), white, 3.0)
				draw_line(mc + Vector2(4, 6), mc + Vector2(8, 6), white, 3.0)
			"pulso":
				var k := 0.5 + 0.5 * sin(t * 5.0) if on else 0.0
				draw_circle(mc, 3.0, white)
				draw_arc(mc, 6.5 + k * 1.5, 0, TAU, 20, col, 2.0, true)
				draw_arc(mc, 10.5, 0, TAU, 24, Color(col, col.a * (0.4 + 0.4 * k)), 1.5, true)
			"carga":
				draw_circle(mc, 5.0 + (1.0 if on else 0.0), col)
				draw_line(mc + Vector2(-10, 0), mc + Vector2(-6, 0), white, 2.0)
			"inversao":
				draw_line(mc + Vector2(-3, -9), mc + Vector2(-3, 9), col, 2.0)
				draw_colored_polygon(PackedVector2Array([mc + Vector2(-7, 4), mc + Vector2(1, 4), mc + Vector2(-3, 10)]), col)
				draw_line(mc + Vector2(4, 9), mc + Vector2(4, -9), white, 2.0)
				draw_colored_polygon(PackedVector2Array([mc + Vector2(0, -4), mc + Vector2(8, -4), mc + Vector2(4, -10)]), white)
			"atravessar":
				for k2 in 3:
					draw_line(mc + Vector2(-9 + k2 * 4, -7), mc + Vector2(-9 + k2 * 4, 7), Color(col, 0.35 + 0.3 * k2), 2.0)
				draw_line(mc + Vector2(5, -9), mc + Vector2(5, 9), Color(0.55, 0.36, 0.96, 0.9), 3.0)
			"toque":
				draw_line(mc + Vector2(-8, 4), mc + Vector2(6, -2), col, 2.5, true)
				for f in 3:
					draw_line(mc + Vector2(6, -2), mc + Vector2(10, -6 + f * 3), white, 1.5, true)
			"eclipse":
				draw_circle(mc, 8.0, col)
				draw_circle(mc + Vector2(3, -2), 7.0, Color(0.02, 0.03, 0.05, 1.0))
			"chute":
				draw_arc(mc, 8.0, 0.4, TAU - 0.4, 18, col, 2.5, true)
				draw_colored_polygon(PackedVector2Array([mc + Vector2(8, -6), mc + Vector2(12, 1), mc + Vector2(4, 0)]), col)
		# contorno escuro: sem ele o texto sumia contra o céu claro e a areia do Deserto
		Art.text(self, mc + Vector2(18, 5), "%s  %s" % [r[0], r[1]], 13, Color(0.85, 0.94, 1.0, 1.0) if on else Color(0.62, 0.68, 0.74, 0.9),
			HORIZONTAL_ALIGNMENT_LEFT, -1.0, 4, Color(0.02, 0.03, 0.06, 0.85))
		y += 30.0


## Geada de Nivária: floco com três pontas que se enchem; pisca quando o traje congela.
func _draw_geada(p: Player, c: Vector2) -> void:
	var frozen: bool = p.frozen_t > 0.0
	var base := Color(0.85, 0.94, 1.0) if not frozen else Color(1.0, 1.0, 1.0, 0.5 + 0.5 * sin(t * 18.0))
	for i in 3:
		var a := -PI / 2.0 + TAU * i / 3.0
		var ponta := c + Vector2(cos(a), sin(a)) * 13.0
		var on: bool = i < p.geada or frozen
		draw_line(c, ponta, base if on else Color(0.45, 0.55, 0.65, 0.6), 3.0 if on else 1.5, true)
		draw_circle(ponta, 3.5 if on else 2.5, Color(0.75, 0.9, 1.0) if on else Color(0.3, 0.38, 0.46, 0.8))
	draw_circle(c, 3.0, base)
	if frozen:
		Art.text(self, c + Vector2(20, 6), "CONGELADO", 13, Color(0.85, 0.95, 1.0))


## Exposição de Umbra: olho com três pétalas que se enchem de branco (lê sem cor); pisca perto do dano.
func _draw_exposicao(p: Player, c: Vector2) -> void:
	var e: float = p.exposure
	var q := clampi(int(e * 3.0 + 0.001), 0, 3)
	if e >= 0.9 and fmod(t, 0.5) < 0.25:
		q = 4
	# célula de 64 × 64 a 0,53125×: 34 × 34 px no HUD
	UmArt.draw_cell(self, "UM90_exposicao", q, 64, 64, 5, Rect2(c - Vector2(17, 17), Vector2(34, 34)))
	if e > 0.05:
		Art.text(self, c + Vector2(22, 6), "EXPOSIÇÃO", 12, Color(1, 1, 1, 0.5 + 0.5 * e), HORIZONTAL_ALIGNMENT_LEFT, -1.0, 4, Color(0.02, 0.03, 0.06, 0.85))


## Objetivo atual, numa pílula no topo, no centro; pisca ao trocar.
func _draw_objetivo(sz: Vector2) -> void:
	var f := Art.font()
	var txt := objetivo
	var w := f.get_string_size(txt, HORIZONTAL_ALIGNMENT_LEFT, -1, 16).x + 56.0
	var r := Rect2((sz.x - w) / 2.0, 14.0, w, 30.0)
	var novo := clampf(1.0 - objetivo_t / 1.2, 0.0, 1.0)
	draw_rect(r, Color(0.02, 0.04, 0.07, 0.62))
	draw_rect(r, Color(0.5, 0.85, 1.0, 0.25 + 0.6 * novo * (0.5 + 0.5 * sin(t * 12.0))), false, 1.5)
	draw_colored_polygon(PackedVector2Array([r.position + Vector2(16, 15), r.position + Vector2(22, 9),
		r.position + Vector2(28, 15), r.position + Vector2(22, 21)]), Color(0.5, 0.85, 1.0, 0.9))
	Art.text(self, r.position + Vector2(36, 21), txt, 16, Color(0.88, 0.95, 1.0, 0.95), HORIZONTAL_ALIGNMENT_LEFT, -1, 3)


func _draw_medidor(sz: Vector2) -> void:
	var w := 300.0
	var r := Rect2((sz.x - w) / 2.0, 54.0 if objetivo != "" else 16.0, w, 12.0)
	var cor: Color = medidor[3]
	var v: float = medidor[1]
	Art.text(self, Vector2(0, r.position.y - 2.0), String(medidor[0]), 13, Color(cor, 0.9), HORIZONTAL_ALIGNMENT_CENTER, sz.x, 3)
	r.position.y += 6.0
	draw_rect(r.grow(2.0), Color(0.02, 0.03, 0.06, 0.7))
	draw_rect(Rect2(r.position, Vector2(r.size.x * v, r.size.y)), Color(cor, 0.85))
	draw_rect(r, Color(cor, 0.6), false, 1.0)
	var m: float = medidor[2]
	if m >= 0.0:
		var x := r.position.x + r.size.x * m
		draw_line(Vector2(x, r.position.y - 4.0), Vector2(x, r.end.y + 4.0), Color(1, 1, 1, 0.9), 2.0)
	draw_circle(Vector2(r.position.x + r.size.x * v, r.get_center().y), 5.0, Color(1, 1, 1, 0.95))


func _draw_title(sz: Vector2) -> void:
	var a := 1.0
	if title_t < 1.0:
		a = title_t
	elif title_t > 3.5:
		a = 4.5 - title_t
	a = clampf(a, 0.0, 1.0)
	var y := sz.y * 0.3
	Art.text(self, Vector2(0, y), title, 46, Color(0.95, 0.97, 1.0, a), HORIZONTAL_ALIGNMENT_CENTER, sz.x, 8)
	var lw := 220.0 * a
	draw_line(Vector2(sz.x / 2.0 - lw, y + 20), Vector2(sz.x / 2.0 + lw, y + 20), Color(0.8, 0.9, 1.0, a * 0.8), 1.5, true)
	draw_circle(Vector2(sz.x / 2.0, y + 20), 3.0, Color(0.8, 0.9, 1.0, a))
	Art.text(self, Vector2(0, y + 50), subtitle, 18, Color(0.75, 0.85, 0.95, a), HORIZONTAL_ALIGNMENT_CENTER, sz.x, 5)


func _draw_banner(sz: Vector2) -> void:
	var a := clampf(minf(banner_t - 1.2, 6.0 - banner_t), 0.0, 1.0)
	if a <= 0.0:
		return
	var y := sz.y * 0.48
	draw_rect(Rect2(0, y - 34, sz.x, 76), Color(0.02, 0.05, 0.04, 0.6 * a))
	Art.text(self, Vector2(0, y), banner_a, 26, Color(0.85, 1.0, 0.6, a), HORIZONTAL_ALIGNMENT_CENTER, sz.x, 5)
	Art.text(self, Vector2(0, y + 28), banner_b, 16, Color(0.85, 0.95, 0.9, a), HORIZONTAL_ALIGNMENT_CENTER, sz.x, 4)


func _draw_boss_bar(sz: Vector2, b) -> void:
	var w := 520.0
	var r := Rect2((sz.x - w) / 2.0, sz.y - 40.0, w, 10.0)
	draw_rect(r, Color(0.05, 0.03, 0.08, 0.85))
	draw_rect(Rect2(r.position, Vector2(w * clampf(float(b.hp) / b.max_hp, 0, 1), 10)), Color(0.7, 0.5, 1.0))
	draw_rect(r, Color(0.9, 0.85, 1.0, 0.6), false, 1.0)
	Art.text(self, Vector2(0, r.position.y - 8), String(b.get("boss_name")) if b.get("boss_name") != null else "RAINHA MICÉLIA", 15, Color(0.9, 0.85, 1.0), HORIZONTAL_ALIGNMENT_CENTER, sz.x, 4)


## Seletor de Dobra (Câmara Central): roda das cinco formas no canto de baixo à direita, com a tecla de cada uma.
## No Ato I do Eco, o ciclo de quem vence quem aparece em cima dela.
func _draw_seletor(sz: Vector2, p: Player) -> void:
	var c := Vector2(sz.x - 96.0, sz.y - 112.0)
	var travado: bool = main.level.camara != null and main.level.camara.seletor_travado
	draw_circle(c, 70.0, Color(0.02, 0.03, 0.06, 0.7))
	var cd: float = clampf(main.seletor_cd / main.SELETOR_CD, 0.0, 1.0)
	if cd > 0.0:
		draw_arc(c, 70.0, -PI / 2.0, -PI / 2.0 + TAU * (1.0 - cd), 40, Color(1, 1, 1, 0.5), 3.0, true)
	for i in main.FORMAS.size():
		var f: String = main.FORMAS[i]
		var a: float = -PI / 2.0 + TAU * i / 5.0
		var q := c + Vector2(cos(a), sin(a)) * 44.0
		var cor: Color = main.FORMA_COR[f]
		var atual := f == p.form
		draw_circle(q, 19.0 if atual else 15.0, Color(cor, 0.35 if atual else 0.12))
		if atual:
			draw_arc(q, 19.0, 0, TAU, 24, cor, 2.5, true)
		_icone_forma(q, f, Color(cor, 1.0 if atual else (0.35 if travado else 0.7)))
		Art.text(self, q + Vector2(-20, 24), str(i + 1), 12, Color(1, 1, 1, 0.55), HORIZONTAL_ALIGNMENT_CENTER, 40)
	var flash: float = clampf(1.0 - main.seletor_t / 0.35, 0.0, 1.0)
	if flash > 0.0:
		draw_circle(c, 70.0 + 20.0 * (1.0 - flash), Color(main.FORMA_COR[p.form], 0.25 * flash))
	Art.text(self, c + Vector2(-110, -86), main.FORMA_NOME[p.form], 14, main.FORMA_COR[p.form], HORIZONTAL_ALIGNMENT_CENTER, 220, 3)
	var eco = main.level.boss
	if eco is EcoFinal and eco.ato == 1 and main.level.boss_active:
		_draw_ciclo(Vector2(sz.x - 96.0, sz.y - 300.0), eco)


func _icone_forma(q: Vector2, f: String, cor: Color) -> void:
	match f:
		"human":
			draw_circle(q + Vector2(0, -6), 4.0, cor)
			draw_rect(Rect2(q + Vector2(-4, -1), Vector2(8, 11)), cor)
		"lince":
			draw_colored_polygon(PackedVector2Array([q + Vector2(-9, 6), q + Vector2(-7, -6), q + Vector2(-4, -1), q + Vector2(4, -1),
				q + Vector2(7, -6), q + Vector2(9, 6)]), cor)
		"automato":
			draw_rect(Rect2(q + Vector2(-8, -8), Vector2(16, 16)), cor)
			draw_rect(Rect2(q + Vector2(-4, -4), Vector2(8, 6)), Color(0, 0, 0, 0.5))
		"yeti":
			draw_circle(q + Vector2(0, 2), 9.0, cor)
			draw_circle(q + Vector2(0, -7), 5.0, cor)
		"espectro":
			draw_colored_polygon(PackedVector2Array([q + Vector2(0, -10), q + Vector2(7, -3), q + Vector2(8, 9), q + Vector2(2, 5),
				q + Vector2(-3, 9), q + Vector2(-8, 8), q + Vector2(-7, -3)]), cor)


## Ciclo do Ato I: Lince > Espectro > Autômato > Yeti > Lince. A forma atual do Eco fica marcada; a que vence ela, acesa.
func _draw_ciclo(c: Vector2, eco) -> void:
	var ordem := ["lince", "espectro", "automato", "yeti"]
	draw_circle(c, 62.0, Color(0.02, 0.03, 0.06, 0.6))
	Art.text(self, c + Vector2(-110, -74), "QUEM VENCE QUEM", 12, Color(0.8, 0.85, 0.95, 0.7), HORIZONTAL_ALIGNMENT_CENTER, 220)
	for i in 4:
		var a := -PI / 2.0 + TAU * i / 4.0
		var q := c + Vector2(cos(a), sin(a)) * 40.0
		var f: String = ordem[i]
		var b := -PI / 2.0 + TAU * (i + 0.5) / 4.0
		var m := c + Vector2(cos(b), sin(b)) * 40.0
		draw_line(q.lerp(m, 0.45), m, Color(1, 1, 1, 0.35), 1.5)
		var seta := (c + Vector2(cos(-PI / 2.0 + TAU * (i + 1) / 4.0), sin(-PI / 2.0 + TAU * (i + 1) / 4.0)) * 40.0 - q).normalized()
		draw_colored_polygon(PackedVector2Array([m + seta * 6.0, m + seta.orthogonal() * 4.0, m - seta.orthogonal() * 4.0]), Color(1, 1, 1, 0.5))
		var cor: Color = main.FORMA_COR[f]
		var vence: bool = EcoFinal.VENCE.get(f, "") == eco.forma
		if f == eco.forma:
			draw_arc(q, 16.0, 0, TAU, 20, Color(1.0, 0.25, 0.7), 2.5, true)
		_icone_forma(q, f, Color(cor, 1.0 if vence else 0.45))
		if vence:
			draw_circle(q, 16.0, Color(cor, 0.2 + 0.15 * sin(t * 6.0)))
	if eco.forma == "eco":
		Art.text(self, c + Vector2(-110, 80), "forma humana: só o tiro carregado", 11, Color(1, 1, 1, 0.6), HORIZONTAL_ALIGNMENT_CENTER, 220)


func open_pause() -> void:
	paused_shown = true
	pause_screen = "main"
	pause_list.set_items([
		{"id": "resume", "label": "Continuar"},
		{"id": "map", "label": "Mapa"},
		{"id": "logs", "label": "Registros do Projeto (%d/%d)" % [Logs.read_count(main), Logs.ORDER.size()]},
		{"id": "options", "label": "Opções"},
		{"id": "menu", "label": "Salvar e sair para o menu"},
	])
	pause_list.sel = 0
	pause_list.font_size = 24
	pause_list.spacing = 44.0


## Trata a entrada da pausa. Devolve "resume", "menu" ou "map" quando o jogo precisa agir.
func pause_input(event: InputEvent) -> String:
	var id := pause_list.handle(event)
	if pause_screen == "options":
		if id == "back" or event.is_action_pressed("pause"):
			Settings.save_cfg()
			open_pause()
			pause_list.sel = 3
		return ""
	if event.is_action_pressed("pause"):
		return "resume"
	match id:
		"resume":
			return "resume"
		"map":
			return "map"
		"logs":
			return "logs"
		"menu":
			return "menu"
		"options":
			pause_screen = "options"
			pause_list.set_items(MenuList.options_items())
			pause_list.sel = 0
	return ""


func _draw_pause(sz: Vector2) -> void:
	draw_rect(Rect2(Vector2.ZERO, sz), Color(0.0, 0.01, 0.03, 0.78))
	Art.text(self, Vector2(0, sz.y * 0.2), "PAUSADO" if pause_screen == "main" else "OPÇÕES", 44, Color(0.95, 0.97, 1.0), HORIZONTAL_ALIGNMENT_CENTER, sz.x)
	pause_list.draw(self, sz.x / 2.0, sz.y * 0.34, 520.0 if pause_screen == "options" else 420.0, t)
	if pause_screen == "main":
		var lines := [
			"A/D mover · ESPAÇO pular · S+ESPAÇO descer · SHIFT esquiva · E interagir · TAB mapa",
			"Clique esquerdo/J atirar (W/S mudam a direção) · Clique direito/K especial (1/3 da energia)",
			"Controle: A pula · X ataca · Y especial · B esquiva · LB interage · Select mapa",
		]
		for i in lines.size():
			Art.text(self, Vector2(0, sz.y * 0.80 + i * 24), lines[i], 15, Color(0.65, 0.73, 0.83), HORIZONTAL_ALIGNMENT_CENTER, sz.x)


func _draw_map(sz: Vector2) -> void:
	draw_rect(Rect2(Vector2.ZERO, sz), Color(0.01, 0.02, 0.04, 0.92))
	var lv = main.level
	if lv == null:
		return
	var d: Dictionary = lv.data
	var rooms: Array = d.get("rooms", [])
	Art.text(self, Vector2(0, 58), String(d["name"]), 30, Color(0.9, 0.95, 1.0), HORIZONTAL_ALIGNMENT_CENTER, sz.x, 5)
	if rooms.is_empty():
		return
	var bb: Rect2 = rooms[0][1]
	for r in rooms:
		bb = bb.merge(r[1])
	var area := Rect2(70, 100, sz.x - 140, sz.y - 200)
	var sc := minf(area.size.x / bb.size.x, area.size.y / bb.size.y)
	var off := area.position + (area.size - bb.size * sc) / 2.0 - bb.position * sc
	var to_map := func(p: Vector2) -> Vector2: return off + p * sc
	var visited_rooms: Array = []
	for r in rooms:
		if main.visited.has(lv.id + ":" + String(r[0])):
			visited_rooms.append(r)
	# salas visitadas: fundo + terreno simplificado
	for r in visited_rooms:
		var rr: Rect2 = r[1]
		draw_rect(Rect2(to_map.call(rr.position), rr.size * sc), Color(0.08, 0.14, 0.2, 0.95))
	for sol in d["solids"]:
		var sr: Rect2 = sol
		for r in visited_rooms:
			# a sala é estendida um pouco para baixo para incluir a superfície do chão
			var inter: Rect2 = sr.intersection((r[1] as Rect2).grow_side(SIDE_BOTTOM, 26.0))
			if inter.has_area():
				draw_rect(Rect2(to_map.call(inter.position), inter.size * sc), Color(0.28, 0.38, 0.5, 0.95))
	for pl in d.get("platforms", []):
		var prr: Rect2 = pl[1]
		for r in visited_rooms:
			if (r[1] as Rect2).intersects(prr):
				draw_rect(Rect2(to_map.call(prr.position), Vector2(prr.size.x * sc, maxf(2.0, prr.size.y * sc))), Color(0.35, 0.8, 0.95, 0.8))
	for r in visited_rooms:
		var rr: Rect2 = r[1]
		draw_rect(Rect2(to_map.call(rr.position), rr.size * sc), Color(0.35, 0.8, 0.95, 0.6), false, 1.5)
		Art.text(self, to_map.call(rr.position) + Vector2(4, 14), String(r[1 + 1]) if r.size() > 2 else "", 11, Color(0.7, 0.85, 0.95, 0.85))
	# ícones (só em salas visitadas)
	var in_visited := func(p: Vector2) -> bool:
		for r in visited_rooms:
			if (r[1] as Rect2).grow(2.0).has_point(p + Vector2(0, -6)):
				return true
		return false
	for c in d.get("checkpoints", []):
		if in_visited.call(c):
			var q: Vector2 = to_map.call(c + Vector2(0, -20))
			draw_circle(q, 6.0, Color(0.35, 0.95, 1.0))
			draw_arc(q, 9.0, 0, TAU, 20, Color(0.35, 0.95, 1.0, 0.6), 1.5, true)
	for tm in d.get("terminals", []):
		if in_visited.call(tm[1]):
			var q2: Vector2 = to_map.call(tm[1] + Vector2(0, -20))
			var on: bool = main.terminals.has(tm[0])
			draw_rect(Rect2(q2 - Vector2(7, 7), Vector2(14, 14)), Color(0.4, 1.0, 0.6) if on else Color(1.0, 0.4, 0.3))
			Art.text(self, q2 + Vector2(-4, -10), String(tm[0]), 12, Color(1, 1, 1))
	if d.has("door") and in_visited.call((d["door"]["rect"] as Rect2).get_center()):
		var dr: Rect2 = d["door"]["rect"]
		draw_rect(Rect2(to_map.call(dr.position), dr.size * sc), Color(1.0, 0.75, 0.2) if lv.door == null or not lv.door.opened else Color(0.4, 1.0, 0.6))
	if d.has("portal") and in_visited.call(d["portal"]["pos"]):
		var pq: Vector2 = to_map.call(d["portal"]["pos"] + Vector2(0, -60))
		draw_arc(pq, 9.0, 0, TAU, 24, Color(0.65, 0.45, 1.0), 3.0, true)
	if d.has("boss") and in_visited.call(d["boss"]["pos"] + Vector2(0, -20)):
		var bq: Vector2 = to_map.call(d["boss"]["pos"] + Vector2(0, -60))
		draw_circle(bq, 8.0, Color(0.75, 0.5, 1.0) if not main.boss_done.has(lv.id) else Color(0.4, 0.5, 0.6))
	# jogador
	if is_instance_valid(main.player):
		var pp: Vector2 = to_map.call(main.player.global_position + Vector2(0, -30))
		var a := 0.55 + 0.45 * sin(t * 6.0)
		draw_circle(pp, 7.0, Color(1, 1, 1, a))
		draw_circle(pp, 3.5, Color(0.35, 0.92, 1.0))
	# legenda
	var ly := sz.y - 70.0
	var items := [[Color(0.35, 0.95, 1.0), "Estação de Recarga"], [Color(1.0, 0.4, 0.3), "Terminal pendente"], [Color(0.4, 1.0, 0.6), "Terminal ativo"], [Color(1.0, 0.75, 0.2), "Porta travada"], [Color(0.65, 0.45, 1.0), "Portal"], [Color(1, 1, 1), "Você"]]
	var total := 0.0
	for it in items:
		total += Art.font().get_string_size(it[1], HORIZONTAL_ALIGNMENT_LEFT, -1, 14).x + 46.0
	var x := (sz.x - total) / 2.0
	for it in items:
		draw_circle(Vector2(x, ly - 5), 5.0, it[0])
		Art.text(self, Vector2(x + 10, ly), it[1], 14, Color(0.75, 0.82, 0.9))
		x += Art.font().get_string_size(it[1], HORIZONTAL_ALIGNMENT_LEFT, -1, 14).x + 46.0
	Art.text(self, Vector2(0, sz.y - 30), "TAB ou ESC para fechar · salas aparecem conforme você explora", 14, Color(0.55, 0.62, 0.72), HORIZONTAL_ALIGNMENT_CENTER, sz.x)


func _draw_victory(sz: Vector2) -> void:
	var a := clampf(victory_t / 1.2, 0.0, 1.0)
	draw_rect(Rect2(Vector2.ZERO, sz), Color(0.0, 0.02, 0.04, 0.82 * a))
	var y := sz.y * 0.26
	Art.text(self, Vector2(0, y), "FRAGMENTO RECUPERADO", 46, Color(0.75, 0.92, 1.0, a), HORIZONTAL_ALIGNMENT_CENTER, sz.x, 8)
	Art.text(self, Vector2(0, y + 48), "%d / 4" % main.fragments, 28, Color(0.95, 0.97, 1.0, a), HORIZONTAL_ALIGNMENT_CENTER, sz.x)
	var secs := int(main.play_time)
	@warning_ignore("integer_division")
	var stats := "Tempo  %02d:%02d     ·     Células de Fase  %d     ·     Quedas  %d" % [secs / 60, secs % 60, main.cells, main.deaths]
	Art.text(self, Vector2(0, y + 110), stats, 19, Color(0.8, 0.88, 0.95, a), HORIZONTAL_ALIGNMENT_CENTER, sz.x)
	var fim := "Fim da versão atual do protótipo."
	if main.fragments >= 4:
		fim = "Os quatro fragmentos. Fim da versão atual: a luta final na Câmara Central chega na próxima."
	Art.text(self, Vector2(0, y + 170), fim, 17, Color(0.7, 0.78, 0.86, a), HORIZONTAL_ALIGNMENT_CENTER, sz.x)
	if victory_t > 1.5:
		Art.text(self, Vector2(0, y + 240), "ENTER — continuar explorando     ESC — menu", 20, Color(1, 1, 1, 0.6 + 0.4 * sin(t * 3.0)), HORIZONTAL_ALIGNMENT_CENTER, sz.x)
