@tool
class_name NivGigante
extends Node2D
## Partes desenhadas do gigante de gelo da colina (só desenho; a rocha sólida são os polígonos "Gigante...").
##  rosto   – cabeça e pescoço; a posição é a soleira da boca
##  mao     – mão congelada saindo da neve, atrás do caminho; a posição é o pulso, no chão
##  cranio e cerebro – dentro da cabeça, ao fundo; a posição é o centro da sala
##  braco   – desce pelo poço do elevador, ao fundo; a posição é o alto do poço
##  arena   – mão fechada em volta da arena; a posição é o meio da palma
## Arte do lote 3 (GL27–GL33, tools/import_gl_nivaria.py lote3).

@export_enum("rosto", "mao", "cranio", "cerebro", "braco", "arena") var parte := "rosto":
	set(v):
		parte = v
		queue_redraw()

## [arte, canto de cima em relação ao nó, tamanho no jogo]
## rosto: GL38 encaixado por tools/encaixa_cabeca.py (escala 0,85; corta o chão, a garganta e a sala)
## arena: o chão nevado da palma começa em (25, 762)
const ARTE := {
	"rosto": [preload("res://assets/nivaria/gl/gigante_rosto.png"), Vector2(-209, -800), Vector2(1306, 870)],
	"mao": [preload("res://assets/nivaria/gl/gigante_mao.png"), Vector2(-258, -421), Vector2(720, 481)],
	"braco": [preload("res://assets/nivaria/gl/gigante_braco.png"), Vector2(-145, 20), Vector2(370, 828)],
	"arena": [preload("res://assets/nivaria/gl/gigante_arena.png"), Vector2(-751, -762), Vector2(1536, 1024)],
	"cranio": [preload("res://assets/nivaria/gl/gigante_cranio.png"), Vector2(-635, -511), Vector2(1250, 833)],
}
const CEREBRO := preload("res://assets/nivaria/gl/gigante_cerebro.png")   # GL39
const CEREBRO_TAM := Vector2(300, 312)

var glow: Sprite2D
var t := 0.0


func _ready() -> void:
	z_index = {"rosto": 0, "mao": -3, "cranio": -13, "cerebro": -12, "braco": -13, "arena": 0}[parte]
	if parte == "cerebro" and not Engine.is_editor_hint():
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
	# o braço fica bem ao fundo do poço: mais escuro, para não brigar com o caminho
	var cor := Color(0.62, 0.68, 0.82) if parte == "braco" else Color.WHITE
	ci.draw_texture_rect(a[0], Rect2(em + a[1], a[2]), false, cor)


func _draw() -> void:
	match parte:
		"mao", "braco", "cranio":
			pinta(self, Vector2.ZERO)
		"cerebro":
			_cerebro()


func _cerebro() -> void:
	# pulsa devagar: cresce um pouco junto com o brilho
	var b := pow(maxf(0.0, sin(t * 1.3)), 6.0)
	var tam := CEREBRO_TAM * (1.0 + 0.04 * b)
	draw_texture_rect(CEREBRO, Rect2(-tam / 2.0 + Vector2(0, -10), tam), false)
