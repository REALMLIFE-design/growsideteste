extends Node3D

## Spawner de carros usando VehicleSpawnTable.

@export var regiao: String = "Quebrada"
@export var amount: int = 5

func _ready() -> void:
	for i in range(amount):
		var modelo := VehicleSpawnTable.sortear_modelo(regiao, false)
		if modelo == "":
			continue
		# placeholder: instancia via VehicleSpawnTable densidade
		if not VehicleSpawnTable.should_spawn(i, VehicleSpawnTable.densidade(regiao)):
			continue

func _process(_delta: float) -> void:
	var camera := get_viewport().get_camera_3d() if get_viewport() else null
	if camera == null:
		return
	for c in get_children():
		if c is Node3D:
			TrafficOptimizer.cull_vehicle(c, camera)
