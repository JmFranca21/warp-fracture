class_name UmSombra
extends Enemy
## Sombra Imitadora (Umbra): repete o percurso do jogador com 1 s de atraso, inclusive as Inversões.
## Encostar dá 1 de dano. No escuro é imune ao Toque Drenante; na luz, se desfaz em 0,6 s (roteiro, seção 6).
## Arte: folha UM30 (surgir, repouso, mover, inverter e desfazer na luz; apoio (256, 480), escala 0,2275).

const DESFAZ := 0.6
const ACORDA := 460.0

var umbra: Umbra
@export var atraso := 1.0             # quanto tempo atrás do jogador (1 s no roteiro; a segunda Sombra de uma sala vem mais atrás)
@export var ensaio := false           # Sombra de ensaio (sala segura de Umbra 2.0): não machuca, só ensina
var ativa := false
var surgir := 0.0             # 0→1 ao acordar (sai do chão)
var buf: Array = []           # [tempo, posição, gs, facing]
var gs := 1.0
var face := 1
var luz_t := 0.0
var mov := 0.0
var _imune_t := 0.0
var _gs_antes := 1.0
var _virar_t := 0.0
var spr: AnimatedSprite2D
static var _sf: SpriteFrames


static func frames() -> SpriteFrames:
	if _sf == null:
		_sf = SpriteFrames.new()
		_sf.remove_animation("default")
		UmArt.add_anim(_sf, "surgir", "UM30_sombra", 6, 512, 512, 8, 12.0, false, 0)
		UmArt.add_anim(_sf, "repouso", "UM30_sombra", 6, 512, 512, 8, 9.0, true, 1)
		UmArt.add_anim(_sf, "mover", "UM30_sombra", 8, 512, 512, 8, 13.0, true, 2)
		UmArt.add_anim(_sf, "inverter", "UM30_sombra", 6, 512, 512, 8, 30.0, false, 3)
		UmArt.add_anim(_sf, "desfazer", "UM30_sombra", 8, 512, 512, 8, 13.0, false, 4)
	return _sf


func _ready() -> void:
	hp = 1
	max_hp = 1
	heavy = true
	drops = 2
	main_color = UmArt.SOMBRA[2].lightened(0.3)
	setup_hurt(Vector2(22, 48), Vector2(0, -28))
	hurt_area.monitorable = false
	z_index = 1
	spr = UmArt.anim_sprite(frames(), Vector2(256, 480))
	add_child(spr)
	spr.animation = "surgir"
	spr.frame = 0
	spr.stop()


func center() -> Vector2:
	return global_position + Vector2(0, -28.0 * gs)


func _physics_process(dt: float) -> void:
	tick(dt)
	_imune_t -= dt
	var p := player()
	if not ativa:
		# Umbra 2.0: ela se levanta do chão depois que o Espectro passa (nunca na frente dele)
		var dx := p.global_position.x - global_position.x if p != null else -1.0
		if p != null and dx > 60.0 and dx < ACORDA and absf(p.global_position.y - global_position.y) < 300.0:
			ativa = true
			AudioMgr.sfx("sombra_surge", global_position, -4.0, 0.1)
			umbra.on_sombra_vista()
		return
	surgir = minf(1.0, surgir + dt * 2.0)
	hurt_area.monitorable = surgir >= 1.0 and luz_t < DESFAZ * 0.5 and not ensaio
	if p != null:
		buf.append([t, p.global_position, p.spec.gs if p.spec != null else 1.0, p.facing])
	# alcança o ponto onde o jogador estava há 1 s
	while buf.size() > 1 and t - float(buf[0][0]) > atraso:
		var b: Array = buf.pop_front()
		var alvo: Vector2 = b[1]
		mov = clampf(alvo.distance_to(global_position) / 6.0, 0.0, 1.0)
		if alvo.x != global_position.x:
			face = 1 if alvo.x > global_position.x else -1
		global_position = global_position.lerp(alvo, 0.6) if global_position.distance_to(alvo) > 40.0 else alvo
		gs = b[2]
	hurt_area.get_child(0).position = Vector2(0, -28.0 * gs)
	# a luz desfaz
	if umbra.lit_at(center()) > 0.0:
		luz_t += dt
		if int(t * 20.0) % 2 == 0:
			Fx.burst(level.fx, center(), Color(1, 1, 1, 0.6), 2, 90, 0.3, 0.03, -60)
		if luz_t >= DESFAZ:
			AudioMgr.sfx("sombra_desfaz", global_position, -2.0, 0.05)
			die()
	else:
		luz_t = maxf(0.0, luz_t - dt * 0.5)
	queue_redraw()


