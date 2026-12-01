class_name EcoFinal
extends Enemy
## O Eco, chefe final (roteiro 7.4). A cópia do espelho neural de Daymon, com a rachadura magenta (D13).
## Três atos, cada um com a própria barra e o próprio ponto de retorno; quem manda nos atos é a Camara.
##   Ato I · Espelho: fica na posição espelhada do jogador (em relação ao centro da arena) e repete tudo com 0,8 s
##     de atraso, inclusive a forma. Só a forma que vence a dele causa dano (Lince > Espectro > Autômato > Yeti >
##     Lince); a forma humana ele não copia, e só o tiro carregado o fere. Reflexo (os tiros voltam espelhados) e,
##     a cada 10 s, o Abraço (aviso de 0,4 s; a esquiva e o Atravessar passam).
##   Ato II · Quatro Mundos: assume a forma nativa da dobra e usa o golpe-assinatura do chefe daquele mundo; depois
##     do golpe, o núcleo fica exposto 2,5 s. A forma que encaixa na dobra tira o dobro e tem um jeito próprio de abrir
##     a guarda (Lince no poleiro, ímã na placa, chute na bola de neve, Eclipse na sombra).
##   Ato III · Colapso: no topo do Poço joga destroços; caído sobre a máquina, só os tiros carregados o ferem.
## Desenho provisório por código até as folhas EC100–EC107.

const VENCE := {"lince": "espectro", "espectro": "automato", "automato": "yeti", "yeti": "lince"}
const ENCAIXE := {"verdamia": "lince", "deserto": "automato", "nivaria": "yeti", "umbra": "espectro"}
const ATRASO := 0.8
const HP_ATO := {1: 10, 2: 24, 3: 6}
const NOMES := {1: "O ECO  ·  ATO I: ESPELHO", 2: "O ECO  ·  ATO II: QUATRO MUNDOS", 3: "O ECO  ·  ATO III: COLAPSO"}
const MAGENTA := Color("c04bff")            # rachadura do Eco na luta final (D13; hex da UM00)
const CORPO := Color("2e1f4a")              # roxo-grafite da ficha A0 (#1E1430, #2E1F4A, #4A3270)
const CORPO2 := Color("4a3270")
const RECORTE := Color("715c92")             # recorte frio da UM03: sem ele o Eco some no fundo escuro
const EXPOSTO_T := 2.5
const POLEIROS := [Vector2(1830, -560), Vector2(3290, -560)]

var camara
var main
var ato := 0
var boss_name := "O ECO"
var forma := "eco"
var forma_ant := "eco"
var dobra_k := 1.0          # animação da troca de forma (0 → 1)
var estado := "espera"
var est_t := 0.0
var hist: Array = []        # [tempo, posição, forma] do jogador (Ato I)
var abraco_t := 10.0
var vel := Vector2.ZERO
var exposto := 0.0
var placa := true
var visivel := 1.0
var imune_t := 0.0
var poleiro := 0
var mundo := ""             # dobra em que o ciclo atual começou (Ato II)
var bola: CcBola = null
var alvo := Vector2.ZERO
var golpes := 0
var face := -1
var halo: Sprite2D


func _ready() -> void:
	hp = 1
	max_hp = 1
	heavy = true
	drops = 0
	main_color = MAGENTA
	collision_layer = 0
	collision_mask = 0
	setup_hurt(Vector2(54, 92), Vector2(0, -46))
	z_index = 4
	halo = Art.glow(Color(MAGENTA, 0.22), 110)
	halo.position = Vector2(0, -46)
	halo.z_index = -1
	add_child(halo)


func center() -> Vector2:
	return global_position + Vector2(0, -46)


## Começa um ato (a Camara chama). A barra recomeça cheia.
func comecar_ato(n: int) -> void:
	ato = n
	max_hp = HP_ATO[n]
	hp = max_hp
	boss_name = NOMES[n]
	exposto = 0.0
	placa = true
	visivel = 1.0
	hist.clear()
	abraco_t = 10.0
	dead = false
	match n:
		1:
			estado = "espelho"
		2:
			estado = "ciclo"
			est_t = 1.2
		3:
			estado = "topo"
			est_t = 2.0
			_virar("eco")


func _virar(f: String) -> void:
	if f == forma:
		return
	forma_ant = forma
	forma = f
	dobra_k = 0.0
	placa = true
	AudioMgr.sfx("eco_dobra", global_position, -8.0, 0.1)


