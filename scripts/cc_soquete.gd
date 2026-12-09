class_name CcSoquete
extends Interactable
## Soquete da Máquina de Dobra na Câmara Central (roteiro 7.2): o jogador encaixa um fragmento em cada um (E).
## Cada soquete acende com a cor do universo e soma um instrumento ao tema. Desenho provisório até a CC52.

var camara
@export var idx := 0
var universo := ""          # "" = vazio; senão, o fragmento encaixado
var acende := 0.0


func _setup() -> void:
	size = Vector2(90, 110)
	z_index = 1
	prompt = "[E] Encaixar um fragmento"


func encaixar(u: String, animado: bool) -> void:
	universo = u
	prompt = ""
	refresh_prompt()
	acende = 1.0 if not animado else 0.0


func interact() -> void:
	if universo != "" or camara == null:
		return
	camara.instalar(self)


func _process(dt: float) -> void:
	super._process(dt)
	if universo != "":
		acende = minf(1.0, acende + dt * 1.5)


func _draw() -> void:
	var cor: Color = Camara.COR.get(universo, Color(0.5, 0.6, 0.7))
	# pedestal de aço do Hélix com o encaixe em losango
	draw_colored_polygon(PackedVector2Array([Vector2(-30, 0), Vector2(-22, -40), Vector2(22, -40), Vector2(30, 0)]), Color("1e2a3a"))
	draw_rect(Rect2(-24, -46, 48, 8), Color("2c3e55"))
	draw_line(Vector2(-22, -40), Vector2(22, -40), Color("5b6b80"), 2.0)
	var c := Vector2(0, -62)
	var losango := PackedVector2Array([c + Vector2(0, -16), c + Vector2(11, 0), c + Vector2(0, 16), c + Vector2(-11, 0)])
	if universo == "":
		var a := 0.35 + 0.25 * absf(sin(t * 3.0))
		losango.append(losango[0])
		draw_polyline(losango, Color(0.6, 0.85, 1.0, a), 2.0, true)
		return
	var k := acende
	draw_circle(c, 26.0 * k, Color(cor, 0.18 * k))
	draw_colored_polygon(losango, cor.lerp(Color.WHITE, 0.25 * (0.5 + 0.5 * sin(t * 3.0))))
	draw_line(c + Vector2(0, -16), c + Vector2(0, 16), Color(1, 1, 1, 0.6), 1.5)
	# feixe até o anel da máquina
	if camara != null:
		var alvo: Vector2 = camara.anel_ponto(idx) - global_position
		var pts := 10
		for i in pts:
			var q0 := c.lerp(alvo, float(i) / pts)
			var q1 := c.lerp(alvo, float(i + 1) / pts)
			var off := Vector2(sin(t * 7.0 + i), cos(t * 5.0 + i)) * 2.0
			draw_line(q0 + off, q1 - off, Color(cor, 0.5 * k), 2.0, true)
