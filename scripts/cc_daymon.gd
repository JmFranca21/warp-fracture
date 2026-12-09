class_name CcDaymon
extends Node2D
## Daymon nas ações de cena da Câmara (CC60): uma folha de 4 × 2 células de 384 × 512 px (importada a 0,5), com o
## apoio de autoria em (192, 472) nos pés, desenhada a 0,2275× no lugar do Daymon. Enquanto toca, o rig do jogador
## some; no fim ele volta (ou a pose final fica, se "fica" for verdadeiro, até alguém chamar soltar()).
##   CcDaymon.tocar(player, "CC60_instalar", [100, 85, ...], func(q): ..., func(): ...)
## Tempos por quadro das entregas: instalar, alavanca, agarrado, mao e monitor.

const MS := {
	"CC60_instalar": [100, 85, 85, 85, 85, 145, 85, 120],
	"CC60_alavanca": [100, 95, 150, 110, 120, 240],
	"CC60_agarrado": [90, 85, 160, 210],
	"CC60_mao": [100, 100, 100, 100, 115, 170],
	"CC60_monitor": [180, 125, 170, 380],
}
const APOIO := Vector2(192, 472)
const K := 0.2275

signal quadro(q: int)
signal acabou

var player: Player
var folha := ""
var tempos: Array = []
var q := 0
var t := 0.0
var fica := false
var dir := 1


static func tocar(p: Player, nome: String, ao_quadro := Callable(), ao_fim := Callable(), ficar := false) -> CcDaymon:
	var d := CcDaymon.new()
	d.player = p
	d.folha = nome
	d.tempos = MS[nome]
	d.fica = ficar
	d.dir = p.facing
	d.global_position = p.global_position
	d.z_index = 5
	if ao_quadro.is_valid():
		d.quadro.connect(ao_quadro)
	if ao_fim.is_valid():
		d.acabou.connect(ao_fim)
	p.get_parent().add_child(d)
	if p.rig != null:
		p.rig.visible = false
	d.quadro.emit(0)
	return d


func _process(dt: float) -> void:
	t += dt * 1000.0
	while q < tempos.size() - 1 and t >= float(tempos[q]):
		t -= float(tempos[q])
		q += 1
		quadro.emit(q)
	if q >= tempos.size() - 1 and t >= float(tempos[q]):
		if not fica:
			soltar()
			return
		if t < 99999.0:
			t = 99999.0
			acabou.emit()
	queue_redraw()


func soltar() -> void:
	if is_queued_for_deletion():
		return
	if player != null and is_instance_valid(player) and player.rig != null:
		player.rig.visible = true
	if not fica or t < 99999.0:
		acabou.emit()
	queue_free()


func _draw() -> void:
	draw_set_transform(Vector2.ZERO, 0.0, Vector2(dir, 1))
	UmArt.draw_cell(self, folha, q, 384, 512, 4, Rect2(-APOIO * K, Vector2(384, 512) * K))
