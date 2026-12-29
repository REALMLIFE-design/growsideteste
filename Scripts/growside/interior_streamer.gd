extends RefCounted
class_name InteriorStreamer

const LOAD_DISTANCE := 15.0

static var _loaded: Dictionary = {}

static func update(player_pos: Vector3, interiors: Array) -> void:
	for it in interiors:
		if not (it is Dictionary):
			continue
		var pos: Vector3 = it.get("pos", Vector3.ZERO)
		var scene_path: String = it.get("scene", "")
		var id: String = it.get("id", scene_path)
		var dist := player_pos.distance_to(pos)
		if dist <= LOAD_DISTANCE and not _loaded.has(id):
			_load(id, scene_path)
		elif dist > LOAD_DISTANCE + 5.0 and _loaded.has(id):
			_unload(id)

static func _load(id: String, path: String) -> void:
	var packed := load(path) as PackedScene
	if packed == null:
		return
	var inst := packed.instantiate()
	_loaded[id] = inst

static func _unload(id: String) -> void:
	var inst = _loaded.get(id)
	if inst and is_instance_valid(inst):
		inst.queue_free()
	_loaded.erase(id)

static func is_loaded(id: String) -> bool:
	return _loaded.has(id)
