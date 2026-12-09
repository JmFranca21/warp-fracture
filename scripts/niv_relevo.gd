@tool
class_name NivRelevo
extends RefCounted
## Dá forma natural ao terreno de Nivária. Os polígonos da cena são simples, com poucos pontos; aqui eles são
## juntados, ganham cantos arredondados e paredes, tetos e chãos longos ficam irregulares. O desenho e a colisão
## usam o mesmo resultado. Beiradas de pulo mudam só alguns px, e perto de objetos o chão fica no lugar.

const PASSO := 36.0


## Junta polígonos que se encostam, para não sobrar emenda. Uniões que criariam um buraco ficam separadas.
static func unir(polys: Array) -> Array:
	var out := polys.duplicate()
	var i := 0
	while i < out.size():
		var j := i + 1
		while j < out.size():
			var u := []
			for p: PackedVector2Array in Geometry2D.merge_polygons(out[i], out[j]):
				if not Geometry2D.is_polygon_clockwise(p) or _area(p) > 300.0:
					u.append(p)
			if u.size() == 1:
				out[i] = u[0]
				out.remove_at(j)
				j = i + 1
			else:
				j += 1
		i += 1
	return out


static func _area(p: PackedVector2Array) -> float:
	var s := 0.0
	for i in p.size():
		s += p[i].cross(p[(i + 1) % p.size()])
	return absf(s) / 2.0


## outros = polígonos vizinhos (o trecho encostado neles não muda); objetos = pontos onde o chão fica no lugar.
static func natural(bruto: PackedVector2Array, outros: Array, objetos: Array) -> PackedVector2Array:
	var poly := PackedVector2Array()
	for p in bruto:
		if poly.is_empty() or p.distance_to(poly[poly.size() - 1]) > 4.0:
			poly.append(p)
	var n := poly.size()
	if n < 4:
		return bruto
	var ruido := FastNoiseLite.new()
	ruido.seed = 77
	ruido.frequency = 0.0055
	ruido.fractal_octaves = 2
	# para que lado fica o vazio
	var m0 := (poly[0] + poly[1]) / 2.0
	var lado := 1.0
	if Geometry2D.is_point_in_polygon(m0 + (poly[1] - poly[0]).normalized().orthogonal() * 2.0, poly):
		lado = -1.0
	var fora := PackedVector2Array()
	var preso := []
	for i in n:
		var a := poly[i]
		var b := poly[(i + 1) % n]
		var o := (b - a).normalized().orthogonal() * lado
		fora.append(o)
		var k := false
		for t: float in [0.1, 0.5, 0.9]:
			for q: PackedVector2Array in outros:
				k = k or Geometry2D.is_point_in_polygon(a.lerp(b, t) + o * 5.0, q)
		preso.append(k)
	# quanto cada canto é arredondado
	var raio := PackedFloat32Array()
	for i in n:
		var h := (i + n - 1) % n
		if preso[h] or preso[i]:
			raio.append(0.0)
			continue
		var curto := minf(poly[h].distance_to(poly[i]), poly[i].distance_to(poly[(i + 1) % n]))
		var chao := int(fora[h].y < -0.6) + int(fora[i].y < -0.6)
		var convexo := (poly[i] - poly[h]).dot(fora[i]) > 0.0
		if chao == 2:
			raio.append(minf(110.0, curto * 0.46))
		elif chao == 1:
			raio.append(minf(14.0 if convexo else 0.0, curto * 0.4))
		else:
			raio.append(minf(90.0, curto * 0.45))
	var out := PackedVector2Array()
	for i in n:
		var a := poly[i]
		var b := poly[(i + 1) % n]
		var l := a.distance_to(b)
		var d := (b - a) / l
		# canto
		var r := raio[i]
		if r < 2.0:
			out.append(a)
		else:
			var e := (a - poly[(i + n - 1) % n]).normalized()
			var passos := clampi(int(r / 12.0) + 2, 3, 8)
			for k in passos + 1:
				var t := float(k) / passos
				out.append((a - e * r).lerp(a, t).lerp(a.lerp(a + d * r, t), t))
		# trecho reto até o próximo canto
		var ini := r
		var fim := l - raio[(i + 1) % n]
		var reto := fim - ini
		if preso[i] or reto < PASSO * 1.6:
			continue
		var amp := 0.0
		var o := fora[i]
		if o.y < -0.6:
			amp = minf(13.0, l * 0.03)
		elif o.y > 0.45:
			amp = minf(34.0, l * 0.09)
		else:
			amp = minf(15.0, l * 0.07)
		var ns := int(reto / PASSO)
		for k in range(1, ns):
			var t := float(k) / ns
			var p := a + d * (ini + reto * t)
			var v := ruido.get_noise_2dv(p) * 1.8 * amp * minf(1.0, sin(PI * t) * 1.6)
			if o.y < -0.6:
				for q: Vector2 in objetos:
					if absf(q.y - p.y) < 150.0:
						v *= smoothstep(50.0, 210.0, absf(q.x - p.x))
				if absf(v) < 3.0:      # perto dos objetos o chão fica exatamente no lugar
					v = 0.0
			out.append(p + o * v)
	return _limpar(out)


## Tira os pontos que quase não mudam a linha: menos faces para a física e para o desenho.
static func _limpar(poly: PackedVector2Array) -> PackedVector2Array:
	const TOL := 0.3
	var out := PackedVector2Array([poly[0]])
	var i := 0
	while i < poly.size() - 1:
		var j := i + 1
		while j + 1 < poly.size() and j - i < 14:
			var ok := true
			for k in range(i + 1, j + 1):
				ok = ok and poly[k].distance_to(Geometry2D.get_closest_point_to_segment(poly[k], poly[i], poly[j + 1])) < TOL
			if not ok:
				break
			j += 1
		out.append(poly[j])
		i = j
	# rampa de menos de ~1 grau vira chão plano: nela a física do Godot trava o corpo de base reta do Yeti
	for k in range(1, out.size()):
		var d := out[k] - out[k - 1]
		if absf(d.y) < absf(d.x) * 0.02:
			out[k] = Vector2(out[k].x, out[k - 1].y)
	return out


## Grade para achar depressa a distância até a superfície. arestas = [{a, b}].
static func grade(arestas: Array, lado: float) -> Dictionary:
	var g := {}
	for e in arestas:
		var m: Vector2i = Vector2i(((e["a"] + e["b"]) / 2.0 / lado).floor())
		if not g.has(m):
			g[m] = []
		g[m].append(e)
	return g


static func distancia(p: Vector2, g: Dictionary, lado: float, maximo: float) -> float:
	var best := maximo * maximo
	var c := Vector2i((p / lado).floor())
	var n := ceili(maximo / lado)
	for k in n + 1:      # de dentro para fora, até nada mais longe poder ganhar
		if k > 1 and best < (k - 1.5) * (k - 1.5) * lado * lado:
			break
		for y in range(-k, k + 1):
			for x in range(-k, k + 1, 1 if absi(y) == k else maxi(1, 2 * k)):
				for e in g.get(c + Vector2i(x, y), []):
					best = minf(best, p.distance_squared_to(Geometry2D.get_closest_point_to_segment(p, e["a"], e["b"])))
	return sqrt(best)
