extends Node
## Taxi System - Sistema de corridas de táxi no jogo.
##
## O jogador pode chamar um táxi para ser levado a locais específicos.
## Ganha dinheiro pela corrida e o motorista conduz até o destino.

@export var taxi_fare_per_km: float = 50.0   # Tarifa por quilômetro
@export var min_fare: float = 100.0         # Tarifa mínima
@export var max_distance: float = 50.0      # Distância máxima da corrida

var _player: Node3D
var _taxi_instance: Node3D = null
var _driver_node: Node3D = null
var _is_running := false
var _start_pos := Vector3.ZERO
var _dest_pos := Vector3.ZERO
var _distance_traveled: float = 0.0

func _ready() -> void:
	_player = get_tree().get_first_node_in_group("Player")
	if _player == null:
		push_warning("TaxiSystem: Player não encontrado no grupo 'Player'")
	return

func chamar_taxi(dest_pos: Vector3) -> void:
	if _is_running:
		push_warning("Já há uma corrida em andamento")
		return
	
	_start_pos = _player.global_position
	_dest_pos = dest_pos
	_distance_traveled = 0.0
	_is_running = true
	
	# Cria o táxi se não existir
	if _taxi_instance == null:
		_criar_taxi()
	
	# Motorista segue o caminho
	_driver_node = _taxi_instance.get_node("Driver") if _taxi_instance.has_node("Driver") else null
	
	push_warning("Taxi: Corrida iniciada de " + str(_start_pos) + " para " + str(_dest_pos))

func _criar_taxi() -> void:
	# Cria um táxi simples (cubo com cores)
	_taxi_instance = Node3D.new()
	_taxi_instance.name = "Taxi"
	
	# Corpo do táxi
	var body = MeshInstance3D.new()
	body.mesh = BoxMesh.new()
	body.mesh.size = Vector3(2, 1, 4)
	body.position = Vector3(0, 0.5, 0)
	body.material_override = load("res://Materials/QG_Francais/gold_accents.tres") # Cor amarela de táxi
	_taxi_instance.add_child(body)
	
# Roof light
var light = OmniLight3D.new()
light.position = Vector3(0, 1.5, 2)
light.energy = 0.5
_taxi_instance.add_child(light)

# Driver position
var driver_pos = Node3D.new()
driver_pos.position = Vector3(0, 1.2, 1.5)
_taxi_instance.add_child(driver_pos)

# Wheels
for x in [-1, 1]:
    for z in [-0.5, 0.5]:
        var wheel = MeshInstance3D.new()
        wheel.mesh = BoxMesh.new()
        wheel.mesh.size = Vector3(0.5, 0.2, 0.5)
        wheel.position = Vector3(x * 0.8, 0, z)
        wheel.rotation.z = 3.14159 / 2
        _taxi_instance.add_child(wheel)

get_tree().current_scene.add_child(_taxi_instance)
_taxi_instance.global_position = _start_pos

func _process(delta: float) -> void:
	if not _is_running:
		return
	
	# Calcular direção e distância
	var direction = _dest_pos - _taxi_instance.global_position
	_distance_traveled += direction.length() * delta
	
	if _distance_traveled >= max_distance or _taxi_instance.global_position.distance_to(_dest_pos) < 5.0:
		_finalizar_corrida()
		return
	
	# Mover táxi em direção ao destino
	var move_speed = 30.0 * delta
	var move_dir = (_dest_pos - _taxi_instance.global_position).normalized()
	_taxi_instance.global_position += move_dir * move_speed

func _finalizar_corrida() -> void:
	_is_running = false
	
	# Calcular pagamento
	var distance_km = _distance_traveled / 1000.0 # converter para km
	var fare = max(min_fare, taxi_fare_per_km * distance_km)
	
	if _player and _player.has_method("add_money"):
		_player.add_money(int(fare))
	
	push_warning("Taxa da corrida: $" + str(int(fare)) + " (distância: " + str(int(distance_km)) + "km)")
	
	# Remover táxi após breve pausa
	call_deferred("_remover_taxi")

func _remover_taxi() -> void:
	if _taxi_instance and is_instance_valid(_taxi_instance):
		_taxi_instance.queue_free()
	_taxi_instance = null
	_driver_node = null
	_taxi_instance = null
	_is_running = false