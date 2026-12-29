extends SceneTree
## Roda o jogo, tira prints de cima e salva em /tmp/shots/ (ou user://).
## Como usar (no PC do usuário):
##   godot --path <pasta_do_projeto> --script res://Scripts/growside/screenshot_topdown.gd
## Os prints saem em user://shots/  (AppData no Windows, ~/.local/share/godot/... no Linux).

func _init():
	run.call_deferred()

func run():
	var m = load("res://scenes/Main.tscn").instantiate()
	root.add_child(m)
	for i in 8:
		await process_frame
	# esconde UI/player
	for n in m.get_children():
		if n is CanvasLayer:
			n.visible = false
		if n is Node3D and (n.name == "Player" or n.name == "NPC Spawner"):
			n.visible = false
	m.day_length_seconds = 10000000.0
	m.time_passed = m.day_length_seconds * 0.78

	var cam := Camera3D.new()
	cam.fov = 50.0
	cam.far = 500.0
	m.add_child(cam)
	cam.current = true
	for i in 3:
		await process_frame

	# pasta de saida
	var dir := DirAccess.open("user://")
	if dir and not dir.dir_exists("shots"):
		dir.make_dir("shots")

	# vistas de cima
	var views := {
		"top_quebrada": [Vector3(0, 60, -5), Vector3(0, 0, -5)],
		"top_full": [Vector3(0, 120, 3), Vector3(0, 0, 3)],
		"top_center": [Vector3(0, 60, 10), Vector3(0, 0, 8)],
		"top_side": [Vector3(25, 80, 0), Vector3(0, 0, 0)],
	}
	for k in views:
		cam.look_at_from_position(views[k][0], views[k][1], Vector3.UP)
		for i in 5:
			await process_frame
		await RenderingServer.frame_post_draw
		var img := root.get_texture().get_image()
		var path := "user://shots/city_%s.png" % k
		var err := img.save_png(path)
		print("saved ", k, " -> ", path, " err=", err)

	print("SCREENSHOTS DONE")
	quit()
