shader_type canvas_item;

uniform float time;
uniform vec3 lamp_color : hint_color = vec3(1.0, 0.8, 0.6);
uniform float intensity : hint_range(0.5, 2.0) = 1.0;

void vertex() {
    vec2 uv = (VERTEX + 0.5) / 2.0;
    
    // Pulsação da lâmpada
    float pulse = 0.8 + 0.2 * sin(time * 2.0);
    
    // Brilho ao redor
    float dist = distance(uv, vec2(0.5));
    float glow = smoothstep(0.4, 0.5, dist) * pulse;
    
    COLOR = vec4(lamp_color * intensity * glow, 1.0);
}

fragment() {
    DISCARD;
}