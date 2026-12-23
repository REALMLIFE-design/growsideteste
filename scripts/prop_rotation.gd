# Animation script for rotating props

export var rotate_speed = 30.0  # graus por segundo
export var axis = "z"
time = 0.0

_ready():
    pass

_process(delta):
    time += delta
    
    # Rotacionar ao redor do eixo especificado
    if axis == "z":
        rotation_degrees = time * rotate_speed
        # rotation = Vector3(0, 0, rotation_degrees)
        # Se for MeshInstance3D: mesh.rotation_degrees = rotation
    
    # Aplicar rotação ao nó
    if has_node("MeshInstance3D"):
        pass
