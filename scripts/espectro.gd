class_name Espectro
extends Node2D
## Forma de Daymon em Umbra (roteiro, seção 3): física, ações e desenho provisório do manto.
## O Player cria este nó quando form == "espectro" e entrega a ele o _physics_process inteiro.
##   Espaço: pular (segurar no ar = planar)      J / clique: Toque Drenante (70 px; apaga Lâmpadas)
##   K / clique direito: Inversão (sem custo; uma no ar)   F: Eclipse (1/3 de energia; apaga as luzes num raio de 360 px por 4 s)
##   Shift: Atravessar (0,18 s, 300 px; passa pelas Membranas e não sente a luz)
## Coordenadas: a origem do Player fica nos "pés". Invertido (gs = -1), os pés ficam no teto e o corpo pende para baixo.

const GRAV := 1400.0
const JUMP_V := 690.0           # ≈ 170 px de altura (v² / 2g)
const MAX_FALL := 600.0
const PLANAR := 200.0           # queda máxima segurando o pulo
const RUN := 300.0
const DASH_V := 1650.0          # 300 px em 0,18 s
const DASH_T := 0.18
const TOQUE_ALCANCE := 70.0
const ECLIPSE_CUSTO := 33.0
const H := 56.0                 # altura da caixa do corpo
const MEMB_LAYER := 512

var p: Player
var gs := 1.0                   # 1 = gravidade da zona; -1 = invertida (Inversão)
var z := Vector2.DOWN           # "para baixo" da zona: para baixo, ou para o lado nas Correntes laterais (M6)
var down := Vector2.DOWN        # para onde o Espectro cai agora (z × gs)
var flip_ctrl := 1.0            # -1 logo depois de uma Corrente girar a tela ao contrário, até soltar a direção
var inv_air := 1                # inversões disponíveis no ar
var inv_cd := 0.0
var flip_t := 0.0               # animação do giro da inversão
var toque_t := 0.0
var plan := 0.0
var mov := 0.0
var transform_t := 0.0          # transformação de chegada (cena C2 provisória)
var t := 0.0


func _ready() -> void:
	z_index = 1
	p.add_to_group("player_umbra")


## Centro do corpo (ponto usado para luz, golpes e câmera).
func center() -> Vector2:
	return p.global_position - down * H * 0.5


## Direção "para a direita" na tela: o A / D andam por ela. Depende só da zona (a Inversão não troca os lados).
func side() -> Vector2:
	return Vector2(z.y, -z.x)


## Rotação da câmera para a zona: o "para baixo" da Corrente fica embaixo na tela.
func cam_angle() -> float:
	return z.angle() - PI / 2.0


## Quem responde pelas regras do universo: Umbra, ou a Câmara Central (Eclipse e Correntes; sem luz que queima).
func umbra():
	if p.level == null:
		return null
	if p.level.get("umbra") != null:
		return p.level.umbra
	return p.level.camara if p.level.get("camara") != null else null


## Volta à gravidade normal (retorno ao ponto seguro, morte).
func reset_gravity() -> void:
	if gs < 0.0 or z != Vector2.DOWN:
		_set_frame(Vector2.DOWN, 1.0, false)


## Troca a zona e/ou a inversão. Com shift, o corpo fica no mesmo lugar (a origem passa para os novos "pés").
func _set_frame(nz: Vector2, ngs: float, shift: bool) -> void:
	var c := center()
	z = nz
	gs = ngs
	down = z * gs
	if shift:
		p.global_position = c + down * H * 0.5
	p.up_direction = -down
	var rot := z.angle() - PI / 2.0
	for cs: CollisionShape2D in [p.body_cs, p.hurt_cs]:
		cs.rotation = rot
		cs.position = -down * H * 0.5


func _set_gs(v: float, shift: bool) -> void:
	_set_frame(z, v, shift)


