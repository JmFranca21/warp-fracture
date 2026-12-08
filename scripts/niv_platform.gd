@tool
class_name NivPlatform
extends AnimatableBody2D
## Plataformas atravessáveis de Nivária (one-way), com arte provisória desenhada por código (paleta GL00):
##  "gelo"     – placa de gelo suspensa; o brilho roxo embaixo é a fratura que a mantém no ar (lore da proposta)
##  "movel"    – placa de gelo que vai e volta
##  "elevador" – bloco de gelo preso em correntes: espera o Yeti subir, leva até o outro lado e vem buscá-lo se ele
##               estiver na outra ponta (as correntes ficam no Nivaria)
##  "quebradica" – placa de gelo que racha quando o Yeti pisa, cai e volta depois de alguns segundos
##  "lago"     – gelo fino do lago da caverna: aguenta andar e pular, mas parte com uma queda alta; congela de novo
##               quando o Yeti sai de baixo
## Gelo, móvel e quebradiça usam a arte de assets/nivaria/props (tools/import_nivaria_props.py).
## A posição do nó é o meio da borda de cima (onde Daymon pisa), no ponto de partida.

@export_enum("gelo", "movel", "elevador", "quebradica", "lago") var kind := "gelo":
	set(v):
		kind = v
		_refresh()
@export var largura := 130.0:
	set(v):
		largura = v
		_refresh()
@export var altura := 20.0:
	set(v):
		altura = v
		_refresh()
## Arte das placas de gelo e móveis (GL23): automática pela largura, ou escolhida.
##  pequena – lasca de gelo · cristal – cristal roxo · larga – placa larga · pilar – coluna de cristal até o chão
@export_enum("auto", "pequena", "cristal", "larga", "pilar") var arte := "auto":
	set(v):
		arte = v
		_refresh()
## Quanto a plataforma anda a partir da posição inicial (só "movel" e "elevador"); vai e volta.
@export var travel := Vector2.ZERO:
	set(v):
		travel = v
		_refresh()
## Segundos de uma ida e volta completa.
@export var period := 4.0

var rect := Rect2()
var start := Vector2.ZERO
var t := 0.0
var icicles: Array = []

const ELEVADOR := preload("res://assets/nivaria/props/elevador.png")
const TEX_GELO := "res://assets/nivaria/gl/plat_gelo.png"     # GL6_plataforma_gelo
## GL23: arquivo e onde fica a neve que se pisa (fração da altura, de tools/import_gl_nivaria.py lote3)
const CRISTAL_ARTE := {"pequena": ["plat_pequena", 0.037], "cristal": ["plat_cristal", 0.04],
	"larga": ["plat_larga", 0.031], "pilar": ["plat_pilar", 0.012]}
const TEX_QUEBRA := "res://assets/nivaria/props/plat_quebra.png"
const QUEBRA_FRAME := Vector2(813, 199)
const ESPESSURA := 1.35        # a arte é fina demais na proporção original
const RACHA := 0.5             # segundos rachando antes de cair
const QUEDA := 720.0           # velocidade de queda que parte o gelo do lago (um pulo comum chega a 590)
const VOLTA := 2.6             # segundos sumida antes de voltar

var level                      # Level (o Nivaria preenche)
var tex: Texture2D
var cs: CollisionShape2D
var glow: Sprite2D
var state := 0                 # quebradiça: 0 inteira · 1 rachando · 2 caindo · 3 sumida · 4 voltando
var st := 0.0
var alvo := 0.0                # elevador: 0 em cima, 1 embaixo
var curso := 0.0               # elevador: quanto já andou (0 a 1)
var livre := true              # elevador: o Yeti já desceu depois da última viagem
var fall_v := 0.0              # lago: velocidade do Yeti no último quadro no ar