func _p() -> Player:
	var p: Player = main.player if main != null else null
	if p == null or not is_instance_valid(p) or p.dead:
		return null
	return p


func _pc(p: Player) -> Vector2:
	return p.spec.center() if p.spec != null else p.global_position + Vector2(0, -30)


# ------------------------------------------------------------------ ciclo
func _physics_process(dt: float) -> void:
	t += dt
	flash = maxf(0.0, flash - dt)
	imune_t = maxf(0.0, imune_t - dt)
	dobra_k = minf(1.0, dobra_k + dt * 2.5)
	exposto = maxf(0.0, exposto - dt)
	stun = 1.0          # contato não machuca, só os golpes (o Abraço e o bote liberam o contato)
	match ato:
		1:
			_ato1(dt)
		2:
			_ato2(dt)
		3:
			_ato3(dt)
	queue_redraw()


func _ato1(dt: float) -> void:
	var p := _p()
	if p == null:
		return
	hist.append([camara.t, p.global_position, p.form])
	while hist.size() > 2 and hist[1][0] <= camara.t - ATRASO:
		hist.pop_front()
	var h: Array = hist[0]
	var hp_pos: Vector2 = h[1]
	var esp := Vector2(2.0 * Camara.CX - hp_pos.x, hp_pos.y)
	if h[2] != "human" and estado in ["espelho", "volta"]:
		_virar(h[2])          # a forma humana ele não copia (nunca teve corpo)
	face = -1 if esp.x > Camara.CX else 1
	match estado:
		"espelho":
			global_position = global_position.lerp(esp, 1.0 - exp(-dt * 12.0))
			abraco_t -= dt
			if abraco_t <= 0.0:
				estado = "abraco_aviso"
				est_t = 0.4
				AudioMgr.sfx("eco_agarra", global_position, -2.0, 0.0)
		"abraco_aviso":
			est_t -= dt
			if est_t <= 0.0:
				estado = "abraco"
				est_t = 0.5
				vel = (_pc(p) - center()).normalized() * 1150.0
		"abraco":
			stun = 0.0
			global_position += vel * dt
			est_t -= dt
			if est_t <= 0.0:
				estado = "volta"
				est_t = 0.7
				abraco_t = 10.0
		"volta":
			global_position = global_position.lerp(esp, 1.0 - exp(-dt * 5.0))
			est_t -= dt
			if est_t <= 0.0:
				estado = "espelho"
		"grito":
			est_t -= dt
			if est_t <= 0.0:
				estado = "fim"
				camara.fim_ato(1)
	if estado in ["espelho", "volta", "abraco_aviso"]:
		_reflexo(p)


## Reflexo: cada projétil do jogador sai também do Eco, espelhado.
func _reflexo(_p0: Player) -> void:
	for b in level.fx.get_children():
		if b is Bullet and not b.has_meta("eco_visto") and b.get("player") == main.player:
			b.set_meta("eco_visto", true)
			var eb := EnemyBullet.new()
			var d: Vector2 = b.dir
			eb.vel = Vector2(-d.x, d.y) * minf(float(b.speed), 900.0) * 0.8
			eb.color = MAGENTA
			eb.radius = 9.0 if b.big else 6.0
			eb.life = 1.8
			eb.position = center() + Vector2(-d.x, d.y) * 30.0
			level.add_fx(eb)


# ------------------------------------------------------------------ Ato II
func _ato2(dt: float) -> void:
	var p := _p()
	if p == null:
		return
	if estado == "grito":
		est_t -= dt
		if est_t <= 0.0:
			estado = "fim"
			camara.fim_ato(2)
		return
	var u: String = camara.dobra_em(global_position.x)
	match estado:
		"ciclo":
			# entre dois golpes: flutua no centro, esperando a dobra assentar
			global_position = global_position.lerp(Vector2(Camara.CX, -380.0), 1.0 - exp(-dt * 3.0))
			visivel = move_toward(visivel, 1.0, dt * 3.0)
			est_t -= dt
			if est_t <= 0.0 and u != "":
				_inicia(u, p)
		"exposto":
			visivel = 1.0
			est_t -= dt
			if est_t <= 0.0:
				estado = "ciclo"
				est_t = 0.5
		_:
			match mundo:
				"verdamia":
					_lince(dt, p)
				"deserto":
					_automato(dt, p)
				"nivaria":
					_yeti(dt, p)
				"umbra":
					_espectro(dt, p)