func invert() -> void:
	var on_floor := p.is_on_floor()
	if inv_cd > 0.0 or (not on_floor and inv_air <= 0):
		return
	if not on_floor:
		inv_air -= 1
	inv_cd = 0.12
	_set_gs(-gs, true)
	p.velocity = side() * p.velocity.dot(side())      # zera o "vertical" do Espectro, mantém o andar
	p.coyote = 0.0
	flip_t = 0.2
	p.squash = -0.5
	AudioMgr.sfx("inversao", Vector2.INF, -3.0, 0.05)
	var c := center()
	Fx.ring(p.level.fx, c + down * H * 0.5, Color(UmArt.BORDA, 0.8), 34, 0.3, 3)
	Fx.burst(p.level.fx, c, Color(UmArt.BORDA, 0.6), 8, 140, 0.35, 0.04, 0)


## Dobra do Eco (Coração de Umbra): o trecho inverte a gravidade de quem entra, sem gastar a inversão do ar.
func forcar_inversao() -> void:
	_set_gs(-gs, true)
	p.velocity = side() * p.velocity.dot(side())
	flip_t = 0.2
	AudioMgr.sfx("inversao", Vector2.INF, -3.0, 0.05)
	Fx.ring(p.level.fx, center(), Color(UmArt.MEMBRANA, 0.8), 40, 0.3, 3)


func physics(dt: float) -> void:
	t += dt
	inv_cd -= dt
	flip_t -= dt
	toque_t -= dt
	transform_t -= dt
	var locked := p.controls_locked or transform_t > 0.0
	var raw := 0.0 if locked else Input.get_axis("left", "right")
	if raw == 0.0:
		flip_ctrl = 1.0
	var dir := raw * flip_ctrl
	var on_floor := p.is_on_floor()
	if on_floor:
		p.coyote = 0.1
		inv_air = 1
		p.air_dash = true
	else:
		p.coyote -= dt
	if not locked and Input.is_action_just_pressed("jump"):
		p.jbuf = 0.13
	p.jbuf -= dt
	var holding_jump := not locked and Input.is_action_pressed("jump")
	_check_corrente()
	# física no referencial do Espectro: vs ao longo do chão (side), vy para o "baixo" dele (down)
	var sd := side()
	var vs := p.velocity.dot(sd)
	var vy := p.velocity.dot(down)

	if p.dash_t > 0.0:
		# Atravessar: corpo de sombra, sem colisão com as Membranas e imune à luz
		p.dash_t -= dt
		vs = p.facing * DASH_V
		vy = 0.0
		p.collision_mask &= ~MEMB_LAYER
		if int(t * 60.0) % 2 == 0:
			_ghost()
		if p.dash_t <= 0.0:
			if _inside_membrane():
				p.dash_t = 0.02          # não termina dentro de uma Membrana
			else:
				vs = p.facing * RUN
				p.collision_mask |= MEMB_LAYER
	elif p.knock_t > 0.0:
		p.knock_t -= dt
		vy = minf(vy + GRAV * dt, MAX_FALL)
	else:
		vs = move_toward(vs, dir * RUN, (2600.0 if on_floor else 2000.0) * dt)
		if dir != 0.0:
			p.facing = int(signf(dir))
		var g := GRAV
		if vy < 0.0 and not holding_jump:
			g *= 2.8
		vy = minf(vy + g * dt, MAX_FALL)
		plan = move_toward(plan, 1.0 if (holding_jump and vy > 0.0 and not on_floor) else 0.0, dt * 6.0)
		if holding_jump and vy > PLANAR and not on_floor:
			vy = move_toward(vy, PLANAR, 2400.0 * dt)
		if p.jbuf > 0.0 and p.coyote > 0.0:
			vy = -JUMP_V
			p.jbuf = 0.0
			p.coyote = 0.0
			p.squash = -0.6
			AudioMgr.sfx("pulo", Vector2.INF, -6.0, 0.08)
		if not locked and Input.is_action_just_pressed("dash") and p.dash_cd <= 0.0 and (on_floor or p.air_dash):
			if dir != 0.0:
				p.facing = int(signf(dir))
			p.dash_t = DASH_T
			p.dash_cd = Upgrades.dash_cd(p.main)
			if not on_floor:
				p.air_dash = false
			AudioMgr.sfx("atravessar", Vector2.INF, -3.0, 0.05)
	p.velocity = sd * vs + down * vy
	if not locked:
		if Input.is_action_just_pressed("special"):
			invert()
		if Input.is_action_just_pressed("hook"):
			_eclipse()
		if Input.is_action_just_pressed("attack") and p.atk_cd <= 0.0:
			_toque()
		if Input.is_action_just_pressed("interact") and p.main.interact_target != null and is_instance_valid(p.main.interact_target):
			p.main.interact_target.interact()

	p.move_and_slide()
	var now_floor := p.is_on_floor()
	if now_floor and not p.was_floor:
		p.squash = 1.0
		AudioMgr.sfx("pouso", Vector2.INF, -10.0, 0.1)
		Fx.burst(p.level.fx, p.global_position, Color(UmArt.BORDA, 0.45), 6, 90, 0.35, 0.04, -40.0 * down.y)
	p.was_floor = now_floor
	p.squash = move_toward(p.squash, 0.0, dt * 6.0)
	mov = move_toward(mov, clampf(absf(p.velocity.dot(sd)) / RUN, 0.0, 1.0) if now_floor else 0.3, dt * 5.0)
	if down == Vector2.DOWN:
		p._update_safe(dt, now_floor)
	else:
		p.safe_t = 0.0
	p._check_hurt()
	var b: Rect2 = p.level.data["bounds"]
	if p.global_position.y > float(p.level.data["kill_y"]) or not b.grow(-30.0).has_point(p.global_position):
		p.hurt(p.global_position, 1, true)         # caiu no vazio (para baixo, para cima ou para os lados)
	queue_redraw()


