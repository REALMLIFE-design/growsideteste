shader_type spatial;
render_mode blend_mix, depth_draw_opaque, cull_back, diffuse_burley, specular_schlick_ggx;

uniform vec4 albedo : source_color = vec4(0.08, 0.28, 0.35, 0.85);
uniform float roughness : hint_range(0.0, 1.0) = 0.08;
uniform float metallic : hint_range(0.0, 1.0) = 0.0;
uniform float speed : hint_range(0.0, 5.0) = 0.6;
uniform float wave_scale : hint_range(0.1, 20.0) = 4.0;
uniform float wave_strength : hint_range(0.0, 1.0) = 0.08;
uniform float fresnel_power : hint_range(0.5, 8.0) = 4.0;

varying vec3 world_pos;

void vertex() {
	world_pos = (MODEL_MATRIX * vec4(VERTEX, 1.0)).xyz;
	float t = TIME * speed;
	float w = sin(world_pos.x * wave_scale + t) * cos(world_pos.z * wave_scale * 0.8 + t * 1.2);
	VERTEX.y += w * wave_strength;
}

float caustic(vec2 uv, float t) {
	float v = sin(uv.x * 12.0 + t) + sin(uv.y * 10.0 - t * 1.3);
	v += sin((uv.x + uv.y) * 8.0 + t * 0.7);
	return smoothstep(0.6, 1.0, v * 0.25 + 0.5);
}

void fragment() {
	float t = TIME * speed;
	vec2 uv = world_pos.xz * 0.15;
	float c = caustic(uv, t) * 0.15;
	float fresnel = pow(1.0 - clamp(dot(NORMAL, VIEW), 0.0, 1.0), fresnel_power);
	vec3 col = albedo.rgb + vec3(c * 0.4, c * 0.8, c);
	col = mix(col, vec3(0.8, 0.9, 1.0), fresnel * 0.35);
	ALBEDO = col;
	ALPHA = albedo.a;
	ROUGHNESS = roughness;
	METALLIC = metallic;
	SPECULAR = 0.6;
}
