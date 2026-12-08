@tool
class_name NivGigante
extends Node2D
## Partes desenhadas do gigante de gelo da colina (só desenho; a rocha sólida são os polígonos "Gigante...").
##  rosto   – cabeça e pescoço; a posição é a soleira da boca
##  mao     – mão congelada saindo da neve, atrás do caminho; a posição é o pulso, no chão
##  costelas e coracao – dentro do peito, ao fundo; a posição é o centro da sala
##  braco   – desce pelo poço do elevador, ao fundo; a posição é o alto do poço
##  arena   – mão fechada em volta da arena; a posição é o meio da palma
## Arte do lote 3 (GL27–GL33, tools/import_gl_nivaria.py lote3).

@export_enum("rosto", "mao", "costelas", "coracao", "braco", "arena") var parte := "rosto":
	set(v):
		parte = v
		queue_redraw()

## [arte, canto de cima em relação ao nó, tamanho no jogo]
## rosto: a soleira da boca (ponta da mandíbula) fica em (50, 860) da tela de 1536×1024
## arena: o chão nevado da palma começa em (25, 762)
const ARTE := {
	"rosto": [preload("res://assets/nivaria/gl/gigante_rosto.png"), Vector2(-50, -860), Vector2(940, 1024)],
	"mao": [preload("res://assets/nivaria/gl/gigante_mao.png"), Vector2(-258, -421), Vector2(720, 481)],
	"braco": [preload("res://assets/nivaria/gl/gigante_braco.png"), Vector2(-235, 30), Vector2(550, 1230)],
	"arena": [preload("res://assets/nivaria/gl/gigante_arena.png"), Vector2(-751, -762), Vector2(1536, 1024)],
	"costelas": [preload("res://assets/nivaria/gl/gigante_peito.png"), Vector2(-635, -511), Vector2(1250, 833)],
}
const CORACAO := preload("res://assets/nivaria/gl/gigante_coracao.png")
const CORACAO_TAM := Vector2(250, 284)

var glow: Sprite2D
var t := 0.0


func _ready() -> void:
	z_index = {"rosto": 0, "mao": -3, "costelas": -13, "coracao": -12, "braco": -13, "arena": 0}[parte]
	if parte == "coracao" and not Engine.is_editor_hint():
		glow = Art.glow(Color(0.35, 0.8, 1.0, 0.5), 420)
		add_child(glow)


func _process(dt: float) -> void:
	if glow == null:
		return
	# um batimento lento, quase parado
	t += dt
	var b := pow(maxf(0.0, sin(t * 1.3)), 6.0)
	glow.modulate.a = 0.35 + 0.4 * b
	queue_redraw()


## Faz parte da rocha: quem desenha é o Nivaria, entre a terra e a neve.
func na_rocha() -> bool:
	return parte == "rosto" or parte == "arena"


func pinta(ci: CanvasItem, em: Vector2) -> void:
	var a: Array = ARTE[parte]
	ci.draw_texture_rect(a[0], Rect2(em + a[1], a[2]), false)


func _draw() -> void:
	match parte:
		"mao", "braco", "costelas":
			pinta(self, Vector2.ZERO)
		"coracao":
			_coracao()


func _coracao() -> void:
	# bate devagar: cresce um pouco junto com o brilho
	var b := pow(maxf(0.0, sin(t * 1.3)), 6.0)
	var tam := CORACAO_TAM * (1.0 + 0.04 * b)
	draw_texture_rect(CORACAO, Rect2(-tam / 2.0 + Vector2(0, -10), tam), false)
