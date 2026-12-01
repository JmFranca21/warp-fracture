class_name CcGolpe
extends Area2D
## Golpe de área da luta final (Câmara Central): aviso, golpe e recolher. Desenho provisório por código.
##   "raiz"    raízes da Rainha Micélia subindo do chão (Verdâmia)
##   "martelo" braço-martelo da Forja-Mãe descendo do teto (Ferrumgrado)
##   "prensa"  prensa no fim da esteira (Ferrumgrado)
##   "estaca"  estacas de gelo do Guardião subindo do chão (Nivária)
## O rect é a área de dano com o golpe todo estendido. Só machuca na fase "golpe" (is_harmful).

var rect := Rect2()
var tipo := "raiz"
var aviso := 0.5
var dura := 0.45
var recolhe := 0.3
var cor := Color(0.7, 1.0, 0.35)
var t := 0.0
var cs: CollisionShape2D
var _som := false


func _ready() -> void:
	collision_layer = 16
	collision_mask = 0
	monitoring = false
	add_to_group("enemy_attack")
	z_index = 6
	cs = CollisionShape2D.new()
	var r := RectangleShape2D.new()
	r.size = rect.size - Vector2(6, 6)
	cs.shape = r
	cs.position = rect.get_center()
	cs.disabled = true
	add_child(cs)


func is_harmful() -> bool:
	return t >= aviso and t < aviso + dura


func _physics_process(dt: float) -> void:
	t += dt
	cs.disabled = not is_harmful()
	if t >= aviso and not _som:
		_som = true
		var nome: String = {"raiz": "raiz", "martelo": "martelo", "prensa": "martelo", "estaca": "plataforma_quebra"}.get(tipo, "raiz")
		AudioMgr.sfx(nome, rect.get_center(), -5.0, 0.12)
	if t > aviso + dura + recolhe:
		queue_free()
	queue_redraw()


## Quanto do golpe está estendido (0–1).
func _ext() -> float:
	if t < aviso:
		return 0.0
	if t < aviso + 0.08:
		return (t - aviso) / 0.08
	if t < aviso + dura:
		return 1.0
	return clampf(1.0 - (t - aviso - dura) / recolhe, 0.0, 1.0)


func _draw() -> void:
	var e := _ext()
	if t < aviso:
		# aviso: faixa pulsando onde o golpe vai cair
		var a := 0.25 + 0.25 * absf(sin(t * 18.0))
		var base := Rect2(rect.position.x, rect.end.y - 6.0, rect.size.x, 6.0)
		if tipo in ["martelo", "prensa"]:
			base = Rect2(rect.position.x, rect.position.y, rect.size.x, 6.0)
		draw_rect(base, Color(cor, a + 0.2))
		draw_rect(rect, Color(cor, a * 0.25))
		return
	match tipo:
		"raiz", "estaca":
			var h := rect.size.y * e
			var n := maxi(1, int(rect.size.x / 22.0))
			for i in n:
				var x0 := rect.position.x + rect.size.x * float(i) / n
				var x1 := rect.position.x + rect.size.x * float(i + 1) / n
				var hh := h * (0.75 + 0.25 * sin(i * 2.3))
				var c := cor.darkened(0.35) if tipo == "raiz" else cor
				draw_colored_polygon(PackedVector2Array([Vector2(x0, rect.end.y), Vector2((x0 + x1) / 2.0, rect.end.y - hh),
					Vector2(x1, rect.end.y)]), c)
				draw_line(Vector2((x0 + x1) / 2.0, rect.end.y - hh), Vector2((x0 + x1) / 2.0, rect.end.y - hh * 0.4), cor.lightened(0.4), 2.0)
		"martelo", "prensa":
			var h := rect.size.y * e
			var head := Rect2(rect.position.x, rect.position.y + h - 46.0, rect.size.x, 46.0)
			draw_rect(Rect2(rect.get_center().x - 10.0, rect.position.y - 400.0, 20.0, h - 46.0 + 400.0), Color("3a2a22"))
			draw_rect(head, Color("6b3e24"))
			draw_rect(Rect2(head.position, Vector2(head.size.x, 8)), cor)
			draw_rect(Rect2(head.position.x, head.end.y - 6.0, head.size.x, 6.0), Color("2a1a14"))
