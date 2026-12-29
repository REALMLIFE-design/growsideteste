extends CharacterBody3D

@onready var mesh_look:Node3D = $"Mesh Look"
@onready var mesh:Node3D = $"normal-man-a/Skeleton3D/Mesh"
@onready var animations:AnimationPlayer = $AnimationPlayer
@onready var animation_tree:AnimationTree = $AnimationTree

@onready var camera_holder:Node3D = $"Camera Holder"
@onready var camera_raycast:RayCast3D = $"Camera Holder/RayCast3D"
@onready var camera:Camera3D = $"Camera Holder/RayCast3D/Camera3D"
@onready var weapon_aim:SkeletonIK3D = $"normal-man-a/Skeleton3D/Weapon Aim"

@onready var ui:CanvasLayer = $"Camera Holder/RayCast3D/Camera3D/CanvasLayer"

@export var speed = 1.0
@export var walk_speed = 1.0
@export var run_speed = 3.0
@export var jump_velocity = 4.0
@export var look_sensitivity = 0.01

var story_spawn_position := Vector3(0, 2, 0) # Posição spawn da narrativa
var touch := false
var weapon_holder: Node
var weapon_count := 0
var health := 100
var max_health := 100
var clothing_system

var gravity = ProjectSettings.get_setting("physics/3d/default_gravity")

func _ready() -> void:
	if !touch: Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)
	_configurar_arsenal()
	for x in weapon_holder.get_children(): if weapon_count < 2 or x.useable: weapon_count += 1
	switch_weapon()
	add_money(0)
	# TenisNovo.aplicar(self)
	load_game()
	
	add_to_group("Player")
	
	# conecta com o ClothingSystem (autoload)
	clothing_system = get_tree().get_first_node_in_group("Player")
	if clothing_system:
		clothing_system.set_player(self)
		clothing_system.aparencia_alterada.connect(_on_aparencia_alterada)
	
	if ui and ui.has_method("atualizar_loja_armas"):
		ui.atualizar_loja_armas()
	# ensure UI shows starting HP
	if ui and ui.has_method("update_health_bar"):
		ui.update_health_bar(health, max_health)
	if touch and ui and ui.enter_car_button:
		ui.enter_car_pressed.connect(_on_enter_car_button_pressed)

func _configurar_arsenal() -> void:
	pass

func switch_weapon() -> void:
	pass

func load_game() -> void:
	pass

func _on_enter_car_button_pressed() -> void:
	pass

func _on_aparencia_alterada() -> void:
	# chamada quando o player troca de roupa - pode atualizar UI aqui se quiser
	pass

func add_money(amount:int):
	pass
