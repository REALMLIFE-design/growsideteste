shader_type spatial;
render_mode diffuse_burley, specular_schlick_ggx;

uniform sampler2D albedo_tex : source_color, hint_default_white, filter_linear_mipmap, repeat_enable;
uniform vec4 tint : source_color = vec4(1.0, 1.0, 1.0, 1.0);
uniform float roughness : hint_range(0.0, 1.0) = 0.78;
uniform float metallic : hint_range(0.0, 1.0) = 0.08;
uniform float uv_scale : hint_range(0.1, 8.0) = 1.0;
uniform float detail_strength : hint_range(0.0, 1.0) = 0.2;
uniform float bump_strength : hint_range(0.0, 16.0) = 5.0;
uniform vec4 emission_color : source_color = vec4(1.0, 1.0, 1.0, 1.0);
uniform float emission_strength : hint_range(0.0, 4.0) = 0.0;

varying vec3 wp;

void vertex() {
	wp = (MODEL_MATRIX * vec4(VERTEX, 1.0)).xyz;
}

float hash(vec2 p) {
	return fract(sin(dot(p, vec2(127.1, 311.7))) * 43758.5453);
}

float noise(vec2 p) {
	vec2 i = floor(p);
	vec2 f = fract(p);
	float a = hash(i);
	float b = hash(i + vec2(1.0, 0.0));
	float c = hash(i + vec2(0.0, 1.0));
	float d = hash(i + vec2(1.0, 1.0));
	vec2 u = f * f * (3.0 - 2.0 * f);
	return mix(a, b, u.x) + (c - a) * u.y * (1.0 - u.x) + (d - b) * u.x * u.y;
}

void fragment() {
	vec2 uv = UV * uv_scale;
	vec3 tex = texture(albedo_tex, uv).rgb;
	// cavidade: a textura escurece nas juntas e clareia nas quinas
	vec2 texel = vec2(1.0 / 256.0);
	float h0 = dot(tex, vec3(0.3333));
	float hx = dot(texture(albedo_tex, uv + vec2(texel.x, 0.0)).rgb, vec3(0.3333));
	float hy = dot(texture(albedo_tex, uv + vec2(0.0, texel.y)).rgb, vec3(0.3333));
	float cavity = clamp(1.0 + (hx + hy - 2.0 * h0) * bump_strength, 0.55, 1.35);
	// sujeira em duas escalas no espaco do mundo
	float n = noise(wp.xz * 3.0) * 0.6 + noise(wp.xy * 7.0 + wp.z) * 0.4;
	float n2 = noise(wp.xz * 0.7 + vec2(13.0, 7.0));
	vec3 base = tex * tint.rgb * COLOR.rgb;
	ALBEDO = base * cavity * (1.0 - detail_strength + detail_strength * (0.6 + n * 0.8));
	ALBEDO *= 0.9 + 0.1 * n2;
	ROUGHNESS = clamp(roughness + (n - 0.5) * 0.18, 0.02, 1.0);
	METALLIC = metallic;
	EMISSION = emission_color.rgb * emission_strength * (0.35 + 0.65 * tex.r);
	RIM = 0.12;
	RIM_TINT = 0.35;
}