func _ready() -> void:
	_refresh()
	if Engine.is_editor_hint():
		set_notify_transform(true)
		return
	collision_layer = 256   # camada das plataformas atravessáveis
	collision_mask = 0
	z_index = -1 if kind == "elevador" else 1      # o elevador encaixa atrás da rocha e da neve
	start = position
	# como no SpritePlatform: sync_to_physics ANTES da posição, senão a plataforma vai para (0,0)
	sync_to_physics = kind == "movel" or kind == "elevador"
	position = start
	cs = CollisionShape2D.new()
	var r := RectangleShape2D.new()
	r.size = rect.size
	cs.shape = r
	cs.position = Vector2(0, rect.size.y / 2.0)
	if kind == "lago":
		collision_layer = 1
	else:
		cs.one_way_collision = true
		cs.one_way_collision_margin = 8.0
	add_child(cs)
	if kind != "elevador" and kind != "lago":
		glow = Art.glow(Color(0.7, 0.42, 0.92, 0.28), rect.size.x * 0.55)
		glow.position = Vector2(0, rect.size.y + 26)
		add_child(glow)


func _notification(what: int) -> void:
	if what == NOTIFICATION_TRANSFORM_CHANGED and Engine.is_editor_hint():
		_refresh()


func _refresh() -> void:
	rect = Rect2(position - Vector2(largura / 2.0, 0), Vector2(largura, altura))
	icicles.clear()
	var rng := RandomNumberGenerator.new()
	rng.seed = int(rect.position.x * 7 + rect.position.y)
	var x := -largura / 2.0 + rng.randf_range(10, 20)
	while x < largura / 2.0 - 10:
		icicles.append(Vector3(x, rng.randf_range(8, 14), rng.randf_range(14, 32)))
		x += rng.randf_range(18, 34)
	queue_redraw()


func _physics_process(dt: float) -> void:
	if Engine.is_editor_hint():
		return
	if kind == "quebradica":
		_crumble(dt)
		return
	if kind == "lago":
		_lake(dt)
		return
	if kind == "gelo":
		return
	if kind == "elevador":
		_lift(dt)
		return
	t += dt
	position = start + travel * (0.5 - 0.5 * cos(t / period * TAU))


func _draw() -> void:
	if Engine.is_editor_hint() and travel != Vector2.ZERO:
		# no editor: até onde a plataforma vai
		draw_dashed_line(Vector2.ZERO, travel, Color(1, 1, 1, 0.5), 2.0, 10.0)
		draw_rect(Rect2(travel - Vector2(largura / 2.0, 0), Vector2(largura, altura)), Color(1, 1, 1, 0.5), false, 2.0)
	var w := largura
	var h := altura
	if kind == "elevador":
		# a arte tem os postes nas pontas; o gelo onde o Yeti pisa fica na linha 124 da folha
		var e := (w + 34.0) / ELEVADOR.get_width()
		draw_texture_rect(ELEVADOR, Rect2(Vector2(-(w + 34.0) / 2.0, -124.0 * e), ELEVADOR.get_size() * e), false)
		return
	if kind == "lago":
		_draw_lake(w, h)
		return
	if _draw_sprite(w):
		return
	var body := PackedVector2Array([Vector2(-w / 2, 0), Vector2(w / 2, 0), Vector2(w / 2 - 6, h), Vector2(-w / 2 + 6, h)])
	draw_colored_polygon(body, Nivaria.C_GELO[1])
	draw_rect(Rect2(-w / 2 + 4, 6, w - 8, 4), Color(Nivaria.C_GELO[2], 0.55))
	for ic: Vector3 in icicles:
		draw_colored_polygon(PackedVector2Array([Vector2(ic.x - ic.y / 2, h - 1), Vector2(ic.x + ic.y / 2, h - 1), Vector2(ic.x, h + ic.z)]), Nivaria.C_GELO[0])
		draw_line(Vector2(ic.x - ic.y / 5, h), Vector2(ic.x, h + ic.z * 0.7), Color(Nivaria.C_GELO[2], 0.6), 1.5)
	# camada fina de neve no topo
	draw_rect(Rect2(-w / 2 + 2, -4, w - 4, 6), Nivaria.C_NEVE[2])
	draw_line(Vector2(-w / 2 + 2, 2), Vector2(w / 2 - 2, 2), Nivaria.C_NEVE[1], 2.0)
	draw_circle(Vector2(-w / 2 + 4, -1), 4.0, Nivaria.C_NEVE[2])
	draw_circle(Vector2(w / 2 - 4, -1), 4.0, Nivaria.C_NEVE[2])


