extends Node3D

## Spawner de carros. Instancia veículos reais de Models/veiculos.

@export var regiao: String = "Quebrada"
@export var amount: int = 5

var _modelos: Array[PackedScene] = []

func _ready() -> void:
	_carregar_modelos()
	var spawned := 0
	for i in range(amount * 2):
		if spawned >= amount:
			break
		if not VehicleSpawnTable.should_spawn(spawned, VehicleSpawnTable.densidade(regiao)):
			continue
		var modelo_sorteado := VehicleSpawnTable.sortear_modelo(regiao, false)
		if _modelos.is_empty():
			break
		var cena: PackedScene = _modelos[randi() % _modelos.size()]
		var inst := cena.instantiate()
		inst.position = Vector3(randf_range(-8.0, 8.0), 0, randf_range(-8.0, 8.0))
		add_child(inst)
		spawned += 1

func _carregar_modelos() -> void:
	var paths := [
		"res://Models/veiculos/carro_antigo.glb",
		"res://Models/veiculos/carrinho_antigo.glb",
		"res://Models/veiculos/conversivel.glb",
		"res://Models/veiculos/pickup.glb",
		"res://Models/veiculos/van.glb",
		"res://Models/veiculos/super_carro.glb",
		"res://Models/veiculos/motocicleta.glb",
		"res://Models/veiculos/harley.glb",
	]
	for p in paths:
		var s := load(p) as PackedScene
		if s:
			_modelos.append(s)

func _process(_delta: float) -> void:
	var camera := get_viewport().get_camera_3d() if get_viewport() else null
	if camera == null:
		return
	for c in get_children():
		if c is Node3D:
			TrafficOptimizer.cull_vehicle(c, camera)