## Correntes laterais (M6): ao entrar numa zona, a gravidade passa a ser a dela (sem inversão); ao sair, volta
## para baixo. O corpo fica no mesmo lugar; a câmera gira em main._process.
func _check_corrente() -> void:
	var um = umbra()
	if um == null:
		return
	var nz: Vector2 = um.corrente_at(center())
	if nz != z:
		var antes := side()
		_set_frame(nz, 1.0, true)
		if side().dot(antes) < -0.5:
			# a tela girou meia volta: quem segura a direção continua andando para o mesmo lado do mundo
			flip_ctrl = -flip_ctrl
			p.facing = -p.facing
		inv_air = 1
		AudioMgr.sfx("inversao", Vector2.INF, -8.0, 0.05)


func _inside_membrane() -> bool:
	var q := PhysicsShapeQueryParameters2D.new()
	q.shape = p.body_cs.shape
	q.transform = Transform2D(p.body_cs.rotation, p.global_position + p.body_cs.position)
	q.collision_mask = MEMB_LAYER
	return not p.get_world_2d().direct_space_state.intersect_shape(q, 1).is_empty()


## Toque Drenante: a mão estica 70 px à frente do centro do corpo; dano 1 em inimigos e apaga Lâmpadas de Fase.
func _toque() -> void:
	p.atk_cd = 0.3
	toque_t = 0.25
	AudioMgr.sfx("drenar", Vector2.INF, -4.0, 0.1)
	var c := center()
	var d0 := side() * p.facing
	if Input.is_action_pressed("up"):
		d0 = -z
	elif Input.is_action_pressed("down"):
		d0 = z
	var reach := c + d0 * TOQUE_ALCANCE * 0.75
	var hit := false
	for e in get_tree().get_nodes_in_group("enemies"):
		if not is_instance_valid(e) or e.dead:
			continue
		var ec: Vector2 = e.center() if e.has_method("center") else e.global_position + Vector2(0, -16)
		var d := ec - c
		if (d.dot(d0) > -12.0 and d.length() < TOQUE_ALCANCE + 14.0) or ec.distance_to(reach) < 34.0:
			if e.has_method("drenar"):
				e.drenar(p)
			else:
				e.take_hit(1, c)
				drain_hit()
			hit = true
	for n in get_tree().get_nodes_in_group("drenavel"):
		if is_instance_valid(n) and n.has_method("drain") and n.global_position.distance_to(reach) < 58.0:
			if n.drain(p):
				p.energy = minf(99.0, p.energy + 16.5 * Upgrades.energy_mult(p.main))
				hit = true
	if hit:
		Fx.burst(p.level.fx, reach, Color(UmArt.CIANO, 0.8), 10, 160, 0.3, 0.04, 0)


