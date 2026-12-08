@tool
class_name NivNevoa
extends Node2D
## Névoa de terror (GL37, tools/import_gl_nivaria.py nevoa): fiapos em forma de garra que vagam devagar
## pela área, acendendo e sumindo. A posição é o canto de cima da área.
##  frente  – fiapos escuros na frente de tudo, que se esticam na direção do Yeti quando ele está perto
##  fundo   – fiapos claros atrás da rocha e dos olhos
## Com "vinheta", enquanto o Yeti está na área a borda da tela escurece e pulsa como um coração lento.

const FOLHA := preload("res://assets/nivaria/gl/nevoa.png")
const QUADRO := 384.0
const QUADROS := 6

@export var tamanho := Vector2(1200, 800):
	set(v):
		tamanho = v
		queue_redraw()
@export var quantos := 8
@export var frente := false
@export var vinheta := false

var fiapos := []
var t := 0.0
var rng := RandomNumberGenerator.new()
var tela: ColorRect
var forca := 0.0


func _ready() -> void:
	z_index = 11 if frente else -12
	if Engine.is_editor_hint():
		return
	rng.seed = int(position.x * 17.0 + position.y * 3.0)
	for i in quantos:
		var s := Sprite2D.new()
		var at := AtlasTexture.new()
		at.atlas = FOLHA
		at.region = Rect2(rng.randi_range(0, QUADROS - 1) * QUADRO, 0, QUADRO, QUADRO)
		s.texture = at
		s.flip_h = rng.randf() < 0.5
		var k := rng.randf_range(1.4, 2.6) if frente else rng.randf_range(1.1, 2.0)
		s.scale = Vector2(k, k * rng.randf_range(0.7, 1.0))
		s.position = Vector2(rng.randf_range(0.0, tamanho.x), rng.randf_range(0.0, tamanho.y))
		s.modulate = Color(0.3, 0.36, 0.55, 0.0) if frente else Color(0.66, 0.76, 1.0, 0.0)
		add_child(s)
		fiapos.append({"s": s, "base": s.position, "fase": rng.randf() * TAU, "ritmo": rng.randf_range(0.08, 0.16),
			"vai": Vector2(rng.randf_range(-60.0, 60.0), rng.randf_range(-25.0, 25.0)), "k": s.scale})
	if vinheta:
		var cl := CanvasLayer.new()
		cl.layer = 5
		add_child(cl)
		tela = ColorRect.new()
		tela.set_anchors_preset(Control.PRESET_FULL_RECT)
		tela.mouse_filter = Control.MOUSE_FILTER_IGNORE
		var m := ShaderMaterial.new()
		m.shader = Shader.new()
		m.shader.code = """shader_type canvas_item;
uniform float forca = 0.0;
void fragment() {
	vec2 d = (UV - 0.5) * vec2(1.6, 1.0);
	float v = smoothstep(0.35, 0.95, length(d));
	COLOR = vec4(0.0, 0.0, 0.02, v * forca);
}"""
		tela.material = m
		cl.add_child(tela)


func _yeti() -> Node2D:
	var lv = owner.get("level") if owner else null
	if lv == null or not is_instance_valid(lv.player):
		return null
	return lv.player


func _process(dt: float) -> void:
	if Engine.is_editor_hint():
		return
	t += dt
	var y := _yeti()
	var dentro := 0.0
	var alvo := Vector2.ZERO
	if y:
		alvo = y.global_position - global_position
		var r := Rect2(Vector2.ZERO, tamanho).grow(300.0)
		dentro = 1.0 if r.has_point(alvo) else 0.0
	for f in fiapos:
		var s: Sprite2D = f["s"]
		var c: float = t * f["ritmo"] + f["fase"]
		# vaga num oito lento e acende/apaga devagar
		var p: Vector2 = f["base"] + f["vai"] * Vector2(sin(c), sin(c * 2.0)) * 2.0
		var a := pow(0.5 + 0.5 * sin(c * 1.7), 2.0)
		if frente and dentro > 0.0:
			# perto do Yeti a garra se estica para ele, sem chegar a cobrir
			var d := alvo - p
			var perto := 1.0 - clampf(d.length() / 700.0, 0.0, 1.0)
			p += d.normalized() * 90.0 * perto
			s.rotation = lerp_angle(s.rotation, d.angle() * 0.15 * perto, dt * 2.0)
			a = maxf(a, perto * 0.8)
		s.position = p
		s.modulate.a = a * (0.5 if frente else 0.55)
	if tela:
		forca = move_toward(forca, dentro, dt * 0.6)
		var batida := pow(maxf(sin(t * 3.4), 0.0), 8.0) + pow(maxf(sin(t * 3.4 - 0.7), 0.0), 8.0) * 0.6
		(tela.material as ShaderMaterial).set_shader_parameter("forca", forca * (0.55 + 0.12 * batida))


func _draw() -> void:
	if Engine.is_editor_hint():
		draw_rect(Rect2(Vector2.ZERO, tamanho), Color(0.6, 0.7, 1.0, 0.5), false, 3.0)
