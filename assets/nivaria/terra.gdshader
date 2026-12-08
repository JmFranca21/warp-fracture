shader_type canvas_item;
// Miolo do terreno de Nivária. A cor de cada vértice traz: r = profundidade (0 na superfície),
// g = rocha azul da caverna, b = terra congelada (perto do piso escorregadio).
uniform sampler2D terra : repeat_enable, filter_linear_mipmap;
uniform sampler2D ruido : repeat_enable, filter_linear_mipmap;
uniform vec2 tam = vec2(500.0, 252.0);
// rocha da superfície (GL6_subsolo): substitui a terra marrom
uniform sampler2D rocha : repeat_enable, filter_linear_mipmap;
uniform vec2 tam_rocha = vec2(282.0, 282.0);
// pele de pedra facetada do gigante (GL36_pele_gigante): vértices com alfa 0
uniform sampler2D pele : repeat_enable, filter_linear_mipmap;
uniform vec2 tam_pele = vec2(512.0, 512.0);
varying vec2 w;
varying vec3 v;
varying float vp;

void vertex() {
	w = VERTEX;
	v = COLOR.rgb;
	vp = 1.0 - COLOR.a;
}

float pedra(vec2 uv) {
	return dot(textureLod(terra, uv, 0.0).rgb, vec3(0.45, 0.35, 0.3));
}

void fragment() {
	float n1 = texture(ruido, w / 1900.0).r;
	float n2 = texture(ruido, w / 640.0 + vec2(0.31, 0.77)).r;
	float n3 = texture(ruido, w / 230.0 + vec2(0.12, 0.45)).r;
	vec2 q = w + (vec2(n1, n2) - 0.5) * vec2(40.0, 24.0);
	// pedras de dois tamanhos, em bolsões; o resto é terra lisa
	float p1 = pedra(q / tam);
	float p2 = pedra(q / (tam * 2.1) + vec2(0.37, 0.21));
	float p = mix(p1, p2, smoothstep(0.44, 0.56, n1));
	float bolsao = smoothstep(0.34, 0.56, n2 * 0.6 + n3 * 0.4) * mix(1.0, 0.5, v.r);
	float camada = sin((w.y + (n2 - 0.5) * 190.0) / 27.0) * 0.5 + 0.5;
	// fora dos bolsões a terra também tem grão: o miúdo da própria textura e um ruído fino
	float grao = texture(ruido, w / 55.0 + vec2(0.63, 0.18)).r - 0.5;
	float liso = 0.27 + (n3 - 0.5) * 0.22 + (n2 - 0.5) * 0.2 + camada * 0.05 + (p1 - 0.13) * 1.3 + grao * 0.16;
	float t = clamp(mix(liso, p * 3.9 - 0.16, bolsao), 0.0, 1.0);
	vec3 marrom = texture(rocha, q / tam_rocha).rgb * mix(0.8, 1.15, t);
	vec3 azul = mix(vec3(0.020, 0.060, 0.135), vec3(0.17, 0.40, 0.62), t);
	vec3 gelada = mix(vec3(0.025, 0.110, 0.220), vec3(0.30, 0.68, 0.95), t);
	float g = smoothstep(0.0, 1.0, clamp(v.b + (n2 - 0.5) * 0.45 * smoothstep(0.0, 0.25, v.b), 0.0, 1.0));
	vec3 c = mix(mix(marrom, azul, smoothstep(0.0, 1.0, v.g)), gelada, g);
	float sombra = mix(1.75, 0.3, pow(v.r, 0.5));
	// gigante: facetas da pele, sem pedrinhas; escurece devagar para dentro do corpo
	vec3 pedra_g = texture(pele, (w + (vec2(n1, n2) - 0.5) * 18.0) / tam_pele).rgb;
	pedra_g = mix(pedra_g, pedra_g * vec3(0.55, 0.75, 1.1), smoothstep(0.0, 1.0, v.g) * 0.5);
	c = mix(c * sombra, pedra_g * mix(1.05, 0.2, pow(v.r, 0.5)), smoothstep(0.3, 0.7, vp + (n2 - 0.5) * 0.7 * (1.0 - step(0.999, vp))));
	COLOR = vec4(c, 1.0);
}
