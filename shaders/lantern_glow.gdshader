shader_type spatial;
render_mode unshaded, cull_back;

uniform vec4 glow_color : source_color = vec4(1.0, 0.86, 0.55, 1.0);
uniform float strength : hint_range(0.0, 8.0) = 2.5;
uniform float pulse : hint_range(0.0, 1.0) = 0.05;

void fragment(){
	float p = 1.0 + sin(TIME * 2.0) * pulse;
	ALBEDO = glow_color.rgb * strength * p;
	EMISSION = glow_color.rgb * strength * p;
}
