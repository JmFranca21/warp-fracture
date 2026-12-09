@tool
class_name NivRocha
extends RefCounted
## Rocha facetada da Caverna de Cristal: transforma um polígono sólido numa malha de triângulos,
## mais clara perto da borda e escura no miolo, com veios de gelo. Só desenho; a colisão é do Nivaria.

const MIOLO := Color("081427")
const BORDA := Color("24497A")
const VEIO := Color("3F8FD0")
const PASSO := 52.0                       # distância entre as amostras do contorno
const CAMADAS := [44.0, 104.0, 190.0]     # profundidade das fileiras de facetas


## Devolve {"pts", "cols", "idx"} para RenderingServer.canvas_item_add_triangle_array.
## fora = cor da rocha do lado de fora; mistura perto das bocas (cada trecho interno é [x0, x1]).
## escuro = quanto o miolo escurece.
static func malha(poly: PackedVector2Array, fora: Color, bocas: Array, escuro := 0.45) -> Dictionary:
	var out := {"pts": PackedVector2Array(), "cols": PackedColorArray(), "idx": PackedInt32Array()}
	# miolo liso
	for i in Geometry2D.triangulate_polygon(poly):
		_vert(out, poly[i], _mistura(MIOLO, fora.darkened(escuro), poly[i].x, bocas))
	# pontos: contorno amostrado e fileiras para dentro
	var rng := RandomNumberGenerator.new()
	rng.seed = 4127
	var pts := PackedVector2Array()
	var n := poly.size()
	for i in n:
		var a := poly[i]
		var b := poly[(i + 1) % n]
		var steps := maxi(1, int(a.distance_to(b) / PASSO))
		var nrm := (b - a).normalized().orthogonal()
		if not Geometry2D.is_point_in_polygon((a + b) / 2.0 + nrm * 3.0, poly):
			nrm = -nrm
		for k in steps:
			var p := a.lerp(b, float(k) / steps)
			pts.append(p)
			for c: float in CAMADAS:
				if c > 100.0 and k % 2 == 1:
					continue
				var q := p + nrm * c * rng.randf_range(0.75, 1.25) + nrm.orthogonal() * rng.randf_range(-18, 18)
				if Geometry2D.is_point_in_polygon(q, poly) and _dist(q, poly) > c * 0.55:
					pts.append(q)
	var tri := Geometry2D.triangulate_delaunay(pts)
	for t in range(0, tri.size(), 3):
		var a := pts[tri[t]]
		var b := pts[tri[t + 1]]
		var c := pts[tri[t + 2]]
		var m := (a + b + c) / 3.0
		if not Geometry2D.is_point_in_polygon(m, poly):
			continue
		# descarta facetas que atravessam o vazio
		var ok := true
		for e: Vector2 in [(a + b) / 2.0, (b + c) / 2.0, (c + a) / 2.0]:
			if not Geometry2D.is_point_in_polygon(e.lerp(m, 0.12), poly):
				ok = false
				break
		if not ok:
			continue
		var d := clampf(_dist(m, poly) / 170.0, 0.0, 1.0)
		if d >= 1.0:
			continue
		var col := BORDA.lerp(MIOLO, pow(d, 0.6))
		col = col.lightened(rng.randf_range(0.0, 0.12) * (1.0 - d)).darkened(rng.randf_range(0.0, 0.3))
		if rng.randf() < 0.05 and d < 0.6:
			col = col.lerp(VEIO, 0.4)
		col = _mistura(col, fora.lerp(fora.darkened(escuro), d).darkened(rng.randf_range(0.0, 0.16)), m.x, bocas)
		for p: Vector2 in [a, b, c]:
			_vert(out, p, col)
	return out


## Face de montanha ao fundo: facetas de um tom só, sem colisão.
static func fundo(poly: PackedVector2Array, cor: Color) -> Dictionary:
	var out := {"pts": PackedVector2Array(), "cols": PackedColorArray(), "idx": PackedInt32Array()}
	for i in Geometry2D.triangulate_polygon(poly):
		_vert(out, poly[i], cor)
	var rng := RandomNumberGenerator.new()
	rng.seed = 808
	var r := Rect2(poly[0], Vector2.ZERO)
	for p in poly:
		r = r.expand(p)
	var pts := poly.duplicate()
	var y := r.position.y
	while y < r.end.y:
		var x := r.position.x
		while x < r.end.x:
			var q := Vector2(x + rng.randf_range(-55, 55), y + rng.randf_range(-45, 45))
			if Geometry2D.is_point_in_polygon(q, poly):
				pts.append(q)
			x += 105.0
		y += 90.0
	var tri := Geometry2D.triangulate_delaunay(pts)
	for t in range(0, tri.size(), 3):
		var a := pts[tri[t]]
		var b := pts[tri[t + 1]]
		var c := pts[tri[t + 2]]
		var m := (a + b + c) / 3.0
		var ok := Geometry2D.is_point_in_polygon(m, poly)
		for e: Vector2 in [(a + b) / 2.0, (b + c) / 2.0, (c + a) / 2.0]:
			ok = ok and Geometry2D.is_point_in_polygon(e.lerp(m, 0.12), poly)
		if ok:
			var col := cor.lightened(rng.randf_range(0.0, 0.1)).darkened(rng.randf_range(0.0, 0.25))
			if rng.randf() < 0.07:
				col = col.lerp(VEIO, 0.45)
			for p: Vector2 in [a, b, c]:
				_vert(out, p, col)
	return out


static func _vert(out: Dictionary, p: Vector2, c: Color) -> void:
	out["idx"].append(out["pts"].size())
	out["pts"].append(p)
	out["cols"].append(c)


static func _mistura(interna: Color, fora: Color, x: float, bocas: Array) -> Color:
	return fora.lerp(interna, dentro(x, bocas))


## 0 do lado de fora, 1 bem dentro de um dos trechos internos.
static func dentro(x: float, bocas: Array) -> float:
	var w := 0.0
	for b: Vector2 in bocas:
		w = maxf(w, clampf(minf(x - b.x, b.y - x) / 500.0, 0.0, 1.0))
	return smoothstep(0.0, 1.0, w)


static func _dist(p: Vector2, poly: PackedVector2Array) -> float:
	var best := INF
	var n := poly.size()
	for i in n:
		best = minf(best, p.distance_squared_to(Geometry2D.get_closest_point_to_segment(p, poly[i], poly[(i + 1) % n])))
	return sqrt(best)
