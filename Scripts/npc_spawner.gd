extends Node3D

## Spawn de NPCs com modelos Sculta e texturas PBR.
## Escolhe aleatoriamente entre todos os tipos de NPC da cidade:
## civil, gangster, policial, vendedor, facao21, vip, missao,
## ladrao, dealer, comprador_droga, comprador_arma, mendigo, turista.

var npc_cenas := [
	preload("res://scenes/NPC_Civil.tscn"),
	preload("res://scenes/NPC_Gangster.tscn"),
	preload("res://scenes/NPC_Policial.tscn"),
	preload("res://scenes/NPC_Vendedor.tscn"),
	preload("res://scenes/NPC_Facao21.tscn"),
	preload("res://scenes/NPC_Vip.tscn"),
	preload("res://scenes/NPC_Missao.tscn"),
	preload("res://scenes/NPC_Ladrao.tscn"),
	preload("res://scenes/NPC_Dealer.tscn"),
	preload("res://scenes/NPC_Comprador_Droga.tscn"),
	preload("res://scenes/NPC_Comprador_Arma.tscn"),
	preload("res://scenes/NPC_Mendigo.tscn"),
	preload("res://scenes/NPC_Turista.tscn"),
]

@onready var navigation_region: NavigationRegion3D = $"../City Holder"
@export var story_spawn_position := Vector3(0, 0, 0) # Posição spawn da narrativa (definida pelo director)
@export var amount := 12

func _ready() -> void:
	if navigation_region == null:
		push_warning("NPCSpawner: NavigationRegion3D não encontrado em ../City Holder")
		return
	
	var verts = navigation_region.navigation_mesh.get_vertices()
	if verts.size() == 0:
		push_warning("NPCSpawner: NavigationMesh sem vértices")
		return
	
	for x in amount:
		var cena_npc = npc_cenas.pick_random()
		var current_npc = cena_npc.instantiate()
		get_parent().add_child.call_deferred(current_npc)
		current_npc.navigation_region = navigation_region
		
		# Pos spawn definido pela narrativa; se vazio, usa posição aleatória
		if story_spawn_position != Vector3(0, 0, 0):
			current_npc.position = story_spawn_position
		else:
			var vert_idx := randi_range(0, verts.size() - 1)
			current_npc.position = verts[vert_idx] * navigation_region.scale.x
		
		# adiciona cápsula de colisão se não houver
		if not current_npc.has_node("CollisionShape3D"):
			var col_shape := CollisionShape3D.new()
			col_shape.shape = CapsuleShape3D.new()
			(col_shape.shape as CapsuleShape3D).radius = 0.3
			(col_shape.shape as CapsuleShape3D).height = 1.8
			col_shape.position = Vector3(0, 0.9, 0)
			current_npc.add_child(col_shape)
		
		# rotação aleatória inicial
		current_npc.rotation.y = randf() * TAU