## Arte das placas de gelo (inteira ou quadro da quebradiça). Devolve false se a imagem ainda não existe.
func _draw_sprite(w: float) -> bool:
	var qual := _arte_cristal(w)
	var path := TEX_QUEBRA if kind == "quebradica" else ("res://assets/nivaria/gl/%s.png" % CRISTAL_ARTE[qual][0] if qual != "" else TEX_GELO)
	if tex == null or tex.resource_path != path:
		tex = load(path) if ResourceLoader.exists(path) else null
	if tex == null:
		return false
	if qual != "":
		# a neve de cima fica na altura da colisão; a lasca de baixo pendura (o pilar desce até o chão)
		var ww := w * (1.12 if qual == "pilar" else 1.08)
		var th2 := ww * tex.get_height() / tex.get_width()
		draw_texture_rect(tex, Rect2(-ww / 2.0, -4.0 - th2 * float(CRISTAL_ARTE[qual][1]), ww, th2), false)
		return true
	if kind != "quebradica":
		var th := w * tex.get_height() / tex.get_width() * ESPESSURA
		draw_texture_rect(tex, Rect2(-w * 0.51, -4, w * 1.02, th), false)
		return true
	var frame := 0
	var drop := 0.0
	var a := 1.0
	var shake := 0.0
	match state:
		1:
			frame = mini(3, int(st / RACHA * 4.0))
			shake = sin(st * 70.0) * 1.5
		2:
			frame = 4 if st < 0.16 else 5
			drop = st * st * 700.0
			a = clampf(1.0 - st / 0.45, 0.0, 1.0)
		3:
			return true
		4:
			a = clampf(st / 0.3, 0.0, 1.0)
	var fh := w * QUEBRA_FRAME.y / QUEBRA_FRAME.x * ESPESSURA
	draw_texture_rect_region(tex, Rect2(-w * 0.51 + shake, -4 + drop, w * 1.02, fh),
		Rect2(frame * QUEBRA_FRAME.x, 0, QUEBRA_FRAME.x, QUEBRA_FRAME.y), Color(1, 1, 1, a))
	return true


## Qual arte do GL23 usar ("" = a placa antiga do GL6).
func _arte_cristal(w: float) -> String:
	if kind != "gelo" and kind != "movel":
		return ""
	if arte != "auto":
		return arte
	if w < 110.0:
		return "pequena"
	return "cristal" if w < 230.0 else "larga"


## Quebradiça: racha quando o jogador para em cima, cai, some e volta (se não houver ninguém no lugar).
func _crumble(dt: float) -> void:
	st += dt
	match state:
		0:
			if _player_on():
				state = 1
				st = 0.0
				AudioMgr.sfx("caixa_quebra", global_position, -10.0, 0.2)
		1:
			if st >= RACHA:
				state = 2
				st = 0.0
				cs.set_deferred("disabled", true)
				AudioMgr.sfx("caixa_quebra", global_position, -2.0, 0.1)
				if level != null:
					Fx.burst(level.fx, global_position + Vector2(0, 8), Color(0.65, 0.88, 1.0, 0.9), 14, 200, 0.5, 0.06, 420)
		2:
			if st >= 0.45:
				state = 3
				st = 0.0
		3:
			if st >= VOLTA and not _player_near():
				state = 4
				st = 0.0
				cs.set_deferred("disabled", false)
		4:
			if st >= 0.3:
				state = 0
				st = 0.0
	if glow != null:
		glow.visible = state < 2 or state == 4
	queue_redraw()


func _player_on() -> bool:
	var p = level.player if level != null else null
	if p == null or not is_instance_valid(p) or p.dead or not p.is_on_floor():
		return false
	var d: Vector2 = p.global_position - global_position
	return absf(d.y) < 6.0 and absf(d.x) < largura / 2.0 + 14.0


func _player_near() -> bool:
	var p = level.player if level != null else null
	if p == null or not is_instance_valid(p):
		return false
	var d: Vector2 = p.global_position - global_position
	return absf(d.x) < largura / 2.0 + 30.0 and d.y > -10.0 and d.y < 90.0


