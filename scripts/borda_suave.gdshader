shader_type canvas_item;
// Some as bordas de uma pintura opaca de fundo (UM53, UM54) para ela não terminar num retângulo.
uniform float borda_x = 0.12;
uniform float borda_y = 0.2;

void fragment() {
	vec4 c = texture(TEXTURE, UV);
	float fx = smoothstep(0.0, borda_x, UV.x) * smoothstep(0.0, borda_x, 1.0 - UV.x);
	float fy = smoothstep(0.0, borda_y, UV.y) * smoothstep(0.0, borda_y, 1.0 - UV.y);
	COLOR = vec4(c.rgb, c.a * fx * fy) * COLOR;
}
