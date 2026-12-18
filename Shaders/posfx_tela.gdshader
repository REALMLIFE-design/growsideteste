shader_type canvas_item;

// Fatia 1232: pos-processo barato da vila — vinheta suave + grao de filme
// leve (esconde o banding do ceu). Mobile-safe: 1 pass, sem DOF/blur.

uniform float vinheta_forca : hint_range(0.0, 1.0) = 0.35;
uniform float grao_forca : hint_range(0.0, 0.1) = 0.03;

float aleatorio(vec2 c) {
	return fract(sin(dot(c, vec2(12.9898, 78.233))) * 43758.5453);
}

void fragment() {
	vec2 uv = SCREEN_UV;
	float d = distance(uv, vec2(0.5));
	float vig = smoothstep(0.55, 1.0, d) * vinheta_forca;
	vec3 col = texture(SCREEN_TEXTURE, uv).rgb;
	col *= 1.0 - vig;
	col += (aleatorio(uv + vec2(TIME)) - 0.5) * grao_forca;
	COLOR = vec4(col, 1.0);
}
