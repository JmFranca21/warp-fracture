class_name UmDestroco
extends AnimatableBody2D
## Destroço do Instante (Umbra): pedaço do Hélix parado no ar que anda pela trajetória da explosão quando o
## tempo da sala muda (p0 com t = 0, perto da máquina; p1 com t = 1, lançado). É plataforma (camada 1, também
## faz sombra no clarão) e leva quem está em cima. Arte: atlas UM61 (topo jogável em y = 32, a 0,25×).

@export var tipo := "laje"            # bancada, parede, monitor, tubo, porta, laje
@export var p0 := Vector2.ZERO        # canto de cima à esquerda com t = 0
@export var p1 := Vector2.ZERO        # com t = 1
@export var rect_size := Vector2(120, 26)
@export var giro := 0.0               # quanto gira (rad) entre t = 0 e t = 1 (só no desenho)
@export var t := 1.0
var _vel := 0.0
@export var sala_id := ""          # cena: a sala do Instante que move este destroço


func _ready() -> void:
	collision_layer = 1
	collision_mask = 0
	sync_to_physics = true
	var cs := CollisionShape2D.new()
	var r := RectangleShape2D.new()
	r.size = rect_size
	cs.shape = r
	cs.position = rect_size / 2.0
	add_child(cs)
	position = p0.lerp(p1, t)
	z_index = 1


func set_t(v: float) -> void:
	_vel = absf(v - t)
	t = v
	position = p0.lerp(p1, t)
	queue_redraw()


const PECA := {"bancada": Vector2(0, 0), "parede": Vector2(1, 0), "monitor": Vector2(2, 0),
	"tubo": Vector2(0, 2), "porta": Vector2(1, 2), "laje": Vector2(2, 2)}
## Largura da linha de apoio de cada peça na UM61, em px do jogo (a 0,25×). A arte é reduzida ou ampliada
## (sempre por igual) para essa linha ter a largura da colisão: dá para pisar em tudo o que se vê.
const CONTATO := {"bancada": 160.0, "parede": 155.0, "monitor": 108.0, "tubo": 90.0, "porta": 165.0, "laje": 300.0}


func _draw() -> void:
	var andando := _vel > 0.0001
	var c: Vector2 = PECA.get(tipo, Vector2(2, 2))
	var idx := int(c.x) + int(c.y + (1 if andando else 0)) * 3
	var e := clampf(rect_size.x / float(CONTATO.get(tipo, 160.0)), 0.3, 1.6)
	var meio := Vector2(rect_size.x / 2.0, 0)
	# rastro (0, 1.280): eixo em y 160, girado pela trajetória, atrás da peça
	var d := (p1 - p0).normalized()
	if d != Vector2.ZERO and t > 0.02:
		draw_set_transform(meio + Vector2(0, 40.0 * e) - d * 60.0 * e, d.angle(), Vector2.ONE * e)
		UmArt.draw_cell(self, "UM61_destrocos", 12, 1280, 320, 3, Rect2(-160, -40, 320, 80), Color(1, 1, 1, 0.8 if andando else 0.45))
		draw_set_transform(Vector2.ZERO, 0.0, Vector2.ONE)
	# a linha de apoio (640, 32) da célula cai no topo da colisão
	UmArt.draw_cell(self, "UM61_destrocos", idx, 1280, 320, 3, Rect2(meio - Vector2(160, 8) * e, Vector2(320, 80) * e))
