shader_type spatial;

uniform sampler2D base_texture : hint_texture;
uniform float time;
uniform vec3 wet_color : hint_color = vec3(0.2, 0.3, 0.4);
uniform float wetness : hint_range(0.0, 1.0) = 0.3;

void vertex() {
    VERTEX = VERTEX; // Pass-through
}

void fragment() {
    vec4 base = texture(base_texture, TEX_ALPHA.xy);
    
    // Distorção da água
    float ripple = sin(time * 2.0 + TEX_ALPHA.y * 10.0) * 0.05;
    
    // Mistura com cor úmida
    vec3 wet_mix = mix(base.rgb, wet_color, wetness);
    
    // Brilho especular
    float spec = pow(max(0.0, dot(NORMAL, vec3(0.0, 0.0, 1.0))), 30.0) * wetness * 0.5;
    
    COLOR = vec4(wet_mix + spec, base.a);
}