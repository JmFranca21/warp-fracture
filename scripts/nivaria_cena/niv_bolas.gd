@tool
class_name NivBolas
extends Node2D
## Bolas de neve da colina: caem da testa do gigante e rolam morro abaixo. A posição do nó é de onde elas se soltam.
## A ordem repete "ordem": p = pequena (dá para pular ou quebrar), g = grande (não quebra; o Yeti se encosta num degrau).

@export var ordem := "ppg"
@export var intervalo := 2.5
## As bolas só caem enquanto o Yeti está entre estes dois x.
@export var de_x := 6450.0
@export var ate_x := 8500.0
## x em que elas se desfazem, no pé da colina.
@export var fim_x := 6960.0

const AVISO := 0.8           # segundos de neve caindo antes de a bola se soltar

var level                    # Level (o Nivaria preenche)
var ligado := true           # o teste automático desliga
var t := 1.5
var n := 0
var avisou := false


func _physics_process(dt: float) -> void:
	if Engine.is_editor_hint() or level == null or not ligado or not is_instance_valid(level.player):
		return
	var x: float = level.player.global_position.x
	if level.player.dead or x < de_x or x > ate_x:
		t = maxf(t, 1.0)
		avisou = false
		return
	t -= dt
	if t < AVISO and not avisou:
		avisou = true
		Fx.burst(level.fx, global_position, Color(0.95, 0.98, 1.0, 0.9), 14, 90, 0.9, 0.06, 420)
	if t <= 0.0:
		t = intervalo
		avisou = false
		solta(ordem[n % ordem.length()] == "g")
		n += 1


func solta(grande: bool) -> NivBola:
	var b := NivBola.new()
	b.grande = grande
	b.fim_x = fim_x
	b.level = level
	b.position = global_position
	level.add_child(b)
	return b


func _draw() -> void:
	if Engine.is_editor_hint():
		draw_circle(Vector2.ZERO, 24, Color(0.9, 0.96, 1.0, 0.7))
		draw_string(ThemeDB.fallback_font, Vector2(-46, -32), "bolas de neve", HORIZONTAL_ALIGNMENT_LEFT, -1, 14, Color(0.6, 0.9, 1.0))
