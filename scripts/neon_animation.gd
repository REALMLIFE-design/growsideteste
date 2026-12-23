# Animation script for neon signs

extends Node2D

export var speed = 2.0
export var intensity = 1.0
time = 0.0

_ready():
    pass

_process(delta):
    time += delta
    
    # Pulsação brilho
    pulse = 0.5 + 0.5 * sin(time * speed)
    
    # Atualizar material se existir
    if has_parent():
        # Aqui seria atualizado o uniforme do shader neon
        pass
