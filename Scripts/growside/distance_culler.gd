extends Node
## DistanceCuller - Otimização de desempenho para mobile/Android.
##
## Desativa processamento (_process/_physics_process) e renderização
## de nós que estão muito longe do jogador. Isso reduz draw calls,
## atualizações de física e animações desnecessárias.
##
## Só mantém ativo o que está dentro do "raio de interesse" do player.

signal object_culled(node: Node, culled: bool)

@export var cull_distance: float = 30.0   # além disso, desativa processamento (otimizado para Android)
@export var render_distance: float = 80.0 # além disso, oculta mesh (não renderiza) - visibilidade próxima preservada
@export var check_interval: float = 0.5   # checa a cada 0.5s (não precisa ser todo frame)

var _player: Node3D
var _tempo := 0.0
var _culled_objects: Dictionary = {} # node -> {process: bool, visible: bool}

func _ready() -> void:
	_player = get_tree().get_first_node_in_group("Player")
	call_deferred("_checar_distancias")

func _process(delta: float) -> void:
	if _player == null:
		_player = get_tree().get_first_node_in_group("Player")
		if _player == null:
			return
	
	_tempo += delta
	if _tempo < check_interval:
		return
	_tempo = 0.0
	
	_checar_distancias()

func _checar_distancias() -> void:
	if _player == null:
		return
	
	var player_pos := _player.global_position
	var root := get_tree().current_scene
	if root == null:
		return
	
	# Percorre todos os nós que podem ser cullados (NPCs, props, luzes)
	_checar_no(root, player_pos)

func _checar_no(no: Node, player_pos: Vector3) -> void:
	# Só processa Node3D
	if not (no is Node3D):
		for c in no.get_children():
			_checar_no(c, player_pos)
		return
	
	var n3 := no as Node3D
	var dist := player_pos.distance_to(n3.global_position)
	
	# Decide se deve cullar baseado na distância
	var should_cull_process := dist > cull_distance
	var should_cull_render := dist > render_distance
	
	var estado_anterior := _culled_objects.has(no)
	var proc_ant: bool = _culled_objects[no]["process"] if estado_anterior else true
	var vis_ant: bool = _culled_objects[no]["visible"] if estado_anterior else true
	
	var proc_novo := not should_cull_process
	var vis_novo := not should_cull_render
	
	# Aplica apenas se mudou (evita churn)
	if proc_novo != proc_ant or vis_novo != vis_ant:
		_aplicar_cull(no, proc_novo, vis_novo)
		_culled_objects[no] = {"process": proc_novo, "visible": vis_novo}
		emit_signal("object_culled", no, should_cull_process)
	
	# Continua para filhos
	for c in no.get_children():
		_checar_no(c, player_pos)

func _aplicar_cull(no: Node3D, process: bool, visible: bool) -> void:
	# Controla processamento
	no.set_process(process)
	no.set_physics_process(process)
	
	# Controla renderização (CanvasItem para 2D, MeshInstance3D para 3D)
	if no is MeshInstance3D:
		no.visible = visible
	# Se for um pai com meshes, afeta filhos MeshInstance3D
	for c in no.get_children():
		if c is MeshInstance3D:
			c.visible = visible
		if c is OmniLight3D:
			c.visible = visible
		if c is SpotLight3D:
			c.visible = visible

func set_cull_distance(dist: float) -> void:
	cull_distance = maxf(10.0, dist)

func set_render_distance(dist: float) -> void:
	render_distance = maxf(cull_distance, dist)
