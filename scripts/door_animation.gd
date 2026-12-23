# Animation script for opening/closing doors

export var open_distance = 2.0
export var open_speed = 3.0
export var is_open = false
time = 0.0

_ready():
    pass

_physics_process(delta):
    # Esta animação seria acionada por input ou trigger
    pass

open_door():
    global is_open
    is_open = !is_open
    print("Porta ", open_text ? "aberta" : "fechada")