func _inicia(u: String, p: Player) -> void:
	mundo = u
	_virar(ENCAIXE[u])
	golpes = 0
	match u:
		"verdamia":
			poleiro = 0 if p.global_position.x > Camara.CX else 1
			estado = "ao_poleiro"
		"deserto":
			estado = "martelos"
			est_t = 0.6
			alvo = Vector2(Camara.ARENA.position.x + 140.0, 0.0)
		"nivaria":
			estado = "bola"
			est_t = 0.8
			alvo = Vector2(Camara.ARENA.position.x + 120.0 if p.global_position.x > Camara.CX else Camara.ARENA.end.x - 120.0, 0.0)
		"umbra":
			estado = "sumir"
			est_t = 0.5


func _expor(d := EXPOSTO_T) -> void:
	estado = "exposto"
	est_t = d
	exposto = d
	placa = false
	AudioMgr.sfx("rachadura", global_position, -2.0, 0.05)
	Fx.ring(level.fx, center(), MAGENTA, 70, 0.35, 4)


## Eco-Lince: vai ao poleiro, chama as raízes da Rainha Micélia e mergulha com o quique.
func _lince(dt: float, p: Player) -> void:
	match estado:
		"ao_poleiro":
			var pp: Vector2 = POLEIROS[poleiro]
			global_position = global_position.lerp(pp, 1.0 - exp(-dt * 6.0))
			if global_position.distance_to(pp) < 8.0:
				global_position = pp
				estado = "poleiro"
				est_t = 1.6
		"poleiro":
			est_t -= dt
			face = 1 if poleiro == 0 else -1
			if est_t <= 0.0:
				camara.raizes(poleiro == 0)
				estado = "mergulho_aviso"
				est_t = 1.1
		"mergulho_aviso":
			est_t -= dt
			alvo = Vector2(clampf(p.global_position.x, Camara.ARENA.position.x + 60.0, Camara.ARENA.end.x - 60.0), 0.0)
			if est_t <= 0.0:
				estado = "mergulho"
				vel = (alvo - global_position).normalized() * 1300.0
				AudioMgr.sfx("esquiva", global_position, -2.0, 0.05)
		"mergulho":
			stun = 0.0
			global_position += vel * dt
			if global_position.y >= 0.0:
				global_position.y = 0.0
				camara.main.add_shake(9.0)
				Fx.burst(level.fx, global_position, Camara.COR["verdamia"], 18, 300, 0.5, 0.06, 200)
				camara.esporos(global_position)
				_expor()


## Eco-Autômato: a placa do peito protege o núcleo; chama os braços-martelo da Forja-Mãe do teto.
func _automato(dt: float, p: Player) -> void:
	global_position = global_position.lerp(alvo, 1.0 - exp(-dt * 4.0))
	face = 1
	match estado:
		"martelos":
			est_t -= dt
			if est_t <= 0.0:
				golpes += 1
				camara.martelo(p.global_position.x)
				est_t = 0.75
				if golpes >= 4:
					estado = "martelos_fim"
					est_t = 1.2
		"martelos_fim":
			est_t -= dt
			if est_t <= 0.0:
				_expor()


## Eco-Yeti: rola uma bola de neve gigante pela arena; depois as estacas do Guardião sobem em sequência.
func _yeti(dt: float, p: Player) -> void:
	global_position = global_position.lerp(alvo, 1.0 - exp(-dt * 4.0))
	face = 1 if alvo.x < Camara.CX else -1
	match estado:
		"bola":
			est_t -= dt
			if est_t <= 0.0:
				bola = CcBola.new()
				bola.level = level
				bola.eco = self
				bola.dir = face
				bola.position = global_position + Vector2(face * 70.0, 0.0)
				level.entities.add_child(bola)
				estado = "bola_rola"
				est_t = 4.5
		"bola_rola":
			est_t -= dt
			if bola == null or not is_instance_valid(bola) or est_t <= 0.0:
				camara.estacas(alvo.x < Camara.CX, p.global_position.x)
				estado = "estacas"
				est_t = 1.6
		"estacas":
			est_t -= dt
			if est_t <= 0.0:
				_expor()


## A bola de neve voltou chutada pelo Yeti e acertou o Eco.
func bola_volta() -> void:
	if ato != 2 or estado == "grito":
		return
	_dano(2, true)
	if hp > 0:
		_expor()


