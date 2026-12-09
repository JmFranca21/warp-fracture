class_name EcoFinal
extends Enemy
## O Eco, chefe final (roteiro 7.4). A cópia do espelho neural de Daymon, com a rachadura magenta (D13).
## Três atos, cada um com a própria barra e o próprio ponto de retorno; quem manda nos atos é a Camara.
##   Ato I · Reflexo (reformulação de 04/12/2026): só humano. Fica na posição espelhada do jogador e devolve os
##     tiros (Reflexo); atirar no espelho não fere. A cada ~4,5 s avança com o Abraço (aviso de 0,6 s): se o
##     jogador escapa (esquiva, pulo), o Eco fica tonto no chão com o núcleo exposto, e aí os tiros ferem.
##   Ato II · Quatro Mundos: um mundo de cada vez (a Camara troca com uma cena). O Eco assume a forma nativa e usa
##     o golpe-assinatura do chefe daquele mundo; depois do golpe, o núcleo fica exposto. Só a forma do mundo fere
##     (o Eco não copia mais a forma do jogador). Três acertos por mundo.
##   Ato III · Colapso: no topo do Poço joga destroços; caído sobre a máquina, só os tiros carregados o ferem.
## Desenho provisório por código até as folhas EC100–EC107.

const VENCE := {"lince": "espectro", "espectro": "automato", "automato": "yeti", "yeti": "lince"}
const ENCAIXE := {"verdamia": "lince", "deserto": "automato", "nivaria": "yeti", "umbra": "espectro"}
const ATRASO := 0.8
const HP_ATO := {1: 8, 2: 12, 3: 6}
const HP_MUNDO := 3                          # Ato II: acertos por mundo
const ABRACO_CADA := 4.5
const NOMES := {1: "O ECO  ·  ATO I: REFLEXO", 2: "O ECO  ·  ATO II: QUATRO MUNDOS", 3: "O ECO  ·  ATO III: COLAPSO"}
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
var _est_ant := ""
var _hp_abraco := 0               # vida do jogador quando o Abraço começou (pegou ou não?)
var _dica := {}
var _anim_t := 0.0                # tempo no estado atual (para as animações que tocam uma vez)
var _arremesso_t := -1.0          # Ato III: arremessando um destroço (EC105, fileira 2)
var _tiro_t := 0.0                # Ato III: reação a um tiro carregado (EC105, fileira 5)
var _tiro_q := 0
const COLOSSO := 0.284375         # EC105: fator sobre o original (redução de 0,8 da autoria × 0,2275)
const COLOSSO_APOIO := Vector2(640, 1024)
static var _auto: Dictionary = {}    # EC102_ancoras.json: ombro, braço e encaixe da placa por quadro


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


func _process(dt: float) -> void:
	if estado != _est_ant:
		_est_ant = estado
		_anim_t = 0.0
	_anim_t += dt
	if _arremesso_t >= 0.0:
		_arremesso_t += dt
		if _arremesso_t > 0.4:
			_arremesso_t = -1.0
	_tiro_t = maxf(0.0, _tiro_t - dt)


func center() -> Vector2:
	return global_position + (Vector2(0, -71) if ato == 3 else Vector2(0, -46))


## Ato III: o colosso arremessa um destroço (a Câmara chama ao criar o projétil).
func arremessar() -> void:
	_arremesso_t = 0.0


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
	abraco_t = 3.0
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
			# o colosso do topo do Poço (EC105): o núcleo fica 71 px acima da linha do torso
			var cs: CollisionShape2D = hurt_area.get_child(0)
			(cs.shape as RectangleShape2D).size = Vector2(200, 190)
			cs.position = Vector2(0, -95)
			halo.position = Vector2(0, -71)


