class_name LevelData
extends RefCounted
## Onde estão as fases. O Laboratório, Verdâmia, o Deserto, Umbra e a Câmara Central são cenas (scenes/fases/);
## Nivária é descrita em Nivaria.layout(). Deserto, Umbra e Câmara também têm a montagem pelo código (layout()),
## que gera as cenas (tools/gerar_cena_deserto.gd e tools/gerar_cenas_finais.gd). Coordenadas em pixels; y cresce para baixo; a origem dos personagens fica nos pés.


## Fases em cena: o Laboratório e Verdâmia são editados no Godot (scenes/fases/). O dicionário de cada uma é lido
## da própria cena (Level.descrever) e guardado na primeira leitura.
const CENAS := {"lab": "res://scenes/fases/lab.tscn", "verdamia": "res://scenes/fases/verdamia.tscn",
	"deserto": "res://scenes/fases/deserto.tscn", "umbra": "res://scenes/fases/umbra.tscn",
	"camara": "res://scenes/fases/camara.tscn"}
const DE_CODIGO := ["deserto", "umbra", "camara"]     # fases que ainda sabem se montar pelo código (sem_cena)
static var sem_cena := false      # ferramentas de conferência: força a montagem antiga pelo código
static var _cache := {}


static func get_level(id: String) -> Dictionary:
	if id == "deserto" and (sem_cena or not ResourceLoader.exists(CENAS["deserto"])):
		return Desert.layout()
	if id == "nivaria":
		return Nivaria.layout()
	if id == "umbra" and (sem_cena or not ResourceLoader.exists(CENAS["umbra"])):
		return Umbra.layout()
	if id == "camara" and (sem_cena or not ResourceLoader.exists(CENAS["camara"])):
		return Camara.layout()
	var path := scene_path(id)
	if path == "":
		path = CENAS["lab"]
	if not _cache.has(path):
		var lv: Level = load(path).instantiate()
		_cache[path] = lv.descrever()
		lv.free()
	return (_cache[path] as Dictionary).duplicate(true)


## Caminho da cena da fase, ou "" se ela é montada pelo código.
static func scene_path(id: String) -> String:
	if id in DE_CODIGO and (sem_cena or not ResourceLoader.exists(CENAS[id])):
		return ""
	return CENAS.get(id, "")