## Eco-Espectro: some na sombra, reaparece atrás do jogador (dois olhos de aviso) e dá o bote.
func _espectro(dt: float, p: Player) -> void:
	var luz: bool = camara.na_luz(center())
	match estado:
		"sumir":
			visivel = move_toward(visivel, 0.0, dt * 3.0)
			est_t -= dt
			if est_t <= 0.0:
				var lado := -p.facing if randf() < 0.7 else p.facing
				global_position = Vector2(clampf(p.global_position.x + lado * 170.0, Camara.ARENA.position.x + 50.0, Camara.ARENA.end.x - 50.0),
					p.global_position.y if p.is_on_floor() else 0.0)
				face = 1 if p.global_position.x > global_position.x else -1
				estado = "olhos"
				est_t = 0.65
				AudioMgr.sfx("sombra_surge", global_position, -3.0, 0.05)
		"olhos":
			visivel = 1.0 if luz else 0.12
			est_t -= dt
			if est_t <= 0.0:
				estado = "bote"
				est_t = 0.3
				vel = (_pc(p) - center()).normalized() * 900.0
				AudioMgr.sfx("rasgo_bote", global_position, -2.0, 0.05)
		"bote":
			stun = 0.0
			visivel = 1.0
			global_position += vel * dt
			global_position.y = minf(global_position.y, 0.0)
			est_t -= dt
			if est_t <= 0.0:
				golpes += 1
				if golpes >= 2:
					_expor()
				else:
					estado = "sumir"
					est_t = 0.6


## Eclipse do Espectro perto do Eco-Espectro: a sombra dele se desfaz e o núcleo fica exposto.
func eclipse_perto(c: Vector2) -> void:
	if ato == 2 and mundo == "umbra" and estado in ["sumir", "olhos", "bote"] and center().distance_to(c) < 380.0:
		_expor()


# ------------------------------------------------------------------ Ato III
func _ato3(dt: float) -> void:
	var p := _p()
	match estado:
		"topo":
			global_position = global_position.lerp(Camara.ECO_TOPO, 1.0 - exp(-dt * 3.0))
			if p == null:
				return
			face = 1 if p.global_position.x > global_position.x else -1
			est_t -= dt
			if est_t <= 0.0:
				est_t = 2.4
				camara.destroco(p)
		"cai":
			vel.y += 2400.0 * dt
			global_position += vel * dt
			if global_position.y >= Camara.ECO_CAIDO.y:
				global_position = Camara.ECO_CAIDO
				estado = "caido"
				camara.main.add_shake(14.0)
				AudioMgr.sfx("desaba", global_position, 0.0, 0.0)
				Fx.burst(level.fx, global_position, MAGENTA, 30, 380, 0.7, 0.08, 200)
		"caido":
			exposto = 1.0
		"grito":
			est_t -= dt
			if est_t <= 0.0:
				estado = "fim"
				camara.fim_ato(3)


## O jogador chegou ao topo do Poço: o Eco despenca sobre a máquina, com o núcleo exposto.
func cair() -> void:
	estado = "cai"
	global_position = Vector2(Camara.ECO_CAIDO.x, Camara.ECO_TOPO.y - 260.0)
	vel = Vector2.ZERO
	_virar("eco")


# ------------------------------------------------------------------ dano
func take_hit(dmg: int, from: Vector2) -> void:
	if dead or ato == 0 or estado in ["grito", "fim", "espera", "cai"]:
		return
	var p := _p()
	var f: String = p.form if p != null else "human"
	var ok := false
	var d := 1
	match ato:
		1:
			ok = dmg >= 3 if f == "human" else VENCE.get(f, "") == forma
		2:
			if mundo == "deserto" and f == "automato" and placa and exposto <= 0.0 and estado != "ciclo":
				# o ímã e os rebites arrancam a placa do peito: o núcleo fica exposto
				placa = false
				AudioMgr.sfx("placas", global_position, 0.0, 0.05)
				Fx.burst(level.fx, center(), Camara.COR["deserto"], 16, 300, 0.5, 0.06, 300)
				_expor()
				return
			if estado == "poleiro" and f == "lince":
				ok = true          # quem alcança o poleiro derruba o Eco-Lince
				d = 2
				_expor()
			elif mundo == "umbra" and visivel > 0.6 and camara.na_luz(center()):
				ok = true
			else:
				ok = exposto > 0.0
			if ok and f == ENCAIXE.get(mundo, ""):
				d = 2
		3:
			ok = estado == "caido" and f == "human" and dmg >= 3
	if not ok:
		_imune(from)
		return
	_dano(d, false)


