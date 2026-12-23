shader_type canvas_item;

uniform vec4 color : hint_color;
uniform float time;
uniform float intensity : hint_range(0.0, 1.0) = 1.0;

void vertex() {
    // Posição normalizada
    vec2 uv = (VERTEX + 0.5) / 2.0;
    
    // Efeito de pulsação neon
    float pulse = 0.5 + 0.5 * sin(time * 3.0);
    
    // Brilho neon
    float glow = step(0.5, distance(uv, vec2(0.5)));
    
    COLOR = vec4(color.rgb * intensity * pulse, color.a) * glow;
}

fragment() {
    // Nada extra - vertex shader faz tudo
    DISCARD;
}