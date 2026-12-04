extends SceneTree
## Gera scenes/fases/umbra.tscn e scenes/fases/camara.tscn a partir da montagem em código (Umbra.layout() e
## Camara.layout() + Level._build + _montar), fora da árvore: o que cada nó cria no próprio _ready (sprites,
## brilhos, sons) não vai para a cena e é recriado quando o jogo carrega. Depois dela, a cena é a fonte:
## rodar de novo APAGA o que foi editado no Godot.
## uso: godot --headless --audio-driver Dummy --path . --script res://tools/gerar_cenas_finais.gd [-- fase=umbra|camara]

const NOMES := {
	"Sign": "Placa", "Checkpoint": "Checkpoint", "Rift": "FendaDeChegada", "Pickup": "Item", "GrappleHook": "Gancho",
	"Bench": "Banco", "Terminal": "Terminal", "Hazard": "Perigo", "UmFarol": "Farol",
}

var game
var cont := {}


class JogoNovo extends Node:
	var collected := {}
	var terminals := {}
	var boss_done := {}
	var frags := {}
	var events := {}
	var modules := {}
	var installed := {}


func _initialize() -> void:
	_run.call_deferred()


func _cls(n: Node) -> String:
	var sc: Script = n.get_script()
	return sc.get_global_name() if sc != null else n.get_class()


func _conta(prefixo: String) -> String:
	cont[prefixo] = int(cont.get(prefixo, 0)) + 1
	return "%s_%02d" % [prefixo, cont[prefixo]]


func _sem_nome(n: Node) -> bool:
	return String(n.name).begins_with("@") or String(n.name) == _cls(n)


func _nomear(lv: Level) -> void:
	for c in lv.get_children():
		if c == lv.objects:
			c.name = "Objetos"
		elif c == lv.entities:
			c.name = "Entidades"
		elif c == lv.fx:
			c.name = "Efeitos"
		elif c is CanvasLayer:
			c.name = "Ceu"
			if c.get_child_count() > 0:
				c.get_child(0).name = "Gradiente"
		elif c is Umbra:
			c.name = "Umbra"
		elif c is Camara:
			c.name = "Camara"
		elif c is StaticBody2D and c.get_script() == null and not String(c.name).begins_with("Beiral"):
			c.name = _conta("Solido")
			c.get_child(0).name = "Colisao"
			(c.get_child(0) as CollisionShape2D).debug_color = Color(0.3, 0.85, 1.0, 0.12)
		elif _sem_nome(c):
			c.name = _conta(NOMES.get(_cls(c), _cls(c)))
	for parent in [lv.objects, lv.entities]:
		for c in parent.get_children():
			if c is Pickup and c.pid != "":
				c.name = "Item_" + c.pid
			elif _sem_nome(c):
				c.name = _conta(NOMES.get(_cls(c), _cls(c)))


func _dono(n: Node, owner_node: Node) -> void:
	for c in n.get_children():
		c.owner = owner_node
		_dono(c, owner_node)


func _gerar(id: String) -> void:
	cont.clear()
	var d: Dictionary = Umbra.layout() if id == "umbra" else Camara.layout()
	var lv := Level.new()
	lv.main = game
	lv.id = id
	lv.data = d
	lv._build()                      # fora da árvore: nenhum _ready dos filhos roda
	if id == "umbra":
		var um: Umbra = lv.umbra
		um.main = game
		um.cfg = d["umbra"]
		um._montar()
		# na cena, os dados guardam só o que não virou nó: Correntes, Coração, falas da IRIS e salas seguras
		um.cfg = {"correntes": d["umbra"].get("correntes", []), "coracao": d["umbra"]["coracao"],
			"falas": d["umbra"].get("falas", []), "seguras": d["umbra"].get("seguras", [])}
		um.montada = true
	else:
		var cm: Camara = lv.camara
		cm.main = game
		cm.cfg = d["camara"]
		cm._montar()
		cm.montada = true
		for c in cm.get_children():          # texturas das luzes: geradas no _ligar, não guardadas
			if c is PointLight2D:
				c.texture = null
	for i in 3:                      # inimigos e o Eco entram adiados (call_deferred)
		await process_frame
	lv.name = "Umbra" if id == "umbra" else "CamaraCentral"
	lv.montada = true
	lv.nome = d["name"]
	lv.subtitulo = d["sub"]
	lv.tema = d["theme"]
	lv.forma = d["form"]
	lv.limites = d["bounds"]
	lv.kill_y = d["kill_y"]
	lv.salas = d.get("rooms", [])
	_nomear(lv)
	var marc := Node2D.new()
	marc.name = "Marcadores"
	lv.add_child(marc)
	var ini := Marker2D.new()
	ini.name = "Inicio"
	ini.position = d["spawn"]
	marc.add_child(ini)
	if d.has("return_rift"):
		var fr := Marker2D.new()
		fr.name = "FendaDeRetorno"
		fr.position = d["return_rift"]
		marc.add_child(fr)
	var pv: Node2D = load("res://scripts/previa_editor.gd").new()
	pv.name = "PreviaEditor"
	marc.add_child(pv)
	_dono(lv, lv)
	var ps := PackedScene.new()
	var err := ps.pack(lv)
	assert(err == OK, "pack: %d" % err)
	var destino: String = LevelData.CENAS[id]
	err = ResourceSaver.save(ps, destino)
	assert(err == OK, "save: %d" % err)
	var n := 0
	var pilha := [lv]
	while not pilha.is_empty():
		var x: Node = pilha.pop_back()
		n += 1
		pilha.append_array(x.get_children())
	print("%s: %d nós -> %s" % [id, n, destino])
	lv.free()


func _run() -> void:
	game = JogoNovo.new()
	root.add_child(game)
	var fases := ["umbra", "camara"]
	for a in OS.get_cmdline_user_args():
		if a.begins_with("fase="):
			fases = [a.substr(5)]
	for f in fases:
		await _gerar(f)
	quit(0)
