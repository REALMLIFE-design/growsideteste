shader_type spatial;
render_mode cull_disabled, diffuse_burley, specular_schlick_ggx;

// Fatia 1230: vento na plantation — o trigo e o mato balancam em ondas.
// Mobile-safe: sem transparencia, custo por vertex, uniformes nomeados.

uniform vec3 albedo_top : source_color = vec3(0.85, 0.72, 0.35);
uniform vec3 albedo_base : source_color = vec3(0.55, 0.45, 0.22);
uniform float vento_forca : hint_range(0.0, 2.0) = 0.6;
uniform float vento_frequencia : hint_range(0.0, 4.0) = 1.2;
uniform float altura_dobra : hint_range(0.01, 1.0) = 0.35;

void vertex() {
	float fase = TIME * vento_frequencia + (MODEL_MATRIX[3].x + MODEL_MATRIX[3].z) * 0.35;
	float balanco = sin(fase) * 0.5 + sin(fase * 2.3) * 0.25;
	float peso = clamp(VERTEX.y / max(altura_dobra, 0.001), 0.0, 1.0);
	VERTEX.x += balanco * vento_forca * peso * peso;
	VERTEX.z += cos(fase * 0.7) * vento_forca * 0.3 * peso * peso;
}

void fragment() {
	float grad = clamp(UV.y, 0.0, 1.0);
	ALBEDO = mix(albedo_top, albedo_base, grad);
	ROUGHNESS = 0.9;
}