## Acerto do Toque Drenante: energia como os outros golpes, sem recuo (o Espectro flutua; o recuo jogava ele
## para fora do alcance do Rasga-Vão preso).
func drain_hit() -> void:
	p.energy = minf(99.0, p.energy + 11.0 * Upgrades.energy_mult(p.main))
	p.main.hitstop(0.035)
	p.main.add_shake(3.0)


func _eclipse() -> void:
	var um = umbra()
	if p.energy < ECLIPSE_CUSTO or um == null:
		p.main.hud.energy_denied()
		return
	p.energy -= ECLIPSE_CUSTO
	um.eclipse(center())
	p.main.add_shake(6.0)


func _ghost() -> void:
	var g := EspectroRastro.new()
	g.global_position = p.global_position
	g.gs = gs
	g.rot = z.angle() - PI / 2.0
	g.facing = p.facing
	g.t0 = t
	p.level.add_fx(g)


## Chegada em Umbra: o corpo vira fumaça e se fecha no manto (C2 provisória).
func play_transform() -> void:
	transform_t = 1.4
	AudioMgr.sfx("eco_dobra", Vector2.INF, -6.0, 0.0)


func _process(_dt: float) -> void:
	queue_redraw()


func _draw() -> void:
	var mv := mov
	var a := 1.0
	if p.inv > 0.0 and not p.dead and fmod(p.inv, 0.16) < 0.08:
		a = 0.45
	if p.dash_t > 0.0:
		a = 0.5
	if p.dead:
		a = 0.6
	var s := Vector2(p.facing, gs)
	var rot := z.angle() - PI / 2.0
	if flip_t > 0.0:
		s.y *= absf(cos((0.2 - flip_t) / 0.2 * PI)) * 0.8 + 0.2
	var sq := p.squash
	s *= Vector2(1.0 + sq * 0.12, 1.0 - sq * 0.12)
	draw_set_transform(Vector2.ZERO, rot, s)
	if transform_t > 0.0:
		var k := clampf(1.0 - transform_t / 1.4, 0.0, 1.0)
		# silhueta humana se desfazendo de baixo para cima, manto se fechando por cima
		var cut := -62.0 * (1.0 - k)
		draw_rect(Rect2(-9, cut, 18, -cut - 0.0), Color(0.55, 0.75, 0.95, 0.6 * (1.0 - k)))
		for i in 8:
			var y := -fmod(t * 60.0 + i * 9.0, 62.0)
			draw_circle(Vector2(sin(i * 1.9 + t * 4.0) * 12.0, y), 3.0, Color(UmArt.MANTO[2], 0.5 * (1.0 - k)))
		a *= k
	UmArt.draw_manto(self, Vector2.ZERO, t, {"mov": mv, "plan": plan, "alpha": a, "contorno": true,
		"toque": clampf(toque_t / 0.25, 0.0, 1.0) if toque_t > 0.0 else 0.0})
	UmArt.draw_exposicao(self, Vector2.ZERO, t, p.exposure)
	draw_set_transform(Vector2.ZERO, 0.0, Vector2.ONE)


## Rastro do Atravessar (3 cópias translúcidas que somem).
class EspectroRastro extends Node2D:
	var gs := 1.0
	var rot := 0.0
	var facing := 1
	var t0 := 0.0
	var life := 0.22

	func _process(dt: float) -> void:
		life -= dt
		if life <= 0.0:
			queue_free()
			return
		queue_redraw()

	func _draw() -> void:
		draw_set_transform(Vector2.ZERO, rot, Vector2(facing * 1.15, gs * 0.95))
		UmArt.draw_manto(self, Vector2.ZERO, t0, {"mov": 1.0, "alpha": life / 0.22 * 0.35, "costura": false})
