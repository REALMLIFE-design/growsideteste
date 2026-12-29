extends RefCounted
class_name TrafficOptimizer

const CULL_DISTANCE := 60.0
const MAX_VEHICLES := 20

static func cull_vehicle(v: Node3D, camera: Camera3D) -> void:
	if v == null or camera == null:
		return
	var dist := v.global_position.distance_to(camera.global_position)
	v.visible = dist <= CULL_DISTANCE
	if dist > CULL_DISTANCE:
		v.set_process(false)
	else:
		v.set_process(true)

static func should_spawn(current_count: int, region_density: float) -> bool:
	if current_count >= MAX_VEHICLES:
		return false
	return randf() < region_density