func _virar(f: String) -> void:
	if f == forma:
		return
	forma_ant = forma
	forma = f
	dobra_k = 0.0
	# flash de troca (EC106): a fileira da forma nova; a volta para o Eco base não tem flash
	var linha: int = {"lince": 1, "automato": 2, "yeti": 3, "espectro": 4}.get(f, -1)
	if linha >= 0 and level != null and is_inside_tree():
		UmArt.efeito(level.fx, "EC106_troca", linha, 6, 512, 512, 6, Vector2(256, 256), 0.284375, 1000.0 / 60.0, center())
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
	hist.append([camara.t, p.global_position])
	while hist.size() > 2 and hist[1][0] <= camara.t - ATRASO:
		hist.pop_front()
	var hp_pos: Vector2 = hist[0][1]
	var esp := Vector2(2.0 * Camara.CX - hp_pos.x, hp_pos.y)
	if estado not in ["abraco", "exposto"]:
		face = 1 if p.global_position.x > global_position.x else -1
	match estado:
		"espelho":
			global_position = global_position.lerp(esp, 1.0 - exp(-dt * 12.0))
			abraco_t -= dt
			if abraco_t <= 0.0:
				estado = "abraco_aviso"
				est_t = 0.6
				AudioMgr.sfx("eco_agarra", global_position, -2.0, 0.0)
		"abraco_aviso":
			est_t -= dt
			if est_t <= 0.0:
				estado = "abraco"
				est_t = 0.5
				_hp_abraco = p.hp
				vel = (_pc(p) - center()).normalized() * 1150.0
		"abraco":
			stun = 0.0
			global_position += vel * dt
			global_position.x = clampf(global_position.x, Camara.ARENA.position.x + 30.0, Camara.ARENA.end.x - 30.0)
			global_position.y = minf(global_position.y, 0.0)
			est_t -= dt
			if est_t <= 0.0:
				abraco_t = ABRACO_CADA
				if p.hp < _hp_abraco:
					estado = "volta"
					est_t = 0.7
					if not _dica.has("abraco"):
						_dica["abraco"] = true
						camara.main.hud.say(["IRIS: \"Escape do agarrão: Shift esquiva, ou pule por cima dele.\""])
				else:
					# errou o agarrão: cai tonto, com o núcleo aberto
					_expor(2.8)
					AudioMgr.sfx("desaba", global_position, -8.0, 0.05)
					if not _dica.has("tonto"):
						_dica["tonto"] = true
						camara.main.hud.say(["IRIS: \"Agora! O núcleo está aberto. Atire!\""])
		"exposto":
			vel.y += 2400.0 * dt
			global_position.y = minf(global_position.y + vel.y * dt, 0.0)
			est_t -= dt
			if est_t <= 0.0:
				estado = "volta"
				est_t = 0.7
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
			# EC106 Reflexo: atlas para a direita, girado pelo vetor do projétil
			var rf := UmArt.efeito(eb, "EC106_reflexo", 0, 4, 512, 512, 4, Vector2(256, 256), UmArt.K, 1000.0 / 65.0,
				Vector2.ZERO, eb.vel.angle(), 0, true)
			rf.z_as_relative = true
			eb.arte = rf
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
	vel = Vector2.ZERO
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
			ok = exposto > 0.0
			if dmg >= 3:
				d = 2
			if not ok and not _dica.has("espelho"):
				_dica["espelho"] = true
				camara.main.hud.say(["IRIS: \"Atirar no espelho não adianta. Espere o agarrão, escape e atire quando ele cair.\""])
		2:
			var certa: String = ENCAIXE.get(mundo, "")
			if f != certa:
				if not _dica.has("forma_" + mundo):
					_dica["forma_" + mundo] = true
					camara.main.hud.say(["IRIS: \"Aqui só o %s fere o Eco. Tecla %d.\"" % [camara.main.FORMA_NOME[certa].capitalize(),
						camara.main.FORMAS.find(certa) + 1]])
				_imune(from)
				return
			if mundo == "deserto" and placa and exposto <= 0.0 and estado != "ciclo":
				# o ímã e os rebites arrancam a placa do peito: o núcleo fica exposto
				placa = false
				AudioMgr.sfx("placas", global_position, 0.0, 0.05)
				Fx.burst(level.fx, center(), Camara.COR["deserto"], 16, 300, 0.5, 0.06, 300)
				_expor()
				return
			if estado == "poleiro":
				ok = true          # quem alcança o poleiro derruba o Eco-Lince
				_expor()
			elif mundo == "umbra" and visivel > 0.6 and camara.na_luz(center()):
				ok = true
			else:
				ok = exposto > 0.0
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
	if ato == 2 and hp > 0:
		camara.acerto_mundo(hp)
	if ato == 3:
		camara.tiro_final(max_hp - hp)
		_tiro_t = 0.3
		_tiro_q = (max_hp - hp - 1) % 4          # lima, âmbar, rosa, violeta; o 5.º e o 6.º repetem 1 e 2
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
	var nucleo := Vector2(0, -50)
	var mod := Color(1, 1, 1, a) if flash <= 0.0 else Color(1.8, 1.8, 1.8, a)
	if dobra_k < 1.0:
		# troca de forma: o Eco se desfaz em facetas e se recompõe (EC100, copiar)
		draw_set_transform(Vector2.ZERO, 0.0, Vector2(face, 1))
		_quadro("EC100_copiar", mini(7, int(dobra_k * 8.0)), 512, 512, 8, Vector2(256, 496), UmArt.K, mod)
		nucleo = Vector2(4, -60)
	elif ato == 3 and forma == "eco":
		draw_set_transform(Vector2.ZERO, 0.0, Vector2.ONE)       # o colosso é frontal: não espelha
		nucleo = _colosso_arte(mod)
	elif forma == "espectro":
		draw_set_transform(Vector2.ZERO, 0.0, Vector2(face, 1))
		nucleo = _espectro_arte(mod)
	else:
		draw_set_transform(Vector2.ZERO, 0.0, Vector2(face, 1))
		nucleo = _arte(mod)
	if exposto > 0.0 or (ato == 3 and estado == "caido"):
		# anel do núcleo exposto (EC106): seis quadros de 115 ms em volta do ponto
		draw_set_transform(Vector2.ZERO, 0.0, Vector2.ONE)
		var nx := Vector2(nucleo.x * (face if not (ato == 3 and forma == "eco") else 1), nucleo.y)
		_quadro("EC106_nucleo", int(t * 1000.0 / 115.0) % 6, 512, 512, 6, Vector2(256, 256) - nx / UmArt.K, UmArt.K, Color(1, 1, 1, a))
	draw_set_transform(Vector2.ZERO, 0.0, Vector2.ONE)
	_draw_avisos()


