class_name MainMenu
extends Control
## Tela inicial: Continuar / Novo jogo / Opções / Sair (teclado, controle e mouse).

signal chosen(action: String)

const LOGO := preload("res://assets/ui/logo_warp_fracture.png")
const LOGO_BRILHO := preload("res://assets/ui/logo_warp_fracture_brilho.png")

var main
var t := 0.0
var stars: Array = []
var screen := "main"        # main | options | confirm
var list := MenuList.new()
var summary := ""


func _ready() -> void:
	set_anchors_preset(Control.PRESET_FULL_RECT)
	mouse_filter = Control.MOUSE_FILTER_IGNORE
	var rng := RandomNumberGenerator.new()
	rng.seed = 33
	for i in 160:
		stars.append([Vector2(rng.randf(), rng.randf()), rng.randf_range(0.6, 2.2), rng.randf() * 6.0])
	refresh()


func refresh() -> void:
	screen = "main"
	summary = SaveGame.summary()
	var items: Array = []
	if SaveGame.exists():
		items.append({"id": "continue", "label": "Continuar"})
	items.append({"id": "new", "label": "Novo jogo"})
	items.append({"id": "preview_umbra", "label": "Prévia: Umbra"})
	items.append({"id": "preview_camara", "label": "Prévia: Câmara Central"})
	items.append({"id": "options", "label": "Opções"})
	items.append({"id": "quit", "label": "Sair"})
	list.set_items(items)
	list.sel = 0
	list.font_size = 26
	list.spacing = 46.0 if items.size() <= 4 else (40.0 if items.size() <= 5 else 34.0)
	if items.size() > 5:
		list.font_size = 23


func handle(event: InputEvent) -> void:
	var id := list.handle(event)
	if id == "" and screen != "main" and (event.is_action_pressed("pause")):
		id = "back"
	match screen:
		"main":
			match id:
				"continue":
					chosen.emit("continue")
				"new":
					if SaveGame.exists():
						screen = "confirm"
						list.set_items([{"id": "yes", "label": "Sim, apagar e começar"}, {"id": "back", "label": "Não, voltar"}])
						list.sel = 1
					else:
						chosen.emit("new")
				"options":
					screen = "options"
					list.set_items(MenuList.options_items())
					list.sel = 0
					list.font_size = 24
				"preview_umbra":
					chosen.emit("preview_umbra")
				"preview_camara":
					chosen.emit("preview_camara")
				"quit":
					chosen.emit("quit")
		"options":
			if id == "back":
				Settings.save_cfg()
				refresh()
		"confirm":
			if id == "yes":
				chosen.emit("new")
			elif id == "back":
				refresh()


func _process(dt: float) -> void:
	t += dt
	if visible:
		queue_redraw()


func _draw() -> void:
	var sz := get_viewport_rect().size
	draw_rect(Rect2(Vector2.ZERO, sz), Color("04060c"))
	for i in 6:
		draw_rect(Rect2(0, sz.y * (0.5 + i * 0.1), sz.x, sz.y * 0.1), Color(0.05, 0.08, 0.14, 0.12 * i))
	for s in stars:
		var p: Vector2 = s[0] * sz
		var a := 0.35 + 0.35 * sin(t * 1.5 + float(s[2]))
		draw_circle(p, float(s[1]), Color(0.8, 0.9, 1.0, a))
	# logo (stencil branco, tratada por tools/tratar_logo.py): escala uniforme, flutua de leve, halo ciano pulsando
	var lh := minf(sz.y * 0.45, 320.0)
	var ls := LOGO.get_size() * (lh / LOGO.get_size().y)
	var lp := Vector2(sz.x / 2.0, sz.y * 0.30 + 3.0 * sin(t * 1.2)) - ls / 2.0
	draw_texture_rect(LOGO_BRILHO, Rect2(lp, ls), false, Color(1, 1, 1, 0.55 + 0.25 * sin(t * 2.0)))
	draw_texture_rect(LOGO, Rect2(lp, ls), false)
	var ly := sz.y * 0.66
	if screen == "options":
		Art.text(self, Vector2(0, ly - 30), "OPÇÕES", 22, Color(0.8, 0.88, 0.95), HORIZONTAL_ALIGNMENT_CENTER, sz.x)
		list.draw(self, sz.x / 2.0, ly + 10, 520.0, t)
	elif screen == "confirm":
		Art.text(self, Vector2(0, ly - 20), "Começar um novo jogo apaga o progresso salvo.", 20, Color(1.0, 0.8, 0.7), HORIZONTAL_ALIGNMENT_CENTER, sz.x)
		list.draw(self, sz.x / 2.0, ly + 30, 420.0, t)
	else:
		list.draw(self, sz.x / 2.0, ly, 360.0, t)
		if summary != "" and list.items.size() > 0 and list.items[list.sel]["id"] == "continue":
			Art.text(self, Vector2(0, sz.y - 58), summary, 16, Color(0.6, 0.75, 0.85), HORIZONTAL_ALIGNMENT_CENTER, sz.x)
	Art.text(self, Vector2(0, sz.y - 26), "W/S ou mouse para escolher · ENTER confirma · ESC volta", 14, Color(0.55, 0.62, 0.72), HORIZONTAL_ALIGNMENT_CENTER, sz.x)
	Art.text(self, Vector2(sz.x - 200, 30), "Protótipo v0.8", 14, Color(0.5, 0.58, 0.68), HORIZONTAL_ALIGNMENT_RIGHT, 180)
