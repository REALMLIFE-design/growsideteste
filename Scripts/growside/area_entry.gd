extends Area3D
## AreaEntry - Portal de entrada para interiores carregados sob demanda.
##
## Quando o player entra nesta área, o LazyAreaLoader carrega a cena do interior
## (se ainda não carregou) e teleporta o player para o ponto de spawn dentro dele.
##
## Isso evita carregar todos os interiores de uma vez na cidade.

signal entrar_interior(interior_id: String)
signal sair_interior(interior_id: String)

@export var interior_id: String = ""
@export var interior_cena: String = ""
@export var spawn_dentro: Vector3 = Vector3.ZERO
@export var raio_ativacao: float = 2.0
@export var texto_prompt: String = "Entrar"

var _player_perto := false
var _player_node: Node3D = null
var _prompt_label: Label = null
var _prompt_canvas: CanvasLayer = null

func _ready() -> void:
	var shape := CollisionShape3D.new()
	var sphere := SphereShape3D.new()
	sphere.radius = raio_ativacao
	shape.shape = sphere
	add_child(shape)
	
	body_entered.connect(_on_entrou)
	body_exited.connect(_on_saiu)

func _on_entrou(body: Node3D) -> void:
	if body.is_in_group("Player"):
		_player_perto = true
		_player_node = body
		_mostrar_prompt()

func _on_saiu(body: Node3D) -> void:
	if body.is_in_group("Player"):
		_player_perto = false
		_player_node = null
		_esconder_prompt()

func _input(event: InputEvent) -> void:
	if not _player_perto:
		return
	if event.is_action_pressed("enter") or event.is_action_pressed("ui_accept"):
		_entrar()

func _entrar() -> void:
	if interior_id == "" or interior_cena == "":
		push_error("AreaEntry: interior_id ou interior_cena nao configurados")
		return
	
	var loader := get_node_or_null("/root/LazyAreaLoader")
	if not loader:
		push_error("AreaEntry: LazyAreaLoader nao encontrado como autoload")
		return
	
	# registra a area se ainda nao estiver
	if not loader.is_area_loaded(interior_id):
		loader.registrar_area(interior_id, interior_cena, spawn_dentro, 25.0)
	
	# aguarda carregar e teleporta
	emit_signal("entrar_interior", interior_id)
	
	# chama o carregamento e depois teleporta
	call_deferred("_teleportar_apos_carregar")

func _teleportar_apos_carregar() -> void:
	var loader := get_node_or_null("/root/LazyAreaLoader")
	if not loader:
		return
	
	# espera ate carregar (em frames seguintes)
	if not loader.is_area_loaded(interior_id):
		call_deferred("_teleportar_apos_carregar")
		return
	
	var inst := loader.get_area_instance(interior_id)
	if inst and _player_node:
		# procura um spawn point dentro do interior
		var spawn := inst.get_node_or_null("SpawnPlayer")
		if spawn:
			_player_node.global_transform = spawn.global_transform
		else:
			_player_node.global_position = spawn_dentro
	
	emit_signal("sair_interior", interior_id)

func _mostrar_prompt() -> void:
	if _prompt_label:
		return
	_prompt_canvas = CanvasLayer.new()
	_prompt_canvas.layer = 90
	add_child(_prompt_canvas)
	
	_prompt_label = Label.new()
	_prompt_label.text = "E - " + texto_prompt
	_prompt_label.set_anchors_preset(Control.PRESET_CENTER_BOTTOM)
	_prompt_label.offset_top = -100
	_prompt_label.offset_bottom = 0
	_prompt_label.add_theme_font_size_override("font_size", 24)
	_prompt_label.add_theme_color_override("font_color", Color(1, 1, 1, 0.95))
	_prompt_canvas.add_child(_prompt_label)

func _esconder_prompt() -> void:
	if _prompt_label:
		_prompt_label.queue_free()
		_prompt_label = null
	if _prompt_canvas:
		_prompt_canvas.queue_free()
		_prompt_canvas = null