## Eco-Espectro (EC104): repouso, sumir na sombra, bote, revelado pelo clarão e núcleo exposto.
func _espectro_arte(mod: Color) -> Vector2:
	var linha := 0
	var q := _ciclo(8, 10.0)
	if exposto > 0.0:
		if exposto > EXPOSTO_T - 0.3:
			linha = 3
			q = mini(3, int((EXPOSTO_T - exposto) / 0.075))
		else:
			linha = 4
			q = _ciclo(4, 8.0)
	elif estado == "sumir":
		linha = 1
		q = clampi(int((1.0 - visivel) * 6.0), 0, 5)
	elif estado == "bote":
		linha = 2
		q = _uma_vez(4, 0.3)
	_quadro("EC104_espectro", linha * 8 + q, 512, 512, 8, Vector2(256, 480), UmArt.K, mod)
	return (Vector2(286, 269) - Vector2(256, 480)) * UmArt.K


## O colosso do topo do Poço (EC105): flutuar, arremessar, cair sobre a máquina, núcleo exposto e tiro recebido.
func _colosso_arte(mod: Color) -> Vector2:
	var linha := 0
	var q := _ciclo(6, 10.0)
	var nuc := Vector2(642, 775)
	if _tiro_t > 0.0:
		linha = 4
		q = _tiro_q
		nuc = Vector2(642, 798)
	elif estado == "cai":
		linha = 2
		q = _uma_vez(6, 0.5)
		nuc = Vector2(642, 790)
	elif estado in ["caido", "grito", "fim"]:
		linha = 3
		q = _ciclo(6, 10.0)
		nuc = Vector2(642, 798)
	elif _arremesso_t >= 0.0:
		linha = 1
		q = mini(5, int(_arremesso_t * 15.0))
	_quadro("EC105_colosso", linha * 6 + q, 1280, 1280, 6, COLOSSO_APOIO, COLOSSO, mod)
	return (nuc - COLOSSO_APOIO) * COLOSSO


