extends RefCounted
class_name NpcOptimizer

const CULL_DISTANCE := 40.0
const UPDATE_INTERVAL := 0.2

static func cull_npc(npc: Node3D, camera: Camera3D) -> void:
	if npc == null or camera == null:
		return
	var dist := npc.global_position.distance_to(camera.global_position)
	if dist > CULL_DISTANCE:
		npc.visible = false
		npc.set_process(false)
	else:
		npc.visible = true
		npc.set_process(true)

static func batch_cull(npcs: Array, camera: Camera3D) -> void:
	for n in npcs:
		if n is Node3D:
			cull_npc(n, camera)
