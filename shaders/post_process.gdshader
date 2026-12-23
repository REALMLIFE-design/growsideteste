shader_type canvas_item;

uniform sampler2D screen_texture : hint_screen_texture, repeat_disable, filter_linear_mipmap;
uniform float vignette_strength : hint_range(0.0, 1.0) = 0.35;
uniform float vignette_radius : hint_range(0.0, 1.5) = 0.85;
uniform float saturation : hint_range(0.0, 2.0) = 1.08;
uniform float contrast : hint_range(0.5, 1.5) = 1.05;
uniform float brightness : hint_range(-0.2, 0.2) = 0.01;
uniform float warmth : hint_range(-0.2, 0.2) = 0.03;

void fragment() {
	vec4 src = texture(screen_texture, SCREEN_UV);
	vec3 col = src.rgb;

	// warmth / tint
	col.r += warmth;
	col.b -= warmth * 0.5;

	// contrast + brightness
	col = (col - 0.5) * contrast + 0.5 + brightness;

	// saturation
	float luma = dot(col, vec3(0.299, 0.587, 0.114));
	col = mix(vec3(luma), col, saturation);

	// vignette
	vec2 uv = SCREEN_UV * 2.0 - 1.0;
	float d = dot(uv, uv);
	float vig = smoothstep(vignette_radius, vignette_radius + 0.6, d);
	col *= 1.0 - vig * vignette_strength;

	COLOR = vec4(clamp(col, 0.0, 1.0), src.a);
}