## Célula de uma folha do Eco com o apoio (px do original) na origem, a esc (fator sobre o original).
func _quadro(nome: String, q: int, cw: float, ch: float, cols: int, apoio: Vector2, esc: float, mod: Color) -> void:
	UmArt.draw_cell(self, nome, q, cw, ch, cols, Rect2(-apoio * esc, Vector2(cw, ch) * esc), mod)


func _ciclo(n: int, fps: float) -> int:
	return int(t * fps) % n


func _uma_vez(n: int, dur: float) -> int:
	return mini(n - 1, int(_anim_t / dur * n))


## Eco com as folhas EC100 (base), EC101 (Lince), EC102 (Autômato) e EC103 (Yeti). Devolve o núcleo.
func _arte(mod: Color) -> Vector2:
	match forma:
		"lince":
			# fileiras: repouso 6, salto na parede 4, mergulho 4, preso nas raízes 4, núcleo exposto 4
			var linha := 0
			var ql := _ciclo(6, 8.0)
			if exposto > 0.0:
				linha = 4
				ql = _ciclo(4, 8.0)
			elif estado in ["mergulho", "mergulho_aviso"]:
				linha = 2
				ql = 0 if estado == "mergulho_aviso" else _uma_vez(4, 0.45) if _anim_t < 0.45 else 3
			elif estado in ["ao_poleiro", "poleiro"]:
				linha = 1
				ql = _uma_vez(4, 0.4) if estado == "ao_poleiro" else 0
			elif estado == "preso":
				linha = 3
				ql = _ciclo(4, 6.0)
			_quadro("EC101_lince", linha * 6 + ql, 384, 512, 6, Vector2(192, 472), UmArt.K, mod)
			return (Vector2(250, 367) - Vector2(192, 472)) * UmArt.K
		"automato":
			return _automato_arte(mod)
		"yeti":
			# fileiras: repouso 6, rolar a bola 6, atingido 4, núcleo exposto 4 (células de 380 × 250, a 0,5)
			var linha := 0
			var qy := _ciclo(6, 7.0)
			if exposto > 0.0:
				if exposto > EXPOSTO_T - 0.4:
					linha = 2
					qy = mini(3, int((EXPOSTO_T - exposto) / 0.1))
				else:
					linha = 3
					qy = _ciclo(4, 8.0)
			elif estado in ["bola", "bola_rola"]:
				linha = 1
				qy = _uma_vez(6, 0.6)
			_quadro("EC103_yeti", linha * 6 + qy, 380, 250, 6, Vector2(190, 240), 0.5, mod)
			return (Vector2(192, 135) - Vector2(190, 240)) * 0.5
	# Eco base (EC100): repouso, flutuar, abraço (1–3 aviso, 4–7 agarrão), dano, grito
	var folha := "EC100_idle"
	var n := 6
	var q := _ciclo(6, 8.0)
	if estado == "grito":
		folha = "EC100_grito"
		n = 8
		q = _uma_vez(8, 1.6)
	elif estado == "abraco_aviso":
		folha = "EC100_abraco"
		n = 7
		q = _uma_vez(3, 0.4)
	elif estado == "abraco":
		folha = "EC100_abraco"
		n = 7
		q = 3 + _uma_vez(4, 0.5)
	elif flash > 0.0 or estado in ["cai", "caido"]:
		folha = "EC100_dano"
		n = 2
		q = 0 if flash > 0.04 else 1
	elif vel.length() > 30.0 or estado in ["espelho", "volta", "topo"]:
		folha = "EC100_flutuar"
	_quadro(folha, q, 512, 512, n, Vector2(256, 496), UmArt.K, Color(1, 1, 1, mod.a) if folha == "EC100_dano" else mod)
	return (Vector2(273, 232) - Vector2(256, 496)) * UmArt.K