func _imune(from: Vector2) -> void:
	if imune_t > 0.0:
		return
	imune_t = 0.25
	AudioMgr.sfx("negado", global_position, -6.0, 0.05)
	var c := center() + (from - center()).limit_length(30.0)
	Fx.ring(level.fx, c, Color(0.85, 0.85, 1.0, 0.7), 26, 0.2, 2)


func _dano(d: int, _bola: bool) -> void:
	hp -= d
	flash = 0.14
	AudioMgr.sfx("acerto", global_position, -1.0, 0.1)
	Fx.burst(level.fx, center(), MAGENTA, 12, 280, 0.35, 0.06)
	camara.main.hitstop(0.04)
	if ato == 3:
		camara.tiro_final(max_hp - hp)
	if hp <= 0:
		hp = 0
		estado = "grito"
		est_t = 1.6
		exposto = 0.0
		AudioMgr.sfx("rainha_ruge", global_position, 0.0, 0.0)
		camara.main.add_shake(16.0)
		Fx.ring(level.fx, center(), MAGENTA, 160, 0.6, 6)


func die() -> void:
	pass            # o Eco não morre por dano: cada ato termina no grito (a Inversão é o fim)


# ------------------------------------------------------------------ desenho
func _draw() -> void:
	var a := visivel
	if halo != null:
		halo.modulate.a = a * (0.8 + 0.2 * sin(t * 3.0)) * (1.6 if exposto > 0.0 else 1.0)
	if a < 0.02:
		return
	var esc := 0.65 + 0.35 * dobra_k
	draw_set_transform(Vector2.ZERO, 0.0, Vector2(face * esc, 2.0 - esc))
	var bc := CORPO.lerp(Color.WHITE, 0.6) if flash > 0.0 else CORPO
	var b2 := CORPO2.lerp(Color.WHITE, 0.6) if flash > 0.0 else CORPO2
	bc.a = a
	b2.a = a
	var rach := Color(MAGENTA, a * (0.75 + 0.25 * sin(t * 5.0)))
	var nucleo := Vector2(0, -50)
	match forma:
		"lince":
			_poly(PackedVector2Array([Vector2(-38, -6), Vector2(-30, -30), Vector2(10, -34), Vector2(30, -46),
				Vector2(40, -36), Vector2(36, -20), Vector2(30, -4), Vector2(-34, 0)]), bc)
			_poly(PackedVector2Array([Vector2(26, -44), Vector2(30, -58), Vector2(36, -46)]), b2)
			draw_line(Vector2(-38, -20), Vector2(-56, -40), b2, 5.0)
			draw_circle(Vector2(34, -38), 2.5, Color(Color("f2e9ff"), a))
			draw_line(Vector2(-20, -28), Vector2(6, -18), rach, 2.0)
			nucleo = Vector2(-2, -20)
		"automato":
			draw_rect(Rect2(-24, -70, 48, 50), bc)
			draw_rect(Rect2(-24, -70, 48, 50), Color(RECORTE, a * 0.9), false, 1.5)
			draw_rect(Rect2(-18, -92, 36, 22), b2)
			draw_rect(Rect2(-20, -20, 14, 20), b2)
			draw_rect(Rect2(6, -20, 14, 20), b2)
			draw_rect(Rect2(24, -64, 16, 10), b2)
			draw_circle(Vector2(6, -82), 3.0, Color(Color("f2e9ff"), a))
			if placa:
				draw_rect(Rect2(-16, -62, 32, 26), Color(Camara.COR["deserto"].darkened(0.5), a))
				draw_rect(Rect2(-16, -62, 32, 26), Color(Camara.COR["deserto"], a * 0.8), false, 2.0)
			draw_line(Vector2(-22, -40), Vector2(-4, -66), rach, 2.0)
			nucleo = Vector2(0, -49)
		"yeti":
			_poly(PackedVector2Array([Vector2(-34, 0), Vector2(-40, -50), Vector2(-26, -86), Vector2(0, -96),
				Vector2(26, -86), Vector2(40, -50), Vector2(34, 0)]), bc)
			_poly(PackedVector2Array([Vector2(-12, -78), Vector2(12, -78), Vector2(10, -64), Vector2(-10, -64)]), b2)
			draw_circle(Vector2(6, -74), 2.5, Color(Color("f2e9ff"), a))
			draw_line(Vector2(-30, -30), Vector2(-6, -70), rach, 2.5)
			nucleo = Vector2(0, -46)
		"espectro":
			var w := sin(t * 3.0) * 4.0
			_poly(PackedVector2Array([Vector2(-6, -88), Vector2(14, -80), Vector2(20, -40), Vector2(24 + w, 0),
				Vector2(6, -10), Vector2(-6, 2 - w), Vector2(-20, -8), Vector2(-24, -44)]), bc)
			draw_circle(Vector2(2, -70), 3.0, Color(Color("f2e9ff"), a))
			draw_circle(Vector2(10, -70), 3.0, Color(Color("f2e9ff"), a))
			draw_line(Vector2(-14, -30), Vector2(8, -76), rach, 2.0)
			nucleo = Vector2(0, -44)
		_:
			# Eco base: o corpo de Daymon em negativo, flutuando
			var bob := sin(t * 2.0) * 3.0
			_poly(PackedVector2Array([Vector2(-14, -70 + bob), Vector2(14, -70 + bob), Vector2(18, -30 + bob),
				Vector2(10, -4 + bob), Vector2(-10, -4 + bob), Vector2(-18, -30 + bob)]), bc)
			draw_circle(Vector2(0, -82 + bob), 11.0, b2)
			draw_line(Vector2(-14, -64 + bob), Vector2(-24, -34 + bob), b2, 6.0)
			draw_line(Vector2(14, -64 + bob), Vector2(24, -34 + bob), b2, 6.0)
			draw_circle(Vector2(4, -84 + bob), 2.5, Color(Color("f2e9ff"), a))
			draw_polyline(PackedVector2Array([Vector2(-6, -92 + bob), Vector2(2, -76 + bob), Vector2(-4, -60 + bob), Vector2(6, -40 + bob),
				Vector2(0, -20 + bob)]), rach, 2.5, true)
			nucleo = Vector2(0, -50 + bob)
	if exposto > 0.0:
		var k := 0.6 + 0.4 * sin(t * 14.0)
		draw_circle(nucleo, 16.0, Color(MAGENTA, 0.25 * a))
		draw_circle(nucleo, 9.0 * k + 4.0, Color(MAGENTA.lightened(0.4), 0.95 * a))
	draw_set_transform(Vector2.ZERO, 0.0, Vector2.ONE)
	_draw_avisos()


