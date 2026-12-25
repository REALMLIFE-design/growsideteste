extends Node
## LazyAreaLoader - Carrega locais/interiores sob demanda.
##
## Em vez de carregar toda a cidade de uma vez, interiores e locais
## especiais (bar, adega, garagem, etc.) só são instanciados quando
## o jogador entra no raio de ativação. Isso economiza memória e
## draw calls no mobile.

signal area_loaded(area_id: String)
signal area_unloaded(area_id: String)

@export var load_distance: float = 25.0   # distancia para carregar
@export var unload_distance: float = 45.0 # distancia para descarregar
@export var check_interval: float = 1.0

var _player: Node3D
var _tempo := 0.0
var _areas: Array[Dictionary] = []
var _loaded_areas: Dictionary = {} # area_id -> instancia

## Registra uma área para carregamento preguiçoso.
## area_id: identificador único
## cena_caminho: caminho do .tscn
## posicao: onde instanciar
## raio: raio de ativação (sobrepõe load_distance se maior)
func registrar_area(area_id: String, cena_caminho: String, posicao: Vector3, raio: float = 25.0) -> void:
	var existente := _areas.find(func(a: Dictionary) -> bool:
		return a.id == area_id)
	if existente:
		return
	_areas.append({
		"id": area_id,
		"caminho": cena_caminho,
		"posicao": posicao,
		"raio": raio,
		"instancia": null,
	})

func _ready() -> void:
	_player = get_tree().get_first_node_in_group("Player")
	call_deferred("_checar_areas")

func _process(delta: float) -> void:
	if _player == null:
		_player = get_tree().get_first_node_in_group("Player")
		if _player == null:
			return
	
	_tempo += delta
	if _tempo < check_interval:
		return
	_tempo = 0.0
	
	_checar_areas()

func _checar_areas() -> void:
	if _player == null:
		return
	
	var player_pos := _player.global_position
	
	for area in _areas:
		var area_id := str(area["id"])
		var pos: Vector3 = area["posicao"]
		var raio: float = float(area["raio"])
		var ja_carregado := _loaded_areas.has(area_id)
		
		var dist := player_pos.distance_to(pos)
		
		# Carrega se perto e ainda não carregado
		if not ja_carregado and dist <= raio:
			_carregar_area(area)
		
		# Descarrega se longe e carregado
		elif ja_carregado and dist > unload_distance:
			_descarregar_area(area_id)

func _carregar_area(area: Dictionary) -> void:
	var area_id := str(area["id"])
	var caminho: String = str(area["caminho"])
	var pos: Vector3 = area["posicao"]
	
	if not ResourceLoader.exists(caminho):
		push_warning("LazyAreaLoader: cena não encontrada: " + caminho)
		return
	
	var packed := load(caminho)
	if packed == null:
		return
	
	var inst: Node = packed.instantiate()
	if inst is Node3D:
		inst.global_position = pos
		inst.name = area_id
		get_tree().current_scene.add_child(inst)
		_loaded_areas[area_id] = inst
		emit_signal("area_loaded", area_id)

func _descarregar_area(area_id: String) -> void:
	var inst: Variant = _loaded_areas.get(area_id)
	if inst and is_instance_valid(inst):
		inst.queue_free()
	_loaded_areas.erase(area_id)
	emit_signal("area_unloaded", area_id)

func is_area_loaded(area_id: String) -> bool:
	return _loaded_areas.has(area_id)

func get_area_instance(area_id: String) -> Node:
	return _loaded_areas.get(area_id)