## Autômato: corpo, braço-ímã e placa montados pelas âncoras do EC102_ancoras.json, a 0,214×.
func _automato_arte(mod: Color) -> Vector2:
	if _auto.is_empty():
		var f := FileAccess.open("res://assets/camara/EC102_ancoras.json", FileAccess.READ)
		if f != null:
			_auto = JSON.parse_string(f.get_as_text())
	const E := 0.214
	const APOIO := Vector2(192, 472)
	var nome := "idle"
	var q := _ciclo(6, 7.0)
	if exposto > 0.0:
		if not placa and exposto > EXPOSTO_T - 0.5:
			nome = "placa_arrancada"
			q = mini(3, int((EXPOSTO_T - exposto) / 0.125))
		else:
			nome = "nucleo_exposto"
			q = _ciclo(4, 8.0)
	elif estado in ["martelos", "martelos_fim"]:
		nome = "chamar_martelos"
		q = _uma_vez(6, 0.9)
	var anims: Dictionary = _auto.get("animacoes", {})
	if not anims.has(nome):
		nome = anims.keys()[0] if anims.size() > 0 else ""
	if nome == "":
		return Vector2(12, -39)
	var a: Dictionary = anims[nome]
	var quadros: Array = a["quadros"]
	q = clampi(q, 0, quadros.size() - 1)
	var fq: Dictionary = quadros[q]
	var linha := int(a["fileira"]) - 1
	var ombro := (Vector2(fq["ombro"][0], fq["ombro"][1]) - APOIO) * E
	var ang := -deg_to_rad(float(fq["angulo_braco_graus"]))
	var qb := int(fq["quadro_braco"]) - 1
	var atras: bool = fq["braco_atras"]
	if atras:
		_braco(ombro, ang, qb, E, mod)
	_quadro("EC102_automato", linha * 6 + q, 384, 512, 6, APOIO, E, mod)
	if bool(fq["placa_montada"]) and placa:
		var enc := (Vector2(fq["encaixe_placa"][0], fq["encaixe_placa"][1]) - APOIO) * E
		UmArt.draw_cell(self, "EC102_placa", 0, 384, 512, 5, Rect2(enc - Vector2(192, 256) * E, Vector2(384, 512) * E), mod)
	elif not placa and exposto > EXPOSTO_T - 0.5:
		# a placa sai girando para trás e para cima, rumo ao ímã
		var k := (EXPOSTO_T - exposto) / 0.5
		var enc2 := (Vector2(255, 295) - APOIO) * E + Vector2(-60.0 * k, -50.0 * k)
		UmArt.draw_cell(self, "EC102_placa", 1 + int(k * 4.0) % 4, 384, 512, 5, Rect2(enc2 - Vector2(192, 256) * E, Vector2(384, 512) * E), Color(mod, mod.a * (1.0 - k)))
	if not atras:
		_braco(ombro, ang, qb, E, mod)
	return (Vector2(fq["nucleo"][0], fq["nucleo"][1]) - APOIO) * E


func _braco(ombro: Vector2, ang: float, q: int, e: float, mod: Color) -> void:
	var flip := Transform2D(Vector2(face, 0), Vector2(0, 1), Vector2.ZERO)
	draw_set_transform_matrix(flip * Transform2D(ang, ombro))
	UmArt.draw_cell(self, "EC102_braco", clampi(q, 0, 3), 384, 512, 4, Rect2(-Vector2(60, 256) * e, Vector2(384, 512) * e), mod)
	draw_set_transform(Vector2.ZERO, 0.0, Vector2(face, 1))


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
			# EC106 Janela: oito quadros de 100 ms que fecham junto com os 0,8 s da cópia
			var q := clampi(int(main.seletor_t / ATRASO * 8.0), 0, 7)
			UmArt.draw_cell(self, "EC106_janela", q, 512, 512, 8, Rect2(c - Vector2(256, 256) * 0.284375, Vector2(512, 512) * 0.284375))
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
