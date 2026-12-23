# Animation script for street lamps

export var pulse_speed = 1.5
export var min_brightness = 0.5
export var max_brightness = 1.5
time = 0.0

_ready():
    pass

_process(delta):
    time += delta
    
    # Pulsação senoidal
    osc = sin(time * pulse_speed)
    brightness = min_brightness + (max_brightness - min_brightness) * (0.5 + 0.5 * osc)
    
    # Atualizar parâmetro do material
    # target_node.set("emissive_color", color * brightness)
    pass