## Toque Drenante: no escuro não pega.
func drenar(pl) -> void:
	if umbra.lit_at(center()) > 0.0:
		die()
		pl.spec.drain_hit()
		return
	if _imune_t <= 0.0:
		_imune_t = 0.6
		flash = 0.1
		AudioMgr.sfx("negado", global_position, -6.0, 0.0)
		level.main.hud.notice("No escuro ela é imune. Só a luz desfaz a Sombra.")


func take_hit(dmg: int, from: Vector2) -> void:
	if umbra.lit_at(center()) > 0.0:
		super.take_hit(dmg, from)


func _process(dt: float) -> void:
	_virar_t = maxf(0.0, _virar_t - dt)
	if gs != _gs_antes:
		_gs_antes = gs
		_virar_t = 0.2
	var a := 1.0
	if not ativa:
		_pose_manual("surgir", 0.0)
		a = 0.8
	elif luz_t > 0.05:
		_pose_manual("desfazer", luz_t / DESFAZ)          # a luz desfaz do capuz para a barra
	elif surgir < 1.0:
		_pose_manual("surgir", surgir)
	elif _virar_t > 0.0:
		if spr.animation != "inverter":
			spr.play("inverter")
	else:
		var an := "mover" if mov > 0.15 else "repouso"
		if spr.animation != an or not spr.is_playing():
			spr.play(an)
	# a virada desenhada já termina de cabeça para baixo: durante ela, o sprite não espelha
	var vira := spr.animation == "inverter"
	spr.scale = Vector2(face * UmArt.NODE, (-gs if vira else gs) * UmArt.NODE)
	spr.offset = -Vector2(256, 256 if vira else 480) * UmArt.IMPORT
	spr.position = Vector2(0, -28.0 * gs) if vira else Vector2.ZERO
	if ensaio:
		a *= 0.55              # eco fraco: translúcido
	spr.modulate = Color(1, 1, 1, a) if flash <= 0.0 else Color(2, 2, 2, a)
	queue_redraw()


## Quadro escolhido pelo progresso (0–1) de uma fileira tocada uma vez (surgir, desfazer).
func _pose_manual(an: String, k: float) -> void:
	if spr.animation != an:
		spr.animation = an
	spr.stop()
	spr.frame = clampi(int(k * spr.sprite_frames.get_frame_count(an)), 0, spr.sprite_frames.get_frame_count(an) - 1)


func _draw_provisorio() -> void:
	if not ativa:
		# poça escura no chão, com dois pontinhos vermelhos
		draw_colored_polygon(Art.ellipse(Vector2(0, -2), 22.0, 4.0, 16), Color(UmArt.SOMBRA[0], 0.9))
		draw_circle(Vector2(-4, -3), 1.2, Color(UmArt.PERIGO, 0.7))
		draw_circle(Vector2(4, -3), 1.2, Color(UmArt.PERIGO, 0.7))
		return
	var a := 1.0 - clampf(luz_t / DESFAZ, 0.0, 1.0) * 0.8
	draw_set_transform(Vector2.ZERO, 0.0, Vector2(face, gs * surgir))
	UmArt.draw_manto(self, Vector2.ZERO, t, {"cols": UmArt.SOMBRA, "olhos": UmArt.PERIGO, "costura": false,
		"mov": mov, "alpha": a})
	if luz_t > 0.0:
		UmArt.draw_exposicao(self, Vector2.ZERO, t, clampf(luz_t / DESFAZ, 0.0, 1.0) * 1.5)
	if flash > 0.0:
		draw_rect(Rect2(-14, -58, 28, 52), Color(1, 1, 1, 0.3))
	draw_set_transform(Vector2.ZERO, 0.0, Vector2.ONE)
