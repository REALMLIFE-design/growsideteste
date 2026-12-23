shader_type spatial;
render_mode diffuse_burley, specular_schlick_ggx;

uniform vec4 albedo : source_color = vec4(0.55, 0.45, 0.35, 1.0);
uniform float roughness : hint_range(0.0,1.0) = 0.8;
uniform float noise_scale : hint_range(0.1, 40.0) = 8.0;
uniform float noise_strength : hint_range(0.0, 0.5) = 0.08;

varying vec3 wp;
void vertex(){ wp = (MODEL_MATRIX * vec4(VERTEX,1.0)).xyz; }

float hash(vec2 p){ return fract(sin(dot(p, vec2(127.1,311.7))) * 43758.5453); }
float noise(vec2 p){
	vec2 i=floor(p); vec2 f=fract(p);
	float a=hash(i); float b=hash(i+vec2(1.,0.)); float c=hash(i+vec2(0.,1.)); float d=hash(i+vec2(1.,1.));
	vec2 u=f*f*(3.0-2.0*f);
	return mix(a,b,u.x)+(c-a)*u.y*(1.0-u.x)+(d-b)*u.x*u.y;
}

void fragment(){
	float n = noise(wp.xz * noise_scale) * 0.6 + noise(wp.xz * noise_scale * 2.3) * 0.4;
	ALBEDO = albedo.rgb * (1.0 - noise_strength + n * noise_strength * 2.0);
	ROUGHNESS = clamp(roughness + (n - 0.5) * 0.15, 0.0, 1.0);
}
