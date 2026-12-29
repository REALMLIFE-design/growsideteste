extends Node3D

## Spawn de NPCs com modelos Sculta e texturas PBR.
## Pos spawn definido pela narrativa (Vector3). Se vazio, usa posição aleatória.

@export var story_spawn_position := Vector3(0, 0, 0) # Posição spawn da narrativa (definida pelo director)
@export var amount := 12

func _process(_delta: float) -> void:
	var camera := get_viewport().get_camera_3d() if get_viewport() else null
	if camera == null:
		return
	var npcs: Array = []
	for c in get_parent().get_children():
		if c.is_in_group("NPC"):
			npcs.append(c)
	NpcOptimizer.batch_cull(npcs, camera)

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
		
		# Pos spawn definido pela narrativa
		if story_spawn_position != Vector3(0, 0, 0):
			current_npc.position = story_spawn_position
		else:
			# posição aleatória na malha de navegação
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
