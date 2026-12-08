class_name NivBicho
extends Enemy
## Base dos inimigos de Nivária: desenho por código num nó próprio, liso em telas acima de 60 Hz.

var arte: Node2D
var antes := Vector2.ZERO
var face := -1.0
## Animação de morte (tira GL3 em assets/nivaria/gl), centrada em global_position + morte_off.
var morte := ""
var morte_off := Vector2.ZERO
var morte_sc := 0.5


func montar() -> void:
	arte = Node2D.new()
	arte.draw.connect(_desenha)
	add_child(arte)
	antes = global_position


func _process(_dt: float) -> void:
	if arte == null:
		return
	var d := global_position - antes
	arte.position = -d * (1.0 - Engine.get_physics_interpolation_fraction()) if d.length() < 40.0 else Vector2.ZERO
	arte.scale.x = face
	arte.queue_redraw()


func _desenha() -> void:
	pass


## Polígono com o clarão branco de quando leva golpe.
func poli(pts: Array, c: Color) -> void:
	arte.draw_colored_polygon(PackedVector2Array(pts), fc(c))


func ve_jogador(alcance: float) -> Player:
	var p := player()
	if p == null:
		return null
	var alvo := p.global_position + Vector2(0, -44)
	if alvo.distance_to(global_position) > alcance:
		return null
	var q := PhysicsRayQueryParameters2D.create(global_position + Vector2(0, -20), alvo, 1)
	return p if get_world_2d().direct_space_state.intersect_ray(q).is_empty() else null


func die() -> void:
	if dead:
		return
	if morte != "":
		var f := FxAnim.tira(level.fx, morte, 6, global_position + morte_off, morte_sc, 11.0)
		if f != null:
			f.scale.x *= face
			f.z_index = 2
	super.die()