## Polígono do corpo com a luz fria de recorte em volta.
func _poly(pts: PackedVector2Array, col: Color) -> void:
	draw_colored_polygon(pts, col)
	var r := pts.duplicate()
	r.append(pts[0])
	draw_polyline(r, Color(RECORTE, col.a * 0.9), 1.5, true)


func _draw_avisos() -> void:
	var c := center() - global_position
	if ato == 1 and estado in ["espelho", "volta"] and main != null and is_instance_valid(main.player):
		# a janela de 0,8 s: o anel fecha até o Eco copiar a forma nova
		var pf: String = main.player.form
		if pf != "human" and pf != forma and main.seletor_t < ATRASO:
			var k: float = clampf(1.0 - main.seletor_t / ATRASO, 0.0, 1.0)
			draw_arc(c, 24.0 + 60.0 * k, 0.0, TAU, 40, Color(main.FORMA_COR[pf], 0.85), 3.0, true)
	if estado == "abraco_aviso":
		var p := _p()
		draw_circle(c, 40.0, Color(1.0, 0.2, 0.3, 0.25 + 0.2 * sin(t * 40.0)))
		if p != null:
			draw_line(c, _pc(p) - global_position, Color(1.0, 0.25, 0.3, 0.5), 2.0)
	if estado == "olhos":
		var off := Vector2(face * 6.0, -72.0)
		for dx in [-6.0, 6.0]:
			draw_circle(off + Vector2(dx, 0), 4.0, Color(1.0, 0.35, 0.8, 0.9))
			draw_circle(off + Vector2(dx, 0), 9.0, Color(1.0, 0.35, 0.8, 0.25))
	if estado == "mergulho_aviso":
		var q := alvo - global_position
		draw_line(c, q, Color(Camara.COR["verdamia"], 0.4 + 0.3 * sin(t * 30.0)), 2.0)
		draw_arc(q, 30.0, 0, TAU, 24, Color(Camara.COR["verdamia"], 0.6), 2.0)
	if estado == "poleiro":
		draw_arc(c, 50.0, 0, TAU, 32, Color(Camara.COR["verdamia"], 0.35), 2.0)
