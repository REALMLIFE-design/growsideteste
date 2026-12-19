extends SceneTree

func _init():
	var ps = load("res://scenes/Main.tscn")
	if ps == null:
		printerr("FALHOU ao carregar Main.tscn")
		quit(1)
		return
	var node = ps.instantiate()
	var locals = 0
	var props = 0
	for child in node.find_children("*", "Node3D", true, false):
		if child.name.begins_with("local_"):
			locals += 1
		elif child.name.begins_with("prop_"):
			props += 1
	print("OK: Main.tscn instanciada. local_=%d prop_=%d" % [locals, props])
	quit(0)