## Gelo do lago: 0 inteiro · 3 partido · 4 congelando de novo.
func _lake(dt: float) -> void:
	st += dt
	var p = level.player if level != null else null
	var ok: bool = p != null and is_instance_valid(p)
	match state:
		0:
			if ok:
				if not p.is_on_floor():
					fall_v = p.velocity.y
				else:
					if fall_v > QUEDA and _player_on():
						_break_lake()
					fall_v = 0.0
		3:
			if st >= VOLTA and ok:
				var d: Vector2 = p.global_position - global_position
				# nunca fecha com o Yeti embaixo nem em cima do buraco
				if d.y < 6.0 and absf(d.x) > largura / 2.0 + 24.0:
					state = 4
					st = 0.0
					cs.set_deferred("disabled", false)
			queue_redraw()
		4:
			if st >= 0.5:
				state = 0
				fall_v = 0.0
			queue_redraw()


func _break_lake() -> void:
	state = 3
	st = 0.0
	cs.set_deferred("disabled", true)
	AudioMgr.sfx("caixa_quebra", global_position, 2.0, 0.05)
	level.main.add_shake(9.0)
	for i in 5:
		Fx.burst(level.fx, global_position + Vector2((i - 2) * largura / 5.0, 8), Color(0.7, 0.92, 1.0, 0.95), 12, 300, 0.7, 0.08, 520)
	queue_redraw()


func _draw_lake(w: float, h: float) -> void:
	var rng := RandomNumberGenerator.new()
	rng.seed = 77
	if state == 3:
		# lascas que sobram presas às bordas e pedaços caindo
		for s: float in [-1.0, 1.0]:
			draw_colored_polygon(PackedVector2Array([Vector2(s * w / 2, 0), Vector2(s * (w / 2 - 16), 3), Vector2(s * w / 2, h + 6)]), Color("8FD8FF"))
		if st < 0.8:
			for i in 9:
				var c := Vector2((i - 4) * w / 9.0, st * st * 900.0 + rng.randf_range(0, 30))
				var r := rng.randf_range(12, 26)
				draw_set_transform(c, st * rng.randf_range(-5, 5))
				draw_colored_polygon(PackedVector2Array([Vector2(-r, -5), Vector2(r * 0.6, -8), Vector2(r, 4), Vector2(-r * 0.4, 9)]), Color("A9E2FF", 1.0 - st / 0.8))
			draw_set_transform(Vector2.ZERO)
		return
	var a := clampf(st / 0.5, 0.0, 1.0) if state == 4 else 1.0
	draw_rect(Rect2(-w / 2, 0, w, h), Color(0.62, 0.88, 1.0, 0.5 * a))
	draw_rect(Rect2(-w / 2, h - 4, w, 4), Color(0.8, 0.95, 1.0, 0.35 * a))
	draw_line(Vector2(-w / 2, 0), Vector2(w / 2, 0), Color(0.95, 1.0, 1.0, a), 3.0)
	# rachaduras: é aqui que o gelo é fino
	for i in 5:
		var p := Vector2((i - 2) * w / 5.5 + rng.randf_range(-12, 12), 2)
		for k in 3:
			var q := Vector2(p.x + rng.randf_range(-22, 22), minf(p.y + rng.randf_range(4, 9), h))
			draw_line(p, q, Color(1, 1, 1, 0.85 * a), 1.5, true)
			p = q


## Elevador: meia volta de "period" por viagem.
func _lift(dt: float) -> void:
	var p = level.player if level != null else null
	if p == null or not is_instance_valid(p):
		return
	if curso == alvo:
		if _player_on():
			t += dt
			if livre and t > 0.4:
				alvo = 1.0 - alvo
				livre = false
				AudioMgr.sfx("caixa_quebra", global_position, -10.0, 0.2)
		else:
			t = 0.0
			livre = true
			# o Yeti está na outra ponta: vai buscá-lo
			var outra := (start + travel * (1.0 - alvo)).y
			var perto := absf(p.global_position.x - position.x) < 900.0
			if perto and absf(p.global_position.y - outra) + 200.0 < absf(p.global_position.y - position.y):
				alvo = 1.0 - alvo
	else:
		curso = move_toward(curso, alvo, dt / (period / 2.0))
		position = start + travel * smoothstep(0.0, 1.0, curso)
